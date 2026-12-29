.class Landroid/preference/ColorPickerDialog$1;
.super Ljava/lang/Object;
.source "ColorPickerDialog.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/preference/ColorPickerDialog;->setUp(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/preference/ColorPickerDialog;


# direct methods
.method constructor <init>(Landroid/preference/ColorPickerDialog;)V
    .registers 2
    .param p1, "this$0"  # Landroid/preference/ColorPickerDialog;

    .prologue
    .line 146
    iput-object p1, p0, Landroid/preference/ColorPickerDialog$1;->this$0:Landroid/preference/ColorPickerDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .registers 13
    .param p1, "v"  # Landroid/widget/TextView;
    .param p2, "actionId"  # I
    .param p3, "event"  # Landroid/view/KeyEvent;

    .prologue
    const/4 v4, 0x1

    const/4 v5, 0x0

    const/high16 v8, -0x10000

    .line 150
    const/4 v6, 0x6

    if-ne p2, v6, :cond_6a

    .line 151
    invoke-virtual {p1}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v6

    const-string v7, "input_method"

    invoke-virtual {v6, v7}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/inputmethod/InputMethodManager;

    .line 152
    .local v2, "imm":Landroid/view/inputmethod/InputMethodManager;
    invoke-virtual {p1}, Landroid/widget/TextView;->getWindowToken()Landroid/os/IBinder;

    move-result-object v6

    invoke-virtual {v2, v6, v5}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 153
    iget-object v5, p0, Landroid/preference/ColorPickerDialog$1;->this$0:Landroid/preference/ColorPickerDialog;

    invoke-static {v5}, Landroid/preference/ColorPickerDialog;->access$000(Landroid/preference/ColorPickerDialog;)Landroid/widget/EditText;

    move-result-object v5

    invoke-virtual {v5}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 154
    .local v3, "s":Ljava/lang/String;
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x5

    if-le v5, v6, :cond_60

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v6, 0xa

    if-ge v5, v6, :cond_60

    .line 156
    :try_start_37
    invoke-static {v3}, Landroid/preference/ColorPickerDialog;->convertToColorInt(Ljava/lang/String;)I

    move-result v0

    .line 157
    .local v0, "c":I
    iget-object v5, p0, Landroid/preference/ColorPickerDialog$1;->this$0:Landroid/preference/ColorPickerDialog;

    invoke-static {v5}, Landroid/preference/ColorPickerDialog;->access$100(Landroid/preference/ColorPickerDialog;)Landroid/preference/ColorPickerView;

    move-result-object v5

    const/4 v6, 0x1

    invoke-virtual {v5, v0, v6}, Landroid/preference/ColorPickerView;->setColor(IZ)V

    .line 158
    iget-object v5, p0, Landroid/preference/ColorPickerDialog$1;->this$0:Landroid/preference/ColorPickerDialog;

    invoke-static {v5}, Landroid/preference/ColorPickerDialog;->access$000(Landroid/preference/ColorPickerDialog;)Landroid/widget/EditText;

    move-result-object v5

    iget-object v6, p0, Landroid/preference/ColorPickerDialog$1;->this$0:Landroid/preference/ColorPickerDialog;

    invoke-static {v6}, Landroid/preference/ColorPickerDialog;->access$200(Landroid/preference/ColorPickerDialog;)Landroid/content/res/ColorStateList;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setTextColor(Landroid/content/res/ColorStateList;)V
    :try_end_54
    .catch Ljava/lang/IllegalArgumentException; {:try_start_37 .. :try_end_54} :catch_55

    .line 167
    .end local v0  # "c":I
    .end local v2  # "imm":Landroid/view/inputmethod/InputMethodManager;
    .end local v3  # "s":Ljava/lang/String;
    :goto_54
    return v4

    .line 159
    .restart local v2  # "imm":Landroid/view/inputmethod/InputMethodManager;
    .restart local v3  # "s":Ljava/lang/String;
    :catch_55
    move-exception v1

    .line 160
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    iget-object v5, p0, Landroid/preference/ColorPickerDialog$1;->this$0:Landroid/preference/ColorPickerDialog;

    invoke-static {v5}, Landroid/preference/ColorPickerDialog;->access$000(Landroid/preference/ColorPickerDialog;)Landroid/widget/EditText;

    move-result-object v5

    invoke-virtual {v5, v8}, Landroid/widget/EditText;->setTextColor(I)V

    goto :goto_54

    .line 163
    .end local v1  # "e":Ljava/lang/IllegalArgumentException;
    :cond_60
    iget-object v5, p0, Landroid/preference/ColorPickerDialog$1;->this$0:Landroid/preference/ColorPickerDialog;

    invoke-static {v5}, Landroid/preference/ColorPickerDialog;->access$000(Landroid/preference/ColorPickerDialog;)Landroid/widget/EditText;

    move-result-object v5

    invoke-virtual {v5, v8}, Landroid/widget/EditText;->setTextColor(I)V

    goto :goto_54

    .end local v2  # "imm":Landroid/view/inputmethod/InputMethodManager;
    .end local v3  # "s":Ljava/lang/String;
    :cond_6a
    move v4, v5

    .line 167
    goto :goto_54
.end method
