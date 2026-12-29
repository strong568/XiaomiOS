.class public final synthetic Lcom/miui/systemui/mi17/OwnerPrivacyHost$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/Object;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Ljava/lang/Integer;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;ZLjava/lang/Integer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/miui/systemui/mi17/OwnerPrivacyHost$$ExternalSyntheticLambda3;->f$0:Ljava/lang/Object;

    iput-boolean p2, p0, Lcom/miui/systemui/mi17/OwnerPrivacyHost$$ExternalSyntheticLambda3;->f$1:Z

    iput-object p3, p0, Lcom/miui/systemui/mi17/OwnerPrivacyHost$$ExternalSyntheticLambda3;->f$2:Ljava/lang/Integer;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/miui/systemui/mi17/OwnerPrivacyHost$$ExternalSyntheticLambda3;->f$0:Ljava/lang/Object;

    iget-boolean v1, p0, Lcom/miui/systemui/mi17/OwnerPrivacyHost$$ExternalSyntheticLambda3;->f$1:Z

    iget-object v2, p0, Lcom/miui/systemui/mi17/OwnerPrivacyHost$$ExternalSyntheticLambda3;->f$2:Ljava/lang/Integer;

    invoke-static {v0, v1, v2}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->lambda$result$4(Ljava/lang/Object;ZLjava/lang/Integer;)V

    return-void
.end method
