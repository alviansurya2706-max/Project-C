.class Lcom/nexon/durango/stt/MyRecognitionListener$3;
.super Ljava/lang/Object;
.source "MyRecognitionListener.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nexon/durango/stt/MyRecognitionListener;->stopSpeech()V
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
    iput-object p1, p0, Lcom/nexon/durango/stt/MyRecognitionListener$3;->this$0:Lcom/nexon/durango/stt/MyRecognitionListener;

    .line 231
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 234
    iget-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener$3;->this$0:Lcom/nexon/durango/stt/MyRecognitionListener;

    invoke-static {v0}, Lcom/nexon/durango/stt/MyRecognitionListener;->access$3(Lcom/nexon/durango/stt/MyRecognitionListener;)Landroid/speech/SpeechRecognizer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/speech/SpeechRecognizer;->stopListening()V

    return-void
.end method
