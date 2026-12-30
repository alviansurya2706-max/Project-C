.class Lcom/nexon/durango/stt/MyRecognitionListener$1;
.super Ljava/lang/Object;
.source "MyRecognitionListener.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nexon/durango/stt/MyRecognitionListener;->resetRecognizer()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nexon/durango/stt/MyRecognitionListener;

.field private final synthetic val$_this:Lcom/nexon/durango/stt/MyRecognitionListener;


# direct methods
.method constructor <init>(Lcom/nexon/durango/stt/MyRecognitionListener;Lcom/nexon/durango/stt/MyRecognitionListener;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/nexon/durango/stt/MyRecognitionListener$1;->this$0:Lcom/nexon/durango/stt/MyRecognitionListener;

    iput-object p2, p0, Lcom/nexon/durango/stt/MyRecognitionListener$1;->val$_this:Lcom/nexon/durango/stt/MyRecognitionListener;

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 113
    iget-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener$1;->val$_this:Lcom/nexon/durango/stt/MyRecognitionListener;

    invoke-static {v0}, Lcom/nexon/durango/stt/MyRecognitionListener;->access$0(Lcom/nexon/durango/stt/MyRecognitionListener;)V

    .line 114
    iget-object v0, p0, Lcom/nexon/durango/stt/MyRecognitionListener$1;->val$_this:Lcom/nexon/durango/stt/MyRecognitionListener;

    invoke-static {v0}, Lcom/nexon/durango/stt/MyRecognitionListener;->access$1(Lcom/nexon/durango/stt/MyRecognitionListener;)V

    return-void
.end method
