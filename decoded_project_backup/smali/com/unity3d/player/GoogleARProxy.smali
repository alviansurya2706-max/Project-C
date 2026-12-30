.class Lcom/unity3d/player/GoogleARProxy;
.super Lcom/unity3d/player/b;


# instance fields
.field private f:Z


# direct methods
.method constructor <init>(Lcom/unity3d/player/d;)V
    .locals 1

    const-string v0, "Google AR"

    invoke-direct {p0, v0, p1}, Lcom/unity3d/player/b;-><init>(Ljava/lang/String;Lcom/unity3d/player/d;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/unity3d/player/GoogleARProxy;->f:Z

    return-void
.end method

.method public static a()Z
    .locals 5

    const/4 v0, 0x1

    :try_start_0
    const-class v1, Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    const-string v2, "com.unity3d.unitygar.GoogleAR"

    invoke-virtual {v1, v2}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    new-instance v4, Lcom/unity3d/player/m;

    invoke-direct {v4, v1, v3}, Lcom/unity3d/player/m;-><init>(Ljava/lang/Class;Ljava/lang/Object;)V

    const-string v1, "getClassVersion"

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v4, v1, v3}, Lcom/unity3d/player/m;->a(Ljava/lang/String;[Ljava/lang/Class;)V

    const-string v1, "getClassVersion"

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v4, v1, v3}, Lcom/unity3d/player/m;->a(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    if-lez v1, :cond_0

    const-string v1, "Unity"

    const-string v3, "Loading ARCore V1+ path."

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_0
    const-string v1, "Unity"

    const-string v2, "Loading ARCore Preview path (Version <= 1)."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    const-string v1, "Unity"

    const-string v2, "Loading ARCore Preview path."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method private a(Ljava/lang/ClassLoader;)Z
    .locals 5

    iget-boolean v0, p0, Lcom/unity3d/player/GoogleARProxy;->f:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    :try_start_0
    const-string v2, "com.unity3d.unitygar.GoogleAR"

    invoke-virtual {p1, v2}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    new-array v2, v0, [Ljava/lang/Class;

    invoke-virtual {p1, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    new-array v3, v0, [Ljava/lang/Object;

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    new-instance v3, Lcom/unity3d/player/m;

    invoke-direct {v3, p1, v2}, Lcom/unity3d/player/m;-><init>(Ljava/lang/Class;Ljava/lang/Object;)V

    const-string p1, "initialize"

    new-array v2, v1, [Ljava/lang/Class;

    const-class v4, Landroid/app/Activity;

    aput-object v4, v2, v0

    invoke-virtual {v3, p1, v2}, Lcom/unity3d/player/m;->a(Ljava/lang/String;[Ljava/lang/Class;)V

    const-string p1, "create"

    new-array v2, v0, [Ljava/lang/Class;

    invoke-virtual {v3, p1, v2}, Lcom/unity3d/player/m;->a(Ljava/lang/String;[Ljava/lang/Class;)V

    const-string p1, "pause"

    new-array v2, v0, [Ljava/lang/Class;

    invoke-virtual {v3, p1, v2}, Lcom/unity3d/player/m;->a(Ljava/lang/String;[Ljava/lang/Class;)V

    const-string p1, "resume"

    new-array v2, v0, [Ljava/lang/Class;

    invoke-virtual {v3, p1, v2}, Lcom/unity3d/player/m;->a(Ljava/lang/String;[Ljava/lang/Class;)V

    iput-object v3, p0, Lcom/unity3d/player/GoogleARProxy;->a:Lcom/unity3d/player/m;

    iput-boolean v1, p0, Lcom/unity3d/player/GoogleARProxy;->f:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    :catch_0
    move-exception p1

    iget-object v1, p0, Lcom/unity3d/player/GoogleARProxy;->b:Lcom/unity3d/player/d;

    const-string v2, "Google AR Error"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, v2, p1}, Lcom/unity3d/player/d;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method private final native tangoOnCreate(Landroid/app/Activity;)V
.end method

.method private final native tangoOnServiceConnected(Landroid/os/IBinder;)V
.end method

.method private final native tangoOnStop()V
.end method


# virtual methods
.method final a(Landroid/app/Activity;Landroid/content/Context;)V
    .locals 1

    const-class v0, Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/unity3d/player/GoogleARProxy;->a(Ljava/lang/ClassLoader;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iput-object p2, p0, Lcom/unity3d/player/GoogleARProxy;->c:Landroid/content/Context;

    new-instance p2, Lcom/unity3d/player/GoogleARProxy$1;

    invoke-direct {p2, p0, p1}, Lcom/unity3d/player/GoogleARProxy$1;-><init>(Lcom/unity3d/player/GoogleARProxy;Landroid/app/Activity;)V

    invoke-virtual {p0, p2}, Lcom/unity3d/player/GoogleARProxy;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method final b()V
    .locals 1

    new-instance v0, Lcom/unity3d/player/GoogleARProxy$2;

    invoke-direct {v0, p0}, Lcom/unity3d/player/GoogleARProxy$2;-><init>(Lcom/unity3d/player/GoogleARProxy;)V

    invoke-virtual {p0, v0}, Lcom/unity3d/player/GoogleARProxy;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method final c()V
    .locals 1

    new-instance v0, Lcom/unity3d/player/GoogleARProxy$3;

    invoke-direct {v0, p0}, Lcom/unity3d/player/GoogleARProxy$3;-><init>(Lcom/unity3d/player/GoogleARProxy;)V

    invoke-virtual {p0, v0}, Lcom/unity3d/player/GoogleARProxy;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method final d()V
    .locals 1

    new-instance v0, Lcom/unity3d/player/GoogleARProxy$4;

    invoke-direct {v0, p0}, Lcom/unity3d/player/GoogleARProxy$4;-><init>(Lcom/unity3d/player/GoogleARProxy;)V

    invoke-virtual {p0, v0}, Lcom/unity3d/player/GoogleARProxy;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final e()Z
    .locals 1

    iget-boolean v0, p0, Lcom/unity3d/player/GoogleARProxy;->f:Z

    return v0
.end method
