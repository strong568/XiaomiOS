package com.android.systemui.globalactions;

import android.animation.ValueAnimator;
import android.app.ActivityThread;
import android.app.Application;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Shader;
import android.media.AudioManager;
import android.net.ConnectivityManager;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.util.DisplayMetrics;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.HapticFeedbackConstants;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.OvershootInterpolator;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.android.internal.statusbar.IStatusBarService;
import java.lang.ref.WeakReference;
import java.lang.reflect.Method;
import java.util.Locale;

/**
 * Self-contained 3-Pill HyperOS Frosted Glass Vertical Slider Power Menu.
 * Zero external APK resources required — works identically on MIUI 13/14 & HyperOS 1/2/3/4 (A12-A17+).
 *
 * Layout:
 *   Left Pill   : Fastboot (top, mode=3)      / Recovery (bottom, mode=2)
 *   Center Pill : Power off (top, shutdown)   / Reboot (bottom, mode=0)
 *   Right Pill  : Airplane (top, toggle)      / Silent (bottom, toggle)
 */
public final class XiaomiOSPowerMenu {

    private static final int ICON_FASTBOOT = 1;
    private static final int ICON_RECOVERY = 2;
    private static final int ICON_POWER = 3;
    private static final int ICON_REBOOT = 4;
    private static final int ICON_AIRPLANE = 5;
    private static final int ICON_SILENT = 6;

    private static WeakReference<Dialog> sActiveDialog;

    private XiaomiOSPowerMenu() {}

    /**
     * Entry point called from GlobalActionsComponent.handleShowGlobalActionsMenu().
     * Returns true if the 3-pill Power Menu was scheduled, false to fall back to stock.
     */
    public static boolean show(final GlobalActionsComponent component) {
        if (component == null) {
            return false;
        }
        try {
            final Application app = ActivityThread.currentApplication();
            if (app == null) {
                return false;
            }
            new Handler(Looper.getMainLooper()).post(new Runnable() {
                @Override
                public void run() {
                    showOnMainThread(app, component);
                }
            });
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    /**
     * Toggle entry point for HyperOS 4 handleShowOrHideGlobalActionsMenu().
     */
    public static boolean showOrHide(final GlobalActionsComponent component) {
        try {
            Dialog existing = sActiveDialog != null ? sActiveDialog.get() : null;
            if (existing != null && existing.isShowing()) {
                existing.dismiss();
                return true;
            }
        } catch (Throwable ignored) {}
        return show(component);
    }

    private static void showOnMainThread(final Context ctx, final GlobalActionsComponent component) {
        try {
            Dialog prev = sActiveDialog != null ? sActiveDialog.get() : null;
            if (prev != null && prev.isShowing()) {
                prev.dismiss();
            }

            final Dialog dialog = new Dialog(ctx, android.R.style.Theme_Translucent_NoTitleBar_Fullscreen);
            dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);
            dialog.setCancelable(true);
            dialog.setCanceledOnTouchOutside(true);

            final Window win = dialog.getWindow();
            if (win != null) {
                win.setBackgroundDrawableResource(android.R.color.transparent);
                WindowManager.LayoutParams lp = win.getAttributes();
                lp.width = WindowManager.LayoutParams.MATCH_PARENT;
                lp.height = WindowManager.LayoutParams.MATCH_PARENT;
                lp.type = 2009; // TYPE_KEYGUARD_DIALOG
                lp.flags = WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN
                        | WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS
                        | WindowManager.LayoutParams.FLAG_SHOW_WHEN_LOCKED
                        | WindowManager.LayoutParams.FLAG_DIM_BEHIND
                        | 0x00000004; // FLAG_BLUR_BEHIND
                lp.dimAmount = 0.28f;
                applyWindowBlur(win, lp, 110);
                win.setAttributes(lp);
            }

            boolean isVi = "vi".equalsIgnoreCase(Locale.getDefault().getLanguage());

            final FrameLayout root = new FrameLayout(ctx);
            root.setLayoutParams(new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
            root.setBackgroundColor(0x5212161E);
            root.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    dismissAnimated(dialog, root);
                }
            });

            final LinearLayout row = new LinearLayout(ctx);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER);
            row.setClipChildren(false);
            row.setClipToPadding(false);
            FrameLayout.LayoutParams rowLp = new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.CENTER);
            row.setLayoutParams(rowLp);

            int gapPx = dp(ctx, 20);

            // Pill 1: Fastboot (top) / Recovery (bottom)
            final PillSliderView leftPill = new PillSliderView(
                    ctx,
                    ICON_FASTBOOT,
                    ICON_RECOVERY,
                    false,
                    false,
                    new PillActionListener() {
                        @Override
                        public void onTopTriggered(PillSliderView view) {
                            dismissAndExec(dialog, root, new Runnable() {
                                @Override
                                public void run() {
                                    rebootMode(component, 3); // bootloader / fastboot
                                }
                            });
                        }

                        @Override
                        public void onBottomTriggered(PillSliderView view) {
                            dismissAndExec(dialog, root, new Runnable() {
                                @Override
                                public void run() {
                                    rebootMode(component, 2); // recovery
                                }
                            });
                        }
                    });

            // Pill 2: Power off (top) / Reboot (bottom)
            final PillSliderView centerPill = new PillSliderView(
                    ctx,
                    ICON_POWER,
                    ICON_REBOOT,
                    false,
                    false,
                    new PillActionListener() {
                        @Override
                        public void onTopTriggered(PillSliderView view) {
                            dismissAndExec(dialog, root, new Runnable() {
                                @Override
                                public void run() {
                                    triggerShutdown(component);
                                }
                            });
                        }

                        @Override
                        public void onBottomTriggered(PillSliderView view) {
                            dismissAndExec(dialog, root, new Runnable() {
                                @Override
                                public void run() {
                                    rebootMode(component, 0); // normal reboot
                                }
                            });
                        }
                    });

            // Pill 3: Airplane (top) / Silent (bottom)
            final PillSliderView rightPill = new PillSliderView(
                    ctx,
                    ICON_AIRPLANE,
                    ICON_SILENT,
                    isAirplaneOn(ctx),
                    isSilentOn(ctx),
                    new PillActionListener() {
                        @Override
                        public void onTopTriggered(PillSliderView view) {
                            boolean nowOn = toggleAirplane(ctx);
                            view.setTopActive(nowOn);
                            view.springBack();
                        }

                        @Override
                        public void onBottomTriggered(PillSliderView view) {
                            boolean nowOn = toggleSilent(ctx);
                            view.setBottomActive(nowOn);
                            view.springBack();
                        }
                    });

            row.addView(buildColumn(ctx, "Fastboot", "Recovery", leftPill, 0, gapPx / 2));
            row.addView(buildColumn(
                    ctx,
                    isVi ? "T\u1eaft ngu\u1ed3n" : "Power off",
                    isVi ? "Kh\u1edfi \u0111\u1ed9ng l\u1ea1i" : "Reboot",
                    centerPill,
                    gapPx / 2,
                    gapPx / 2));
            row.addView(buildColumn(
                    ctx,
                    isVi ? "M\u00e1y bay" : "Airplane",
                    isVi ? "Im l\u1eb7ng" : "Silent",
                    rightPill,
                    gapPx / 2,
                    0));

            root.addView(row);
            dialog.setContentView(root);

            dialog.setOnDismissListener(new DialogInterface.OnDismissListener() {
                @Override
                public void onDismiss(DialogInterface d) {
                    sActiveDialog = null;
                    try {
                        component.onGlobalActionsHidden();
                    } catch (Throwable ignored) {}
                }
            });

            // Smooth entry animation
            root.setAlpha(0f);
            row.setScaleX(0.92f);
            row.setScaleY(0.92f);

            try {
                dialog.show();
            } catch (Throwable firstShowErr) {
                if (win != null) {
                    WindowManager.LayoutParams lp = win.getAttributes();
                    lp.type = 2008; // TYPE_SYSTEM_DIALOG fallback
                    win.setAttributes(lp);
                }
                dialog.show();
            }

            sActiveDialog = new WeakReference<Dialog>(dialog);
            try {
                component.onGlobalActionsShown();
            } catch (Throwable ignored) {}

            root.animate().alpha(1f).setDuration(200).setInterpolator(new DecelerateInterpolator()).start();
            row.animate().scaleX(1f).scaleY(1f).setDuration(240).setInterpolator(new DecelerateInterpolator()).start();
        } catch (Throwable ignored) {}
    }

    private static View buildColumn(
            Context ctx, String topLabel, String bottomLabel, PillSliderView pill, int marginLeft, int marginRight) {
        LinearLayout col = new LinearLayout(ctx);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setGravity(Gravity.CENTER_HORIZONTAL);
        col.setClipChildren(false);
        col.setClipToPadding(false);

        LinearLayout.LayoutParams colLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        colLp.leftMargin = marginLeft;
        colLp.rightMargin = marginRight;
        col.setLayoutParams(colLp);

        TextView tvTop = makeLabel(ctx, topLabel);
        LinearLayout.LayoutParams topLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        topLp.bottomMargin = dp(ctx, 14);
        col.addView(tvTop, topLp);

        LinearLayout.LayoutParams pillLp = new LinearLayout.LayoutParams(dp(ctx, 74), dp(ctx, 290));
        col.addView(pill, pillLp);

        TextView tvBottom = makeLabel(ctx, bottomLabel);
        LinearLayout.LayoutParams botLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        botLp.topMargin = dp(ctx, 14);
        col.addView(tvBottom, botLp);

        return col;
    }

    private static TextView makeLabel(Context ctx, String text) {
        TextView tv = new TextView(ctx);
        tv.setText(text);
        tv.setTextColor(0xF0FFFFFF);
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13.5f);
        tv.setGravity(Gravity.CENTER);
        tv.setSingleLine(true);
        tv.setShadowLayer(dp(ctx, 4), 0f, dp(ctx, 1), 0x80000000);
        return tv;
    }

    private static void dismissAnimated(final Dialog dialog, View root) {
        try {
            root.animate()
                    .alpha(0f)
                    .setDuration(150)
                    .withEndAction(new Runnable() {
                        @Override
                        public void run() {
                            try {
                                dialog.dismiss();
                            } catch (Throwable ignored) {}
                        }
                    })
                    .start();
        } catch (Throwable t) {
            try {
                dialog.dismiss();
            } catch (Throwable ignored) {}
        }
    }

    private static void dismissAndExec(final Dialog dialog, View root, final Runnable action) {
        try {
            root.animate()
                    .alpha(0f)
                    .setDuration(140)
                    .withEndAction(new Runnable() {
                        @Override
                        public void run() {
                            try {
                                dialog.dismiss();
                            } catch (Throwable ignored) {}
                            action.run();
                        }
                    })
                    .start();
        } catch (Throwable t) {
            try {
                dialog.dismiss();
            } catch (Throwable ignored) {}
            action.run();
        }
    }

    private static void triggerShutdown(GlobalActionsComponent component) {
        try {
            component.shutdown();
        } catch (Throwable t) {
            try {
                IStatusBarService bar = component.mBarService;
                if (bar != null) {
                    bar.shutdown();
                }
            } catch (Throwable ignored) {}
        }
    }

    private static void rebootMode(GlobalActionsComponent component, int mode) {
        try {
            IStatusBarService bar = component.mBarService;
            if (bar != null) {
                bar.reboot(mode);
            }
        } catch (Throwable ignored) {}
    }

    private static boolean isAirplaneOn(Context ctx) {
        try {
            return Settings.Global.getInt(ctx.getContentResolver(), "airplane_mode_on", 0) != 0;
        } catch (Throwable t) {
            return false;
        }
    }

    private static boolean toggleAirplane(Context ctx) {
        boolean next = !isAirplaneOn(ctx);
        try {
            ConnectivityManager cm = (ConnectivityManager) ctx.getSystemService(Context.CONNECTIVITY_SERVICE);
            if (cm != null) {
                Method m = ConnectivityManager.class.getMethod("setAirplaneMode", boolean.class);
                m.invoke(cm, Boolean.valueOf(next));
                return next;
            }
        } catch (Throwable ignored) {}
        try {
            Settings.Global.putInt(ctx.getContentResolver(), "airplane_mode_on", next ? 1 : 0);
            Intent intent = new Intent("android.intent.action.AIRPLANE_MODE");
            intent.putExtra("state", next);
            ctx.sendBroadcast(intent);
        } catch (Throwable ignored) {}
        return next;
    }

    private static boolean isSilentOn(Context ctx) {
        try {
            AudioManager am = (AudioManager) ctx.getSystemService(Context.AUDIO_SERVICE);
            if (am != null) {
                return am.getRingerMode() != AudioManager.RINGER_MODE_NORMAL;
            }
        } catch (Throwable ignored) {}
        return false;
    }

    private static boolean toggleSilent(Context ctx) {
        try {
            AudioManager am = (AudioManager) ctx.getSystemService(Context.AUDIO_SERVICE);
            if (am == null) {
                return false;
            }
            boolean currentlySilent = am.getRingerMode() != AudioManager.RINGER_MODE_NORMAL;
            int targetMode = currentlySilent ? AudioManager.RINGER_MODE_NORMAL : AudioManager.RINGER_MODE_SILENT;
            try {
                Method m = AudioManager.class.getMethod("setRingerModeInternal", int.class);
                m.invoke(am, Integer.valueOf(targetMode));
                return !currentlySilent;
            } catch (Throwable ignored) {}
            try {
                am.setRingerMode(targetMode);
                return !currentlySilent;
            } catch (SecurityException se) {
                if (!currentlySilent) {
                    am.setRingerMode(AudioManager.RINGER_MODE_VIBRATE);
                    return true;
                }
            }
        } catch (Throwable ignored) {}
        return isSilentOn(ctx);
    }

    private static void applyWindowBlur(Window win, WindowManager.LayoutParams lp, int radius) {
        if (Build.VERSION.SDK_INT < 31) {
            return;
        }
        try {
            Method m1 = Window.class.getMethod("setBackgroundBlurRadius", int.class);
            m1.invoke(win, Integer.valueOf(radius));
        } catch (Throwable ignored) {}
        try {
            Method m2 = WindowManager.LayoutParams.class.getMethod("setBlurBehindRadius", int.class);
            m2.invoke(lp, Integer.valueOf(radius));
        } catch (Throwable ignored) {}
    }

    private static int dp(Context ctx, float dpVal) {
        DisplayMetrics dm = ctx.getResources().getDisplayMetrics();
        return (int) (dpVal * dm.density + 0.5f);
    }

    private interface PillActionListener {
        void onTopTriggered(PillSliderView view);
        void onBottomTriggered(PillSliderView view);
    }

    private static final class PillSliderView extends View {
        private final int mTopIcon;
        private final int mBottomIcon;
        private final PillActionListener mListener;
        private boolean mTopActive;
        private boolean mBottomActive;

        private final float mDensity;
        private final Paint mBgPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint mBorderPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint mThumbPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint mChevronPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint mDotPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint mIconPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint mIconFillPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF mPillRect = new RectF();
        private final Path mPath = new Path();

        private float mThumbOffset = 0f; // [-1f (top) .. 0f (center) .. +1f (bottom)]
        private float mDownY;
        private boolean mDragging;
        private boolean mHapticFired;
        private ValueAnimator mSpringAnim;

        PillSliderView(
                Context ctx,
                int topIcon,
                int bottomIcon,
                boolean topActive,
                boolean bottomActive,
                PillActionListener listener) {
            super(ctx);
            mTopIcon = topIcon;
            mBottomIcon = bottomIcon;
            mTopActive = topActive;
            mBottomActive = bottomActive;
            mListener = listener;
            mDensity = ctx.getResources().getDisplayMetrics().density;

            setLayerType(View.LAYER_TYPE_SOFTWARE, null);

            mBorderPaint.setStyle(Paint.Style.STROKE);
            mBorderPaint.setStrokeWidth(1.0f * mDensity);
            mBorderPaint.setColor(0x4DFFFFFF);

            mThumbPaint.setStyle(Paint.Style.FILL);
            mThumbPaint.setColor(0xFFFFFFFF);
            mThumbPaint.setShadowLayer(8f * mDensity, 0f, 3f * mDensity, 0x35000000);

            mChevronPaint.setStyle(Paint.Style.STROKE);
            mChevronPaint.setStrokeWidth(2.3f * mDensity);
            mChevronPaint.setStrokeCap(Paint.Cap.ROUND);
            mChevronPaint.setStrokeJoin(Paint.Join.ROUND);
            mChevronPaint.setColor(0xFF2979FF);

            mDotPaint.setStyle(Paint.Style.FILL);

            mIconPaint.setStyle(Paint.Style.STROKE);
            mIconPaint.setStrokeWidth(2.1f * mDensity);
            mIconPaint.setStrokeCap(Paint.Cap.ROUND);
            mIconPaint.setStrokeJoin(Paint.Join.ROUND);

            mIconFillPaint.setStyle(Paint.Style.FILL);
        }

        void setTopActive(boolean active) {
            mTopActive = active;
            invalidate();
        }

        void setBottomActive(boolean active) {
            mBottomActive = active;
            invalidate();
        }

        void springBack() {
            if (mSpringAnim != null) {
                mSpringAnim.cancel();
            }
            mSpringAnim = ValueAnimator.ofFloat(mThumbOffset, 0f);
            mSpringAnim.setDuration(280);
            mSpringAnim.setInterpolator(new OvershootInterpolator(1.1f));
            mSpringAnim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                @Override
                public void onAnimationUpdate(ValueAnimator anim) {
                    mThumbOffset = ((Float) anim.getAnimatedValue()).floatValue();
                    invalidate();
                }
            });
            mSpringAnim.start();
        }

        private float maxTravel(int h, int w) {
            float radius = w * 0.5f;
            float thumbR = w * 0.39f;
            return Math.max(1f, (h * 0.5f) - thumbR - (8f * mDensity));
        }

        @Override
        protected void onSizeChanged(int w, int h, int oldw, int oldh) {
            super.onSizeChanged(w, h, oldw, oldh);
            mBgPaint.setShader(new LinearGradient(
                    0f, 0f, 0f, h,
                    new int[] {0x66FFFFFF, 0x42FFFFFF, 0x66FFFFFF},
                    new float[] {0f, 0.5f, 1f},
                    Shader.TileMode.CLAMP));
        }

        @Override
        protected void onDraw(Canvas canvas) {
            int w = getWidth();
            int h = getHeight();
            if (w <= 0 || h <= 0) {
                return;
            }

            float cx = w * 0.5f;
            float cy = h * 0.5f;
            float pillRadius = w * 0.5f;
            float thumbR = w * 0.39f;
            float travel = maxTravel(h, w);
            float thumbY = cy + (mThumbOffset * travel);

            // 1. Translucent frosted glass pill background + subtle border
            float inset = 0.5f * mDensity;
            mPillRect.set(inset, inset, w - inset, h - inset);
            canvas.drawRoundRect(mPillRect, pillRadius, pillRadius, mBgPaint);
            canvas.drawRoundRect(mPillRect, pillRadius, pillRadius, mBorderPaint);

            // 2. Top & Bottom icon positions
            float topIconY = thumbR + 8f * mDensity;
            float botIconY = h - thumbR - 8f * mDensity;
            float iconSize = 12.5f * mDensity;

            // Active pill glow circles for toggle actions (Airplane / Silent)
            if (mTopActive) {
                mIconFillPaint.setColor(0x552979FF);
                canvas.drawCircle(cx, topIconY, 21f * mDensity, mIconFillPaint);
            }
            if (mBottomActive) {
                mIconFillPaint.setColor(0x552979FF);
                canvas.drawCircle(cx, botIconY, 21f * mDensity, mIconFillPaint);
            }

            // 3. Three subtle directional dots above & below center thumb
            float dotR = 2.0f * mDensity;
            float topSpanStart = cy - thumbR - 14f * mDensity;
            float topSpanEnd = topIconY + iconSize + 14f * mDensity;
            float botSpanStart = cy + thumbR + 14f * mDensity;
            float botSpanEnd = botIconY - iconSize - 14f * mDensity;

            float[] alphas = new float[] {0.80f, 0.52f, 0.28f};
            for (int i = 0; i < 3; i++) {
                float frac = i / 2.0f;
                float dyTop = topSpanStart + (topSpanEnd - topSpanStart) * frac;
                if (dyTop < thumbY - thumbR - 4f * mDensity) {
                    mDotPaint.setColor(Color.argb((int) (alphas[i] * 255), 255, 255, 255));
                    canvas.drawCircle(cx, dyTop, dotR, mDotPaint);
                }
                float dyBot = botSpanStart + (botSpanEnd - botSpanStart) * frac;
                if (dyBot > thumbY + thumbR + 4f * mDensity) {
                    mDotPaint.setColor(Color.argb((int) (alphas[i] * 255), 255, 255, 255));
                    canvas.drawCircle(cx, dyBot, dotR, mDotPaint);
                }
            }

            // 4. Top & Bottom vector icons (fade softly as thumb covers them)
            int topAlpha = (int) (255 * Math.max(0.25f, Math.min(1f, 1f + mThumbOffset * 0.6f)));
            int botAlpha = (int) (255 * Math.max(0.25f, Math.min(1f, 1f - mThumbOffset * 0.6f)));
            drawIcon(canvas, mTopIcon, cx, topIconY, iconSize, topAlpha, mTopActive);
            drawIcon(canvas, mBottomIcon, cx, botIconY, iconSize, botAlpha, mBottomActive);

            // 5. Draggable pure-white circular thumb + blue up/down chevrons
            canvas.drawCircle(cx, thumbY, thumbR, mThumbPaint);

            float chW = 5.2f * mDensity;
            float chH = 3.6f * mDensity;
            float chGap = 3.2f * mDensity;
            // Up chevron (^)
            mPath.reset();
            mPath.moveTo(cx - chW, thumbY - chGap);
            mPath.lineTo(cx, thumbY - chGap - chH);
            mPath.lineTo(cx + chW, thumbY - chGap);
            canvas.drawPath(mPath, mChevronPaint);
            // Down chevron (v)
            mPath.reset();
            mPath.moveTo(cx - chW, thumbY + chGap);
            mPath.lineTo(cx, thumbY + chGap + chH);
            mPath.lineTo(cx + chW, thumbY + chGap);
            canvas.drawPath(mPath, mChevronPaint);
        }

        private void drawIcon(Canvas c, int type, float cx, float cy, float r, int alpha, boolean active) {
            int col = Color.argb(alpha, 255, 255, 255);
            mIconPaint.setColor(col);
            mIconFillPaint.setColor(col);

            if (type == ICON_FASTBOOT) {
                // CPU chip outline + 3 pins on each side (matches screenshot!)
                float box = r * 0.62f;
                mPillRect.set(cx - box, cy - box, cx + box, cy + box);
                c.drawRoundRect(mPillRect, 2.5f * mDensity, 2.5f * mDensity, mIconPaint);
                float pinLen = r * 0.34f;
                for (int i = -1; i <= 1; i++) {
                    float off = i * (box * 0.55f);
                    c.drawLine(cx + off, cy - box, cx + off, cy - box - pinLen, mIconPaint);
                    c.drawLine(cx + off, cy + box, cx + off, cy + box + pinLen, mIconPaint);
                    c.drawLine(cx - box, cy + off, cx - box - pinLen, cy + off, mIconPaint);
                    c.drawLine(cx + box, cy + off, cx + box + pinLen, cy + off, mIconPaint);
                }
            } else if (type == ICON_RECOVERY) {
                // Rounded cross / medical-recovery plus outline (matches screenshot!)
                float arm = r * 0.88f;
                float thick = r * 0.30f;
                mPath.reset();
                mPath.moveTo(cx - thick, cy - arm);
                mPath.lineTo(cx + thick, cy - arm);
                mPath.lineTo(cx + thick, cy - thick);
                mPath.lineTo(cx + arm, cy - thick);
                mPath.lineTo(cx + arm, cy + thick);
                mPath.lineTo(cx + thick, cy + thick);
                mPath.lineTo(cx + thick, cy + arm);
                mPath.lineTo(cx - thick, cy + arm);
                mPath.lineTo(cx - thick, cy + thick);
                mPath.lineTo(cx - arm, cy + thick);
                mPath.lineTo(cx - arm, cy - thick);
                mPath.lineTo(cx - thick, cy - thick);
                mPath.close();
                c.drawPath(mPath, mIconPaint);
            } else if (type == ICON_POWER) {
                // Classic power symbol: open arc + vertical stem
                mPillRect.set(cx - r * 0.85f, cy - r * 0.85f, cx + r * 0.85f, cy + r * 0.85f);
                c.drawArc(mPillRect, -55f, 290f, false, mIconPaint);
                c.drawLine(cx, cy - r * 1.0f, cx, cy - r * 0.15f, mIconPaint);
            } else if (type == ICON_REBOOT) {
                // Circular refresh arrow
                float rr = r * 0.85f;
                mPillRect.set(cx - rr, cy - rr, cx + rr, cy + rr);
                c.drawArc(mPillRect, 35f, 295f, false, mIconPaint);
                float ax = cx + rr * 0.82f;
                float ay = cy - rr * 0.55f;
                mPath.reset();
                mPath.moveTo(ax - 4.2f * mDensity, ay - 0.5f * mDensity);
                mPath.lineTo(ax + 0.8f * mDensity, ay + 1.8f * mDensity);
                mPath.lineTo(ax + 1.8f * mDensity, ay - 3.6f * mDensity);
                c.drawPath(mPath, mIconPaint);
            } else if (type == ICON_AIRPLANE) {
                // Solid airplane silhouette + diagonal slash when OFF
                c.save();
                c.translate(cx, cy);
                c.rotate(45f);
                mPath.reset();
                mPath.moveTo(0f, -r * 0.95f);
                mPath.lineTo(r * 0.16f, -r * 0.25f);
                mPath.lineTo(r * 0.92f, r * 0.15f);
                mPath.lineTo(r * 0.92f, r * 0.35f);
                mPath.lineTo(r * 0.16f, r * 0.14f);
                mPath.lineTo(r * 0.16f, r * 0.62f);
                mPath.lineTo(r * 0.44f, r * 0.82f);
                mPath.lineTo(r * 0.44f, r * 0.96f);
                mPath.lineTo(0f, r * 0.82f);
                mPath.lineTo(-r * 0.44f, r * 0.96f);
                mPath.lineTo(-r * 0.44f, r * 0.82f);
                mPath.lineTo(-r * 0.16f, r * 0.62f);
                mPath.lineTo(-r * 0.16f, r * 0.14f);
                mPath.lineTo(-r * 0.92f, r * 0.35f);
                mPath.lineTo(-r * 0.92f, r * 0.15f);
                mPath.lineTo(-r * 0.16f, -r * 0.25f);
                mPath.close();
                c.drawPath(mPath, mIconFillPaint);
                c.restore();
                if (!active) {
                    c.drawLine(cx - r * 0.85f, cy - r * 0.85f, cx + r * 0.85f, cy + r * 0.85f, mIconPaint);
                }
            } else if (type == ICON_SILENT) {
                // Solid bell + clapper + diagonal slash when Silent is ON
                mPath.reset();
                mPath.moveTo(cx, cy - r * 0.88f);
                mPath.cubicTo(cx - r * 0.55f, cy - r * 0.88f, cx - r * 0.62f, cy - r * 0.2f, cx - r * 0.62f, cy + r * 0.22f);
                mPath.lineTo(cx - r * 0.82f, cy + r * 0.52f);
                mPath.lineTo(cx + r * 0.82f, cy + r * 0.52f);
                mPath.lineTo(cx + r * 0.62f, cy + r * 0.22f);
                mPath.cubicTo(cx + r * 0.62f, cy - r * 0.2f, cx + r * 0.55f, cy - r * 0.88f, cx, cy - r * 0.88f);
                mPath.close();
                c.drawPath(mPath, mIconFillPaint);
                c.drawCircle(cx, cy + r * 0.78f, r * 0.20f, mIconFillPaint);
                if (active) {
                    c.drawLine(cx - r * 0.85f, cy - r * 0.85f, cx + r * 0.85f, cy + r * 0.85f, mIconPaint);
                }
            }
        }

        @Override
        public boolean onTouchEvent(MotionEvent event) {
            int action = event.getActionMasked();
            float travel = maxTravel(getHeight(), getWidth());
            if (action == MotionEvent.ACTION_DOWN) {
                if (mSpringAnim != null) {
                    mSpringAnim.cancel();
                }
                mDownY = event.getY();
                mDragging = true;
                mHapticFired = false;
                getParent().requestDisallowInterceptTouchEvent(true);
                return true;
            } else if (action == MotionEvent.ACTION_MOVE && mDragging) {
                float dy = event.getY() - mDownY;
                float next = Math.max(-1f, Math.min(1f, dy / travel));
                mThumbOffset = next;
                if (Math.abs(next) >= 0.72f) {
                    if (!mHapticFired) {
                        performHapticFeedback(4); // HapticFeedbackConstants.CLOCK_TICK
                        mHapticFired = true;
                    }
                } else {
                    mHapticFired = false;
                }
                invalidate();
                return true;
            } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
                mDragging = false;
                if (action == MotionEvent.ACTION_UP && mThumbOffset <= -0.72f) {
                    mThumbOffset = -1f;
                    invalidate();
                    performHapticFeedback(HapticFeedbackConstants.LONG_PRESS);
                    mListener.onTopTriggered(this);
                } else if (action == MotionEvent.ACTION_UP && mThumbOffset >= 0.72f) {
                    mThumbOffset = 1f;
                    invalidate();
                    performHapticFeedback(HapticFeedbackConstants.LONG_PRESS);
                    mListener.onBottomTriggered(this);
                } else {
                    springBack();
                }
                return true;
            }
            return super.onTouchEvent(event);
        }
    }
}
