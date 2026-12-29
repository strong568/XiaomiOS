.class public Landroid/widget/MyScrollTextView;
.super Landroid/widget/TextView;
.source "MyScrollTextView.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"  # Landroid/content/Context;

    .prologue
    const/4 v1, 0x1

    .line 15
    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 16
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p0, v0}, Landroid/widget/MyScrollTextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 17
    invoke-virtual {p0, v1}, Landroid/widget/MyScrollTextView;->setHorizontallyScrolling(Z)V

    .line 18
    invoke-virtual {p0, v1}, Landroid/widget/MyScrollTextView;->setMaxLines(I)V

    .line 19
    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Landroid/widget/MyScrollTextView;->setMarqueeRepeatLimit(I)V

    .line 20
    invoke-virtual {p0, v1}, Landroid/widget/MyScrollTextView;->setSingleLine(Z)V

    .line 21
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 5
    .param p1, "context"  # Landroid/content/Context;
    .param p2, "attrs"  # Landroid/util/AttributeSet;

    .prologue
    const/4 v1, 0x1

    .line 42
    invoke-direct {p0, p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 43
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p0, v0}, Landroid/widget/MyScrollTextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 44
    invoke-virtual {p0, v1}, Landroid/widget/MyScrollTextView;->setHorizontallyScrolling(Z)V

    .line 45
    invoke-virtual {p0, v1}, Landroid/widget/MyScrollTextView;->setMaxLines(I)V

    .line 46
    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Landroid/widget/MyScrollTextView;->setMarqueeRepeatLimit(I)V

    .line 47
    invoke-virtual {p0, v1}, Landroid/widget/MyScrollTextView;->setSingleLine(Z)V

    .line 48
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 6
    .param p1, "context"  # Landroid/content/Context;
    .param p2, "attrs"  # Landroid/util/AttributeSet;
    .param p3, "defStyleAttr"  # I

    .prologue
    const/4 v1, 0x1

    .line 24
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 25
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p0, v0}, Landroid/widget/MyScrollTextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 26
    invoke-virtual {p0, v1}, Landroid/widget/MyScrollTextView;->setHorizontallyScrolling(Z)V

    .line 27
    invoke-virtual {p0, v1}, Landroid/widget/MyScrollTextView;->setMaxLines(I)V

    .line 28
    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Landroid/widget/MyScrollTextView;->setMarqueeRepeatLimit(I)V

    .line 29
    invoke-virtual {p0, v1}, Landroid/widget/MyScrollTextView;->setSingleLine(Z)V

    .line 30
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 7
    .param p1, "context"  # Landroid/content/Context;
    .param p2, "attrs"  # Landroid/util/AttributeSet;
    .param p3, "defStyleAttr"  # I
    .param p4, "defStyleRes"  # I

    .prologue
    const/4 v1, 0x1

    .line 33
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 34
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p0, v0}, Landroid/widget/MyScrollTextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 35
    invoke-virtual {p0, v1}, Landroid/widget/MyScrollTextView;->setHorizontallyScrolling(Z)V

    .line 36
    invoke-virtual {p0, v1}, Landroid/widget/MyScrollTextView;->setMaxLines(I)V

    .line 37
    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Landroid/widget/MyScrollTextView;->setMarqueeRepeatLimit(I)V

    .line 38
    invoke-virtual {p0, v1}, Landroid/widget/MyScrollTextView;->setSingleLine(Z)V

    .line 39
    return-void
.end method


# virtual methods
.method public isFocused()Z
    .registers 2

    .prologue
    .line 73
    const/4 v0, 0x1

    return v0
.end method

.method protected onFocusChanged(ZILandroid/graphics/Rect;)V
    .registers 4
    .param p1, "focused"  # Z
    .param p2, "direction"  # I
    .param p3, "previouslyFocusedRect"  # Landroid/graphics/Rect;

    .prologue
    .line 59
    if-eqz p1, :cond_5

    .line 60
    invoke-super {p0, p1, p2, p3}, Landroid/widget/TextView;->onFocusChanged(ZILandroid/graphics/Rect;)V

    .line 62
    :cond_5
    return-void
.end method

.method public onMeasure(II)V
    .registers 10
    .param p1, "i"  # I
    .param p2, "i2"  # I

    .prologue
    .line 99
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    .line 100
    .local v1, "size":I
    invoke-super {p0, p1, p2}, Landroid/widget/TextView;->onMeasure(II)V

    .line 101
    invoke-virtual {p0}, Landroid/widget/MyScrollTextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v3

    .line 102
    .local v3, "tf":Landroid/graphics/Typeface;
    invoke-virtual {p0}, Landroid/widget/MyScrollTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 103
    .local v0, "charSequence":Ljava/lang/CharSequence;
    if-eqz v0, :cond_3c

    .line 104
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    .line 106
    .local v2, "text":Ljava/lang/String;
    if-eqz v3, :cond_3c

    invoke-virtual {v3}, Landroid/graphics/Typeface;->getStyle()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_3c

    invoke-virtual {p0}, Landroid/widget/MyScrollTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v5

    float-to-int v4, v5

    .local v4, "width":I
    if-ge v4, v1, :cond_3c

    .line 107
    invoke-virtual {p0}, Landroid/widget/MyScrollTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v5

    const-string v6, "."

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v5

    float-to-int v5, v5

    add-int/2addr v5, v4

    invoke-virtual {p0}, Landroid/widget/MyScrollTextView;->getMeasuredHeight()I

    move-result v6

    invoke-virtual {p0, v5, v6}, Landroid/widget/MyScrollTextView;->setMeasuredDimension(II)V

    .line 110
    .end local v2  # "text":Ljava/lang/String;
    .end local v4  # "width":I
    :cond_3c
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .registers 2
    .param p1, "focused"  # Z

    .prologue
    .line 66
    if-eqz p1, :cond_5

    .line 67
    invoke-super {p0, p1}, Landroid/widget/TextView;->onWindowFocusChanged(Z)V

    .line 69
    :cond_5
    return-void
.end method

.method public setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
    .registers 3
    .param p1, "where"  # Landroid/text/TextUtils$TruncateAt;

    .prologue
    .line 78
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;

    invoke-super {p0, v0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 79
    return-void
.end method

.method public setHorizontallyScrolling(Z)V
    .registers 3
    .param p1, "whether"  # Z

    .prologue
    .line 95
    const/4 v0, 0x1

    invoke-super {p0, v0}, Landroid/widget/TextView;->setHorizontallyScrolling(Z)V

    .line 96
    return-void
.end method

.method public setMarqueeRepeatLimit(I)V
    .registers 2
    .param p1, "marqueeLimit"  # I

    .prologue
    .line 83
    const/4 p1, -0x1

    .line 84
    invoke-super {p0, p1}, Landroid/widget/TextView;->setMarqueeRepeatLimit(I)V

    .line 85
    return-void
.end method

.method public setMaxLines(I)V
    .registers 2
    .param p1, "maxLines"  # I

    .prologue
    .line 89
    const/4 p1, 0x1

    .line 90
    invoke-super {p0, p1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 91
    return-void
.end method

.method public setSingleLine(Z)V
    .registers 3
    .param p1, "singleLine"  # Z

    .prologue
    .line 53
    const/4 v0, 0x1

    invoke-super {p0, v0}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 54
    return-void
.end method
