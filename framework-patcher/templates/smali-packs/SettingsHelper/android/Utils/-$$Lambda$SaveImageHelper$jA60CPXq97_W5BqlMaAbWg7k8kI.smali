.class public final synthetic Landroid/Utils/-$$Lambda$SaveImageHelper$jA60CPXq97_W5BqlMaAbWg7k8kI;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/function/Consumer;


# static fields
.field public static final synthetic INSTANCE:Landroid/Utils/-$$Lambda$SaveImageHelper$jA60CPXq97_W5BqlMaAbWg7k8kI;


# direct methods
.method static synthetic constructor <clinit>()V
    .registers 1

    new-instance v0, Landroid/Utils/-$$Lambda$SaveImageHelper$jA60CPXq97_W5BqlMaAbWg7k8kI;

    invoke-direct {v0}, Landroid/Utils/-$$Lambda$SaveImageHelper$jA60CPXq97_W5BqlMaAbWg7k8kI;-><init>()V

    sput-object v0, Landroid/Utils/-$$Lambda$SaveImageHelper$jA60CPXq97_W5BqlMaAbWg7k8kI;->INSTANCE:Landroid/Utils/-$$Lambda$SaveImageHelper$jA60CPXq97_W5BqlMaAbWg7k8kI;

    return-void
.end method

.method private synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Ljava/nio/file/Path;

    invoke-static {p1}, Landroid/Utils/SaveImageHelper;->lambda$deleteAll$2(Ljava/nio/file/Path;)V

    return-void
.end method
