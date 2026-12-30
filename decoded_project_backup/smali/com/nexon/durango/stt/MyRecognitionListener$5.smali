.class Lcom/nexon/durango/stt/MyRecognitionListener$5;
.super Ljava/lang/Object;
.source "MyRecognitionListener.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nexon/durango/stt/MyRecognitionListener;->startSpeech(Lcom/nexon/durango/stt/STTActivity$STTListener;)V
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
    iput-object p1, p0, Lcom/nexon/durango/stt/MyRecognitionListener$5;->this$0:Lcom/nexon/durango/stt/MyRecognitionListener;

    .line 268
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 271
    iget-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener$5;->this$0:Lcom/nexon/durango/stt/MyRecognitionListener;

    invoke-static {v0}, Lcom/nexon/durango/stt/MyRecognitionListener;->access$3(Lcom/nexon/durango/stt/MyRecognitionListener;)Landroid/speech/SpeechRecognizer;

    move-result-object v0

    iget-object v1, p0, Lcom/nexon/durango/stt/MyRecognitionListener$5;->this$0:Lcom/nexon/durango/stt/MyRecognitionListener;

    invoke-static {v1}, Lcom/nexon/durango/stt/MyRecognitionListener;->access$4(Lcom/nexon/durango/stt/MyRecognitionListener;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/speech/SpeechRecognizer;->startListening(Landroid/content/Intent;)V

    return-void
.end method
