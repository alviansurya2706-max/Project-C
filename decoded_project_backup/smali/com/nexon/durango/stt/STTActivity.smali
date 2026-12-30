.class public Lcom/nexon/durango/stt/STTActivity;
.super Lcom/unity3d/player/UnityPlayerActivity;
.source "STTActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nexon/durango/stt/STTActivity$STTListener;
    }
.end annotation


# static fields
.field private static _listener:Lcom/nexon/durango/stt/MyRecognitionListener;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerActivity;-><init>()V

    return-void
.end method

.method public static final getInstance()Lcom/nexon/durango/stt/MyRecognitionListener;
    .locals 2

    const-string v0, "STT"

    const-string v1, "getInstance"

    .line 37
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 46
    sget-object v0, Lcom/nexon/durango/stt/STTActivity;->_listener:Lcom/nexon/durango/stt/MyRecognitionListener;

    if-nez v0, :cond_0

    const-string v0, "STT"

    const-string v1, "_instance == null"

    .line 48
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    new-instance v0, Lcom/nexon/durango/stt/MyRecognitionListener;

    invoke-direct {v0}, Lcom/nexon/durango/stt/MyRecognitionListener;-><init>()V

    sput-object v0, Lcom/nexon/durango/stt/STTActivity;->_listener:Lcom/nexon/durango/stt/MyRecognitionListener;

    .line 50
    sget-object v0, Lcom/nexon/durango/stt/STTActivity;->_listener:Lcom/nexon/durango/stt/MyRecognitionListener;

    invoke-virtual {v0}, Lcom/nexon/durango/stt/MyRecognitionListener;->onResume()V

    .line 52
    :cond_0
    sget-object v0, Lcom/nexon/durango/stt/STTActivity;->_listener:Lcom/nexon/durango/stt/MyRecognitionListener;

    return-object v0
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 111
    invoke-super {p0, p1, p2, p3}, Lcom/unity3d/player/UnityPlayerActivity;->onActivityResult(IILandroid/content/Intent;)V

    .line 113
    invoke-static {}, Lcom/nexon/durango/stt/STTActivity;->getInstance()Lcom/nexon/durango/stt/MyRecognitionListener;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/nexon/durango/stt/MyRecognitionListener;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 78
    invoke-super {p0, p1}, Lcom/unity3d/player/UnityPlayerActivity;->onCreate(Landroid/os/Bundle;)V

    const-string p1, "STT"

    const-string v0, "onCreate"

    .line 79
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 70
    invoke-super {p0}, Lcom/unity3d/player/UnityPlayerActivity;->onDestroy()V

    .line 71
    invoke-static {}, Lcom/nexon/durango/stt/STTActivity;->getInstance()Lcom/nexon/durango/stt/MyRecognitionListener;

    move-result-object v0

    invoke-virtual {v0}, Lcom/nexon/durango/stt/MyRecognitionListener;->onDestroy()V

    return-void
.end method

.method public onPause()V
    .locals 1

    .line 95
    invoke-super {p0}, Lcom/unity3d/player/UnityPlayerActivity;->onPause()V

    .line 98
    invoke-static {}, Lcom/nexon/durango/stt/STTActivity;->getInstance()Lcom/nexon/durango/stt/MyRecognitionListener;

    move-result-object v0

    invoke-virtual {v0}, Lcom/nexon/durango/stt/MyRecognitionListener;->onPause()V

    return-void
.end method

.method public onResume()V
    .locals 1

    .line 85
    invoke-super {p0}, Lcom/unity3d/player/UnityPlayerActivity;->onResume()V

    .line 88
    invoke-static {}, Lcom/nexon/durango/stt/STTActivity;->getInstance()Lcom/nexon/durango/stt/MyRecognitionListener;

    move-result-object v0

    invoke-virtual {v0}, Lcom/nexon/durango/stt/MyRecognitionListener;->onResume()V

    return-void
.end method
