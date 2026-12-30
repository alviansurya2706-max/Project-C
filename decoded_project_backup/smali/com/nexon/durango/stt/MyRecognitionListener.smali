.class public Lcom/nexon/durango/stt/MyRecognitionListener;
.super Ljava/lang/Object;
.source "MyRecognitionListener.java"

# interfaces
.implements Landroid/speech/RecognitionListener;


# static fields
.field private static final REQUEST_CODE:I = 0x64


# instance fields
.field private _latestPartialResults:Landroid/os/Bundle;

.field private _recognizerIntent:Landroid/content/Intent;

.field private _speechRecognizer:Landroid/speech/SpeechRecognizer;

.field private _sttListener:Lcom/nexon/durango/stt/STTActivity$STTListener;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 23
    iput-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_sttListener:Lcom/nexon/durango/stt/STTActivity$STTListener;

    .line 24
    iput-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_speechRecognizer:Landroid/speech/SpeechRecognizer;

    .line 25
    iput-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_recognizerIntent:Landroid/content/Intent;

    .line 27
    iput-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_latestPartialResults:Landroid/os/Bundle;

    return-void
.end method

.method private DestroySpeech()V
    .locals 1

    .line 325
    iget-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_speechRecognizer:Landroid/speech/SpeechRecognizer;

    if-eqz v0, :cond_0

    .line 326
    iget-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_speechRecognizer:Landroid/speech/SpeechRecognizer;

    invoke-virtual {v0}, Landroid/speech/SpeechRecognizer;->stopListening()V

    .line 327
    iget-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_speechRecognizer:Landroid/speech/SpeechRecognizer;

    invoke-virtual {v0}, Landroid/speech/SpeechRecognizer;->cancel()V

    .line 328
    iget-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_speechRecognizer:Landroid/speech/SpeechRecognizer;

    invoke-virtual {v0}, Landroid/speech/SpeechRecognizer;->destroy()V

    const/4 v0, 0x0

    .line 329
    iput-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_speechRecognizer:Landroid/speech/SpeechRecognizer;

    :cond_0
    return-void
.end method

.method static synthetic access$0(Lcom/nexon/durango/stt/MyRecognitionListener;)V
    .locals 0

    .line 323
    invoke-direct {p0}, Lcom/nexon/durango/stt/MyRecognitionListener;->DestroySpeech()V

    return-void
.end method

.method static synthetic access$1(Lcom/nexon/durango/stt/MyRecognitionListener;)V
    .locals 0

    .line 192
    invoke-direct {p0}, Lcom/nexon/durango/stt/MyRecognitionListener;->recoverSpeechRecognizer()V

    return-void
.end method

.method static synthetic access$2(Lcom/nexon/durango/stt/MyRecognitionListener;Landroid/speech/SpeechRecognizer;)V
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_speechRecognizer:Landroid/speech/SpeechRecognizer;

    return-void
.end method

.method static synthetic access$3(Lcom/nexon/durango/stt/MyRecognitionListener;)Landroid/speech/SpeechRecognizer;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_speechRecognizer:Landroid/speech/SpeechRecognizer;

    return-object p0
.end method

.method static synthetic access$4(Lcom/nexon/durango/stt/MyRecognitionListener;)Landroid/content/Intent;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_recognizerIntent:Landroid/content/Intent;

    return-object p0
.end method

.method private isOfflineMode(I)Z
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x7

    if-ne p1, v1, :cond_2

    .line 121
    iget-object p1, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_latestPartialResults:Landroid/os/Bundle;

    if-eqz p1, :cond_2

    .line 124
    iget-object p1, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_latestPartialResults:Landroid/os/Bundle;

    const-string v1, "results_recognition"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 125
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    return p1

    :cond_1
    :goto_0
    return v0

    :cond_2
    return v0
.end method

.method private post(Ljava/lang/Runnable;)V
    .locals 2

    .line 320
    new-instance v0, Landroid/os/Handler;

    sget-object v1, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private recoverSpeechRecognizer()V
    .locals 3

    .line 194
    iget-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_speechRecognizer:Landroid/speech/SpeechRecognizer;

    if-nez v0, :cond_0

    .line 196
    new-instance v0, Lcom/nexon/durango/stt/MyRecognitionListener$2;

    invoke-direct {v0, p0}, Lcom/nexon/durango/stt/MyRecognitionListener$2;-><init>(Lcom/nexon/durango/stt/MyRecognitionListener;)V

    invoke-direct {p0, v0}, Lcom/nexon/durango/stt/MyRecognitionListener;->post(Ljava/lang/Runnable;)V

    .line 207
    :cond_0
    iget-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_recognizerIntent:Landroid/content/Intent;

    if-nez v0, :cond_1

    .line 209
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.speech.action.RECOGNIZE_SPEECH"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_recognizerIntent:Landroid/content/Intent;

    .line 210
    iget-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_recognizerIntent:Landroid/content/Intent;

    const-string v1, "android.speech.extra.LANGUAGE_PREFERENCE"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 211
    iget-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_recognizerIntent:Landroid/content/Intent;

    const-string v1, "calling_package"

    sget-object v2, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 213
    iget-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_recognizerIntent:Landroid/content/Intent;

    const-string v1, "android.speech.extra.LANGUAGE_MODEL"

    const-string v2, "free_form"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 214
    iget-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_recognizerIntent:Landroid/content/Intent;

    const-string v1, "android.speech.extra.PARTIAL_RESULTS"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    :cond_1
    return-void
.end method

.method private runOnUiThread(Ljava/lang/Runnable;)V
    .locals 1

    .line 287
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public cancelSpeech()V
    .locals 2

    .line 245
    iget-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_speechRecognizer:Landroid/speech/SpeechRecognizer;

    if-nez v0, :cond_0

    return-void

    .line 248
    :cond_0
    :try_start_0
    new-instance v0, Lcom/nexon/durango/stt/MyRecognitionListener$4;

    invoke-direct {v0, p0}, Lcom/nexon/durango/stt/MyRecognitionListener$4;-><init>(Lcom/nexon/durango/stt/MyRecognitionListener;)V

    invoke-direct {p0, v0}, Lcom/nexon/durango/stt/MyRecognitionListener;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 255
    :catch_0
    iget-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_sttListener:Lcom/nexon/durango/stt/STTActivity$STTListener;

    if-eqz v0, :cond_1

    .line 256
    iget-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_sttListener:Lcom/nexon/durango/stt/STTActivity$STTListener;

    const/4 v1, -0x1

    invoke-interface {v0, v1}, Lcom/nexon/durango/stt/STTActivity$STTListener;->_onError(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    const/16 v0, 0x64

    if-ne p1, v0, :cond_0

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    if-eqz p3, :cond_0

    const-string p1, "android.speech.extra.RESULTS"

    .line 348
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    const-string p2, "android.speech.extra.CONFIDENCE_SCORES"

    .line 350
    invoke-virtual {p3, p2}, Landroid/content/Intent;->getFloatArrayExtra(Ljava/lang/String;)[F

    move-result-object p2

    const/4 p3, 0x0

    .line 352
    aget p2, p2, p3

    invoke-static {p2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object p2

    .line 353
    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 355
    iget-object p3, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_sttListener:Lcom/nexon/durango/stt/STTActivity$STTListener;

    if-eqz p3, :cond_0

    .line 357
    iget-object p3, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_sttListener:Lcom/nexon/durango/stt/STTActivity$STTListener;

    invoke-interface {p3, p1, p2}, Lcom/nexon/durango/stt/STTActivity$STTListener;->_onSuccess(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onBeginningOfSpeech()V
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_sttListener:Lcom/nexon/durango/stt/STTActivity$STTListener;

    if-eqz v0, :cond_0

    .line 35
    iget-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_sttListener:Lcom/nexon/durango/stt/STTActivity$STTListener;

    invoke-interface {v0}, Lcom/nexon/durango/stt/STTActivity$STTListener;->_onBeginningOfSpeech()V

    :cond_0
    return-void
.end method

.method public onBufferReceived([B)V
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_sttListener:Lcom/nexon/durango/stt/STTActivity$STTListener;

    if-eqz v0, :cond_0

    .line 44
    iget-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_sttListener:Lcom/nexon/durango/stt/STTActivity$STTListener;

    invoke-interface {v0, p1}, Lcom/nexon/durango/stt/STTActivity$STTListener;->_onBufferReceived([B)V

    :cond_0
    return-void
.end method

.method public onDestroy()V
    .locals 0

    .line 340
    invoke-direct {p0}, Lcom/nexon/durango/stt/MyRecognitionListener;->DestroySpeech()V

    return-void
.end method

.method public onEndOfSpeech()V
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_sttListener:Lcom/nexon/durango/stt/STTActivity$STTListener;

    if-eqz v0, :cond_0

    .line 53
    iget-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_sttListener:Lcom/nexon/durango/stt/STTActivity$STTListener;

    invoke-interface {v0}, Lcom/nexon/durango/stt/STTActivity$STTListener;->_onEndOfSpeech()V

    :cond_0
    return-void
.end method

.method public onError(I)V
    .locals 4

    packed-switch p1, :pswitch_data_0

    const/4 v0, 0x0

    goto :goto_0

    :pswitch_0
    const-string v0, "Insufficient permissions"

    goto :goto_0

    :pswitch_1
    const-string v0, "RecognitionService busy."

    goto :goto_0

    :pswitch_2
    const-string v0, "No recognition result matched."

    goto :goto_0

    :pswitch_3
    const-string v0, "No speech input"

    goto :goto_0

    :pswitch_4
    const-string v0, "Other client side errors."

    goto :goto_0

    :pswitch_5
    const-string v0, "Server sends error status."

    goto :goto_0

    :pswitch_6
    const-string v0, "Audio recording error."

    goto :goto_0

    :pswitch_7
    const-string v0, "Other network related errors."

    goto :goto_0

    :pswitch_8
    const-string v0, "Network operation timed out."

    :goto_0
    const-string v1, "STT"

    .line 90
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onError "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    iget-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_sttListener:Lcom/nexon/durango/stt/STTActivity$STTListener;

    if-eqz v0, :cond_0

    .line 103
    iget-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_sttListener:Lcom/nexon/durango/stt/STTActivity$STTListener;

    invoke-interface {v0, p1}, Lcom/nexon/durango/stt/STTActivity$STTListener;->_onError(I)V

    :cond_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onEvent(ILandroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onPartialResults(Landroid/os/Bundle;)V
    .locals 3

    .line 145
    iput-object p1, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_latestPartialResults:Landroid/os/Bundle;

    const-string v0, "results_recognition"

    .line 148
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    const/4 v0, 0x0

    .line 150
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 151
    iget-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_sttListener:Lcom/nexon/durango/stt/STTActivity$STTListener;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 153
    iget-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_sttListener:Lcom/nexon/durango/stt/STTActivity$STTListener;

    invoke-interface {v0, p1}, Lcom/nexon/durango/stt/STTActivity$STTListener;->_onPartialResult(Ljava/lang/String;)V

    :cond_0
    const-string v0, "STT"

    .line 155
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onPartialResults: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onPause()V
    .locals 0

    .line 335
    invoke-direct {p0}, Lcom/nexon/durango/stt/MyRecognitionListener;->DestroySpeech()V

    return-void
.end method

.method public onReadyForSpeech(Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onResults(Landroid/os/Bundle;)V
    .locals 3

    const-string v0, "results_recognition"

    .line 166
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    const/4 v1, 0x0

    .line 167
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v2, "confidence_scores"

    .line 168
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getFloatArray(Ljava/lang/String;)[F

    move-result-object p1

    const-string v2, "0"

    if-eqz p1, :cond_0

    .line 173
    aget p1, p1, v1

    invoke-static {p1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v2

    .line 176
    :cond_0
    iget-object p1, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_sttListener:Lcom/nexon/durango/stt/STTActivity$STTListener;

    if-eqz p1, :cond_1

    .line 178
    iget-object p1, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_sttListener:Lcom/nexon/durango/stt/STTActivity$STTListener;

    invoke-interface {p1, v0, v2}, Lcom/nexon/durango/stt/STTActivity$STTListener;->_onSuccess(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public onResume()V
    .locals 0

    .line 365
    invoke-direct {p0}, Lcom/nexon/durango/stt/MyRecognitionListener;->recoverSpeechRecognizer()V

    return-void
.end method

.method public onRmsChanged(F)V
    .locals 1

    .line 184
    iget-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_sttListener:Lcom/nexon/durango/stt/STTActivity$STTListener;

    if-eqz v0, :cond_0

    .line 186
    iget-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_sttListener:Lcom/nexon/durango/stt/STTActivity$STTListener;

    invoke-interface {v0, p1}, Lcom/nexon/durango/stt/STTActivity$STTListener;->_onRmsChanged(F)V

    :cond_0
    return-void
.end method

.method public resetRecognizer()V
    .locals 1

    .line 110
    new-instance v0, Lcom/nexon/durango/stt/MyRecognitionListener$1;

    invoke-direct {v0, p0, p0}, Lcom/nexon/durango/stt/MyRecognitionListener$1;-><init>(Lcom/nexon/durango/stt/MyRecognitionListener;Lcom/nexon/durango/stt/MyRecognitionListener;)V

    invoke-direct {p0, v0}, Lcom/nexon/durango/stt/MyRecognitionListener;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public startSpeech(Lcom/nexon/durango/stt/STTActivity$STTListener;)V
    .locals 1

    .line 262
    iget-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_speechRecognizer:Landroid/speech/SpeechRecognizer;

    if-nez v0, :cond_0

    return-void

    .line 264
    :cond_0
    iput-object p1, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_sttListener:Lcom/nexon/durango/stt/STTActivity$STTListener;

    const/4 p1, 0x0

    .line 265
    iput-object p1, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_latestPartialResults:Landroid/os/Bundle;

    .line 268
    :try_start_0
    new-instance p1, Lcom/nexon/durango/stt/MyRecognitionListener$5;

    invoke-direct {p1, p0}, Lcom/nexon/durango/stt/MyRecognitionListener$5;-><init>(Lcom/nexon/durango/stt/MyRecognitionListener;)V

    invoke-direct {p0, p1}, Lcom/nexon/durango/stt/MyRecognitionListener;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 275
    :catch_0
    iget-object p1, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_sttListener:Lcom/nexon/durango/stt/STTActivity$STTListener;

    if-eqz p1, :cond_1

    .line 277
    iget-object p1, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_sttListener:Lcom/nexon/durango/stt/STTActivity$STTListener;

    const/4 v0, -0x1

    invoke-interface {p1, v0}, Lcom/nexon/durango/stt/STTActivity$STTListener;->_onError(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public startSpeechPopup(Lcom/nexon/durango/stt/STTActivity$STTListener;)V
    .locals 1

    .line 291
    iget-object p1, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_speechRecognizer:Landroid/speech/SpeechRecognizer;

    if-nez p1, :cond_0

    return-void

    .line 293
    :cond_0
    iget-object p1, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_sttListener:Lcom/nexon/durango/stt/STTActivity$STTListener;

    if-eqz p1, :cond_1

    .line 295
    iget-object p1, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_sttListener:Lcom/nexon/durango/stt/STTActivity$STTListener;

    const/4 v0, -0x1

    invoke-interface {p1, v0}, Lcom/nexon/durango/stt/STTActivity$STTListener;->_onError(I)V

    :cond_1
    return-void
.end method

.method public stopSpeech()V
    .locals 2

    .line 228
    iget-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_speechRecognizer:Landroid/speech/SpeechRecognizer;

    if-nez v0, :cond_0

    return-void

    .line 231
    :cond_0
    :try_start_0
    new-instance v0, Lcom/nexon/durango/stt/MyRecognitionListener$3;

    invoke-direct {v0, p0}, Lcom/nexon/durango/stt/MyRecognitionListener$3;-><init>(Lcom/nexon/durango/stt/MyRecognitionListener;)V

    invoke-direct {p0, v0}, Lcom/nexon/durango/stt/MyRecognitionListener;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 238
    :catch_0
    iget-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_sttListener:Lcom/nexon/durango/stt/STTActivity$STTListener;

    if-eqz v0, :cond_1

    .line 239
    iget-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener;->_sttListener:Lcom/nexon/durango/stt/STTActivity$STTListener;

    const/4 v1, -0x1

    invoke-interface {v0, v1}, Lcom/nexon/durango/stt/STTActivity$STTListener;->_onError(I)V

    :cond_1
    :goto_0
    return-void
.end method
