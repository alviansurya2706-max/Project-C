.class Lcom/nexon/durango/stt/MyRecognitionListener$2;
.super Ljava/lang/Object;
.source "MyRecognitionListener.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nexon/durango/stt/MyRecognitionListener;->recoverSpeechRecognizer()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nexon/durango/stt/MyRecognitionListener;


# direct methods
.method constructor <init>(Lcom/nexon/durango/stt/MyRecognitionListener;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/nexon/durango/stt/MyRecognitionListener$2;->this$0:Lcom/nexon/durango/stt/MyRecognitionListener;

    .line 196
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 199
    iget-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener$2;->this$0:Lcom/nexon/durango/stt/MyRecognitionListener;

    sget-object v1, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    invoke-static {v1}, Landroid/speech/SpeechRecognizer;->createSpeechRecognizer(Landroid/content/Context;)Landroid/speech/SpeechRecognizer;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/nexon/durango/stt/MyRecognitionListener;->access$2(Lcom/nexon/durango/stt/MyRecognitionListener;Landroid/speech/SpeechRecognizer;)V

    .line 200
    iget-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener$2;->this$0:Lcom/nexon/durango/stt/MyRecognitionListener;

    invoke-static {v0}, Lcom/nexon/durango/stt/MyRecognitionListener;->access$3(Lcom/nexon/durango/stt/MyRecognitionListener;)Landroid/speech/SpeechRecognizer;

    move-result-object v0

    iget-object v1, p0, Lcom/nexon/durango/stt/MyRecognitionListener$2;->this$0:Lcom/nexon/durango/stt/MyRecognitionListener;

    invoke-virtual {v0, v1}, Landroid/speech/SpeechRecognizer;->setRecognitionListener(Landroid/speech/RecognitionListener;)V

    return-void
.end method
