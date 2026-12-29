.class public final synthetic Landroid/Utils/-$$Lambda$SaveImageHelper$t2g5mX7PQpKPP7ITu9v_xi8aFhw;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method public synthetic constructor <init>(Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/Utils/-$$Lambda$SaveImageHelper$t2g5mX7PQpKPP7ITu9v_xi8aFhw;->f$0:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Landroid/Utils/-$$Lambda$SaveImageHelper$t2g5mX7PQpKPP7ITu9v_xi8aFhw;->f$0:Ljava/util/concurrent/atomic/AtomicBoolean;

    check-cast p1, Ljava/nio/file/Path;

    invoke-static {v0, p1}, Landroid/Utils/SaveImageHelper;->lambda$checkFile$0(Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/nio/file/Path;)V

    return-void
.end method
