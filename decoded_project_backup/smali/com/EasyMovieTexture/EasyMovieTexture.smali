.class public Lcom/EasyMovieTexture/EasyMovieTexture;
.super Ljava/lang/Object;
.source "EasyMovieTexture.java"

# interfaces
.implements Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;
.implements Landroid/media/MediaPlayer$OnBufferingUpdateListener;
.implements Landroid/media/MediaPlayer$OnCompletionListener;
.implements Landroid/media/MediaPlayer$OnErrorListener;
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;
    }
.end annotation


# static fields
.field private static final GL_TEXTURE_EXTERNAL_OES:I = 0x8d65

.field public static m_objCtrl:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/EasyMovieTexture/EasyMovieTexture;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private m_MediaPlayer:Landroid/media/MediaPlayer;

.field private m_Surface:Landroid/view/Surface;

.field private m_SurfaceTexture:Landroid/graphics/SurfaceTexture;

.field private m_UnityActivity:Landroid/app/Activity;

.field private m_bRockchip:Z

.field private m_bSplitOBB:Z

.field public m_bUpdate:Z

.field private m_iCurrentSeekPercent:I

.field private m_iCurrentSeekPosition:I

.field m_iCurrentState:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

.field private m_iErrorCode:I

.field private m_iErrorCodeExtra:I

.field public m_iNativeMgrID:I

.field private m_iSurfaceTextureID:I

.field private m_iUnityTextureID:I

.field private m_strFileName:Ljava/lang/String;

.field private m_strOBBName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 55
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_objCtrl:Ljava/util/ArrayList;

    const-string v0, "BlueDoveMediaRender"

    .line 91
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 37
    iput-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_UnityActivity:Landroid/app/Activity;

    .line 38
    iput-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    const/4 v1, -0x1

    .line 40
    iput v1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iUnityTextureID:I

    .line 41
    iput v1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iSurfaceTextureID:I

    .line 42
    iput-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_SurfaceTexture:Landroid/graphics/SurfaceTexture;

    .line 43
    iput-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_Surface:Landroid/view/Surface;

    const/4 v0, 0x0

    .line 44
    iput v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentSeekPercent:I

    .line 45
    iput v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentSeekPosition:I

    const/4 v1, 0x1

    .line 50
    iput-boolean v1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_bRockchip:Z

    .line 51
    iput-boolean v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_bSplitOBB:Z

    .line 53
    iput-boolean v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_bUpdate:Z

    .line 94
    sget-object v0, Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;->NOT_READY:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    iput-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentState:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    return-void
.end method

.method public static GetObject(I)Lcom/EasyMovieTexture/EasyMovieTexture;
    .locals 2

    const/4 v0, 0x0

    .line 59
    :goto_0
    sget-object v1, Lcom/EasyMovieTexture/EasyMovieTexture;->m_objCtrl:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 61
    :cond_0
    sget-object v1, Lcom/EasyMovieTexture/EasyMovieTexture;->m_objCtrl:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/EasyMovieTexture/EasyMovieTexture;

    iget v1, v1, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iNativeMgrID:I

    if-ne v1, p0, :cond_1

    .line 63
    sget-object p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_objCtrl:Ljava/util/ArrayList;

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/EasyMovieTexture/EasyMovieTexture;

    return-object p0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method


# virtual methods
.method public Destroy()V
    .locals 5

    .line 98
    iget v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iSurfaceTextureID:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    .line 100
    new-array v2, v0, [I

    .line 101
    iget v3, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iSurfaceTextureID:I

    const/4 v4, 0x0

    aput v3, v2, v4

    .line 102
    invoke-static {v0, v2, v4}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    .line 103
    iput v1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iSurfaceTextureID:I

    .line 106
    :cond_0
    iget v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iNativeMgrID:I

    invoke-virtual {p0, v0}, Lcom/EasyMovieTexture/EasyMovieTexture;->SetManagerID(I)V

    .line 107
    invoke-virtual {p0}, Lcom/EasyMovieTexture/EasyMovieTexture;->QuitApplication()V

    .line 109
    sget-object v0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_objCtrl:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public GetCurrentSeekPercent()I
    .locals 1

    .line 456
    iget v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentSeekPercent:I

    return v0
.end method

.method public GetDuration()I
    .locals 1

    .line 583
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 585
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, -0x1

    return v0
.end method

.method public GetError()I
    .locals 1

    .line 648
    iget v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iErrorCode:I

    return v0
.end method

.method public GetErrorExtra()I
    .locals 1

    .line 653
    iget v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iErrorCodeExtra:I

    return v0
.end method

.method public native GetManagerID()I
.end method

.method public GetSeekPosition()I
    .locals 2

    .line 435
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1

    .line 437
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentState:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    sget-object v1, Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;->READY:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentState:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    sget-object v1, Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;->PLAYING:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentState:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    sget-object v1, Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;->PAUSED:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    if-ne v0, v1, :cond_1

    .line 440
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    iput v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentSeekPosition:I
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 446
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception v0

    .line 443
    invoke-virtual {v0}, Ljava/lang/SecurityException;->printStackTrace()V

    .line 451
    :cond_1
    :goto_0
    iget v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentSeekPosition:I

    return v0
.end method

.method public GetStatus()I
    .locals 1

    .line 629
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentState:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    invoke-virtual {v0}, Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;->GetValue()I

    move-result v0

    return v0
.end method

.method public GetVideoHeight()I
    .locals 1

    .line 541
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 543
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public GetVideoWidth()I
    .locals 1

    .line 531
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 533
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public native InitApplication()I
.end method

.method public native InitExtTexture()I
.end method

.method public InitJniManager()V
    .locals 1

    .line 620
    iget v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iNativeMgrID:I

    invoke-virtual {p0, v0}, Lcom/EasyMovieTexture/EasyMovieTexture;->SetManagerID(I)V

    .line 621
    invoke-virtual {p0}, Lcom/EasyMovieTexture/EasyMovieTexture;->InitApplication()I

    return-void
.end method

.method public native InitNDK(Ljava/lang/Object;)I
.end method

.method public InitNative(Lcom/EasyMovieTexture/EasyMovieTexture;)I
    .locals 0

    .line 596
    invoke-virtual {p0, p1}, Lcom/EasyMovieTexture/EasyMovieTexture;->InitNDK(Ljava/lang/Object;)I

    move-result p1

    iput p1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iNativeMgrID:I

    .line 597
    sget-object p1, Lcom/EasyMovieTexture/EasyMovieTexture;->m_objCtrl:Ljava/util/ArrayList;

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 599
    iget p1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iNativeMgrID:I

    return p1
.end method

.method public IsUpdateFrame()Z
    .locals 1

    .line 551
    iget-boolean v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_bUpdate:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public Load()Z
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/SecurityException;,
            Ljava/lang/IllegalStateException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 182
    invoke-virtual {p0}, Lcom/EasyMovieTexture/EasyMovieTexture;->UnLoad()V

    .line 185
    sget-object v0, Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;->NOT_READY:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    iput-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentState:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    .line 188
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    .line 189
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    const/4 v0, 0x0

    .line 192
    iput-boolean v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_bUpdate:Z

    .line 194
    iget-object v2, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_strFileName:Ljava/lang/String;

    const-string v3, "file://"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    .line 196
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_strFileName:Ljava/lang/String;

    const-string v2, "file://"

    const-string v4, ""

    invoke-virtual {v1, v2, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 198
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 200
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 201
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Ljava/io/FileInputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;)V

    .line 202
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    goto/16 :goto_1

    .line 207
    :cond_0
    iget-object v2, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_strFileName:Ljava/lang/String;

    const-string v4, "://"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 210
    :try_start_0
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    const-string v4, "rtsp_transport"

    const-string v5, "tcp"

    .line 211
    invoke-interface {v2, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "max_analyze_duration"

    const-string v5, "500"

    .line 212
    invoke-interface {v2, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 214
    iget-object v4, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_strFileName:Ljava/lang/String;

    const-string v5, "@"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 216
    iget-object v4, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_strFileName:Ljava/lang/String;

    const-string v5, "://"

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    .line 218
    iget-object v5, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_strFileName:Ljava/lang/String;

    add-int/2addr v4, v1

    invoke-virtual {v5, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    const-string v5, ":"

    .line 220
    invoke-virtual {v1, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    .line 221
    invoke-virtual {v1, v0, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    add-int/2addr v5, v3

    .line 223
    invoke-virtual {v1, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    const-string v5, "@"

    .line 224
    invoke-virtual {v1, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    .line 225
    invoke-virtual {v1, v0, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    add-int/2addr v5, v3

    .line 227
    invoke-virtual {v1, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    const-string v5, "SERVER_KEY_TO_PARSE_USER_NAME"

    .line 231
    invoke-interface {v2, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v5, "SERVER_KEY_TO_PARSE_PASSWORD"

    .line 232
    invoke-interface {v2, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v5, "Unity"

    .line 234
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v8, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, " "

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 237
    iget-object v5, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    iget-object v6, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_UnityActivity:Landroid/app/Activity;

    new-instance v7, Ljava/lang/StringBuilder;

    iget-object v8, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_strFileName:Ljava/lang/String;

    invoke-virtual {v8, v0, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v7, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v5, v6, v1, v2}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;Ljava/util/Map;)V

    goto/16 :goto_1

    .line 241
    :cond_1
    iget-object v1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    iget-object v4, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_UnityActivity:Landroid/app/Activity;

    iget-object v5, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_strFileName:Ljava/lang/String;

    invoke-static {v5}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    invoke-virtual {v1, v4, v5, v2}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;Ljava/util/Map;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_1

    :catch_0
    move-exception v1

    const-string v2, "Unity"

    .line 251
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Error m_MediaPlayer.setDataSource() : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_strFileName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 252
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .line 254
    sget-object v1, Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;->ERROR:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    iput-object v1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentState:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    return v0

    .line 262
    :cond_2
    iget-boolean v1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_bSplitOBB:Z

    if-eqz v1, :cond_4

    .line 268
    :try_start_1
    new-instance v1, Lcom/android/vending/expansion/zipfile/ZipResourceFile;

    iget-object v2, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_strOBBName:Ljava/lang/String;

    invoke-direct {v1, v2}, Lcom/android/vending/expansion/zipfile/ZipResourceFile;-><init>(Ljava/lang/String;)V

    const-string v2, "unity"

    .line 270
    new-instance v4, Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_strOBBName:Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_strFileName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "assets/"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_strFileName:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/vending/expansion/zipfile/ZipResourceFile;->getAssetFileDescriptor(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v2

    .line 273
    invoke-virtual {v1}, Lcom/android/vending/expansion/zipfile/ZipResourceFile;->getAllEntries()[Lcom/android/vending/expansion/zipfile/ZipResourceFile$ZipEntryRO;

    move-result-object v1

    const/4 v4, 0x0

    .line 275
    :goto_0
    array-length v5, v1

    if-lt v4, v5, :cond_3

    const-string v1, "unity"

    .line 280
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 281
    iget-object v5, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v2}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v6

    invoke-virtual {v2}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v7

    invoke-virtual {v2}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v9

    invoke-virtual/range {v5 .. v10}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;JJ)V

    goto :goto_1

    :cond_3
    const-string v5, "unity"

    .line 277
    aget-object v6, v1, v4

    iget-object v6, v6, Lcom/android/vending/expansion/zipfile/ZipResourceFile$ZipEntryRO;->mFileName:Ljava/lang/String;

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :catch_1
    move-exception v1

    .line 285
    sget-object v2, Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;->ERROR:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    iput-object v2, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentState:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    .line 286
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    return v0

    .line 294
    :cond_4
    :try_start_2
    iget-object v1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_UnityActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    iget-object v2, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_strFileName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v1

    .line 295
    iget-object v4, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v5

    invoke-virtual {v1}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v6

    invoke-virtual {v1}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v8

    invoke-virtual/range {v4 .. v9}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;JJ)V

    .line 296
    invoke-virtual {v1}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    .line 310
    :cond_5
    :goto_1
    iget v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iSurfaceTextureID:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_6

    .line 312
    invoke-virtual {p0}, Lcom/EasyMovieTexture/EasyMovieTexture;->InitExtTexture()I

    move-result v0

    iput v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iSurfaceTextureID:I

    .line 316
    :cond_6
    new-instance v0, Landroid/graphics/SurfaceTexture;

    iget v1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iSurfaceTextureID:I

    invoke-direct {v0, v1}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_SurfaceTexture:Landroid/graphics/SurfaceTexture;

    .line 317
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_SurfaceTexture:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0, p0}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V

    .line 318
    new-instance v0, Landroid/view/Surface;

    iget-object v1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_SurfaceTexture:Landroid/graphics/SurfaceTexture;

    invoke-direct {v0, v1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_Surface:Landroid/view/Surface;

    .line 320
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    iget-object v1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_Surface:Landroid/view/Surface;

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V

    .line 321
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p0}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 322
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p0}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 323
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p0}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 326
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepareAsync()V

    return v3

    :catch_2
    move-exception v1

    const-string v2, "Unity"

    .line 299
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Error m_MediaPlayer.setDataSource() : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_strFileName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 300
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .line 301
    sget-object v1, Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;->ERROR:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    iput-object v1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentState:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    return v0
.end method

.method public NDK_SetFileName(Ljava/lang/String;)V
    .locals 0

    .line 614
    iput-object p1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_strFileName:Ljava/lang/String;

    return-void
.end method

.method public Pause()V
    .locals 2

    .line 519
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 521
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentState:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    sget-object v1, Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;->PLAYING:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    if-ne v0, v1, :cond_0

    .line 523
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    .line 524
    sget-object v0, Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;->PAUSED:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    iput-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentState:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    :cond_0
    return-void
.end method

.method public Play(I)V
    .locals 1

    .line 462
    iget-object p1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_1

    .line 464
    iget-object p1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentState:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    sget-object v0, Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;->READY:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    if-eq p1, v0, :cond_0

    iget-object p1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentState:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    sget-object v0, Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;->PAUSED:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    if-eq p1, v0, :cond_0

    iget-object p1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentState:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    sget-object v0, Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;->END:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    if-ne p1, v0, :cond_1

    .line 468
    :cond_0
    iget-object p1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    .line 470
    sget-object p1, Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;->PLAYING:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    iput-object p1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentState:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    :cond_1
    return-void
.end method

.method public native QuitApplication()V
.end method

.method public RePlay()V
    .locals 2

    .line 506
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 508
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentState:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    sget-object v1, Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;->PAUSED:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    if-ne v0, v1, :cond_0

    .line 510
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 511
    sget-object v0, Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;->PLAYING:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    iput-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentState:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    :cond_0
    return-void
.end method

.method public native RenderScene([FII)V
.end method

.method public Reset()V
    .locals 2

    .line 478
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 480
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentState:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    sget-object v1, Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;->PLAYING:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    if-ne v0, v1, :cond_0

    .line 482
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    .line 487
    :cond_0
    sget-object v0, Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;->NOT_READY:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    iput-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentState:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    return-void
.end method

.method public native SetAssetManager(Landroid/content/res/AssetManager;)V
.end method

.method public SetLooping(Z)V
    .locals 1

    .line 406
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 407
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->setLooping(Z)V

    :cond_0
    return-void
.end method

.method public native SetManagerID(I)V
.end method

.method public SetNotReady()V
    .locals 1

    .line 634
    sget-object v0, Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;->NOT_READY:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    iput-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentState:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    return-void
.end method

.method public SetRockchip(Z)V
    .locals 0

    .line 400
    iput-boolean p1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_bRockchip:Z

    return-void
.end method

.method public SetSeekPosition(I)V
    .locals 2

    .line 424
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1

    .line 426
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentState:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    sget-object v1, Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;->READY:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentState:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    sget-object v1, Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;->PLAYING:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentState:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    sget-object v1, Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;->PAUSED:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    if-ne v0, v1, :cond_1

    .line 428
    :cond_0
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->seekTo(I)V

    :cond_1
    return-void
.end method

.method public SetSpeed(F)V
    .locals 2
    .annotation build Landroid/annotation/TargetApi;
        value = 0x17
    .end annotation

    .line 347
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    iget-object v1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getPlaybackParams()Landroid/media/PlaybackParams;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/media/PlaybackParams;->setSpeed(F)Landroid/media/PlaybackParams;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->setPlaybackParams(Landroid/media/PlaybackParams;)V

    return-void
.end method

.method public SetSplitOBB(ZLjava/lang/String;)V
    .locals 0

    .line 577
    iput-boolean p1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_bSplitOBB:Z

    .line 578
    iput-object p2, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_strOBBName:Ljava/lang/String;

    return-void
.end method

.method public SetUnityActivity(Landroid/app/Activity;)V
    .locals 1

    .line 606
    iget v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iNativeMgrID:I

    invoke-virtual {p0, v0}, Lcom/EasyMovieTexture/EasyMovieTexture;->SetManagerID(I)V

    .line 607
    iput-object p1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_UnityActivity:Landroid/app/Activity;

    .line 608
    iget-object p1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_UnityActivity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/EasyMovieTexture/EasyMovieTexture;->SetAssetManager(Landroid/content/res/AssetManager;)V

    return-void
.end method

.method public SetUnityTexture(I)V
    .locals 0

    .line 564
    iput p1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iUnityTextureID:I

    .line 565
    iget p1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iNativeMgrID:I

    invoke-virtual {p0, p1}, Lcom/EasyMovieTexture/EasyMovieTexture;->SetManagerID(I)V

    .line 566
    iget p1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iUnityTextureID:I

    invoke-virtual {p0, p1}, Lcom/EasyMovieTexture/EasyMovieTexture;->SetUnityTextureID(I)V

    return-void
.end method

.method public native SetUnityTextureID(I)V
.end method

.method public SetUnityTextureID(Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public SetVolume(F)V
    .locals 1

    .line 413
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 415
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p1, p1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    :cond_0
    return-void
.end method

.method public SetWindowSize()V
    .locals 4

    .line 640
    iget v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iNativeMgrID:I

    invoke-virtual {p0, v0}, Lcom/EasyMovieTexture/EasyMovieTexture;->SetManagerID(I)V

    .line 641
    invoke-virtual {p0}, Lcom/EasyMovieTexture/EasyMovieTexture;->GetVideoWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/EasyMovieTexture/EasyMovieTexture;->GetVideoHeight()I

    move-result v1

    iget v2, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iUnityTextureID:I

    iget-boolean v3, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_bRockchip:Z

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/EasyMovieTexture/EasyMovieTexture;->SetWindowSize(IIIZ)V

    return-void
.end method

.method public native SetWindowSize(IIIZ)V
.end method

.method public Stop()V
    .locals 2

    .line 492
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 494
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentState:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    sget-object v1, Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;->PLAYING:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    if-ne v0, v1, :cond_0

    .line 496
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    .line 501
    :cond_0
    sget-object v0, Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;->NOT_READY:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    iput-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentState:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    return-void
.end method

.method public UnLoad()V
    .locals 5

    .line 119
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_3

    .line 121
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentState:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    sget-object v1, Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;->NOT_READY:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    .line 124
    :try_start_0
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    .line 125
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 133
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception v0

    .line 130
    invoke-virtual {v0}, Ljava/lang/SecurityException;->printStackTrace()V

    .line 135
    :goto_0
    iput-object v2, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    goto :goto_2

    .line 141
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_1
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_1

    :catch_2
    move-exception v0

    .line 149
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_1

    :catch_3
    move-exception v0

    .line 146
    invoke-virtual {v0}, Ljava/lang/SecurityException;->printStackTrace()V

    .line 151
    :goto_1
    iput-object v2, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    .line 154
    :goto_2
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_Surface:Landroid/view/Surface;

    if-eqz v0, :cond_1

    .line 156
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_Surface:Landroid/view/Surface;

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 157
    iput-object v2, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_Surface:Landroid/view/Surface;

    .line 160
    :cond_1
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_SurfaceTexture:Landroid/graphics/SurfaceTexture;

    if-eqz v0, :cond_2

    .line 162
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_SurfaceTexture:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->release()V

    .line 163
    iput-object v2, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_SurfaceTexture:Landroid/graphics/SurfaceTexture;

    .line 166
    :cond_2
    iget v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iSurfaceTextureID:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_3

    const/4 v0, 0x1

    .line 168
    new-array v2, v0, [I

    .line 169
    iget v3, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iSurfaceTextureID:I

    const/4 v4, 0x0

    aput v3, v2, v4

    .line 170
    invoke-static {v0, v2, v4}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    .line 171
    iput v1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iSurfaceTextureID:I

    .line 175
    :cond_3
    sget-object v0, Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;->NOT_READY:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    iput-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentState:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    return-void
.end method

.method public UpdateVideoTexture()V
    .locals 6

    .line 354
    iget-boolean v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_bUpdate:Z

    if-nez v0, :cond_0

    return-void

    .line 357
    :cond_0
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_2

    .line 359
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentState:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    sget-object v1, Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;->PLAYING:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentState:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    sget-object v1, Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;->PAUSED:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    if-ne v0, v1, :cond_2

    .line 362
    :cond_1
    iget v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iNativeMgrID:I

    invoke-virtual {p0, v0}, Lcom/EasyMovieTexture/EasyMovieTexture;->SetManagerID(I)V

    const/4 v0, 0x1

    .line 365
    new-array v0, v0, [Z

    const/4 v1, 0x0

    const/16 v2, 0xb71

    .line 366
    invoke-static {v2, v0, v1}, Landroid/opengl/GLES20;->glGetBooleanv(I[ZI)V

    .line 367
    invoke-static {v2}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 368
    iget-object v3, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_SurfaceTexture:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v3}, Landroid/graphics/SurfaceTexture;->updateTexImage()V

    const/16 v3, 0x10

    .line 374
    new-array v3, v3, [F

    .line 377
    iget-object v4, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_SurfaceTexture:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v4, v3}, Landroid/graphics/SurfaceTexture;->getTransformMatrix([F)V

    .line 379
    iget v4, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iSurfaceTextureID:I

    iget v5, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iUnityTextureID:I

    invoke-virtual {p0, v3, v4, v5}, Lcom/EasyMovieTexture/EasyMovieTexture;->RenderScene([FII)V

    .line 382
    aget-boolean v0, v0, v1

    if-eqz v0, :cond_2

    .line 384
    invoke-static {v2}, Landroid/opengl/GLES20;->glEnable(I)V

    :cond_2
    return-void
.end method

.method public onBufferingUpdate(Landroid/media/MediaPlayer;I)V
    .locals 1

    .line 712
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    if-ne p1, v0, :cond_0

    .line 713
    iput p2, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentSeekPercent:I

    :cond_0
    return-void
.end method

.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 1

    .line 701
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    if-ne p1, v0, :cond_0

    .line 702
    sget-object p1, Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;->END:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    iput-object p1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentState:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    :cond_0
    return-void
.end method

.method public onError(Landroid/media/MediaPlayer;II)Z
    .locals 2

    .line 661
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    if-ne p1, v0, :cond_1

    const/4 p1, 0x1

    if-eq p2, p1, :cond_0

    const/16 v0, 0x64

    if-eq p2, v0, :cond_0

    const/16 v0, 0xc8

    if-eq p2, v0, :cond_0

    .line 677
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown error "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 680
    :cond_0
    iput p2, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iErrorCode:I

    .line 681
    iput p3, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iErrorCodeExtra:I

    .line 687
    sget-object p2, Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;->ERROR:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    iput-object p2, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentState:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public declared-synchronized onFrameAvailable(Landroid/graphics/SurfaceTexture;)V
    .locals 0

    monitor-enter p0

    const/4 p1, 0x1

    .line 339
    :try_start_0
    iput-boolean p1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_bUpdate:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 340
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 338
    monitor-exit p0

    throw p1
.end method

.method public onPrepared(Landroid/media/MediaPlayer;)V
    .locals 1

    .line 723
    iget-object v0, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    if-ne p1, v0, :cond_0

    .line 725
    sget-object p1, Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;->READY:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    iput-object p1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentState:Lcom/EasyMovieTexture/EasyMovieTexture$MEDIAPLAYER_STATE;

    .line 727
    iget p1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iNativeMgrID:I

    invoke-virtual {p0, p1}, Lcom/EasyMovieTexture/EasyMovieTexture;->SetManagerID(I)V

    const/4 p1, 0x0

    .line 728
    iput p1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_iCurrentSeekPercent:I

    .line 729
    iget-object p1, p0, Lcom/EasyMovieTexture/EasyMovieTexture;->m_MediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1, p0}, Landroid/media/MediaPlayer;->setOnBufferingUpdateListener(Landroid/media/MediaPlayer$OnBufferingUpdateListener;)V

    :cond_0
    return-void
.end method
