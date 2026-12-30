.class final Lcom/onevcat/UniPasteBoard/PasteBoard$2;
.super Ljava/lang/Object;
.source "PasteBoard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/onevcat/UniPasteBoard/PasteBoard;->getClipBoardString()Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$currentActivity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/onevcat/UniPasteBoard/PasteBoard$2;->val$currentActivity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 63
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xb

    if-ge v0, v1, :cond_0

    .line 65
    iget-object v0, p0, Lcom/onevcat/UniPasteBoard/PasteBoard$2;->val$currentActivity:Landroid/app/Activity;

    const-string v1, "clipboard"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/text/ClipboardManager;

    .line 66
    invoke-virtual {v0}, Landroid/text/ClipboardManager;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/onevcat/UniPasteBoard/PasteBoard;->access$002(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    goto :goto_0

    .line 68
    :cond_0
    iget-object v0, p0, Lcom/onevcat/UniPasteBoard/PasteBoard$2;->val$currentActivity:Landroid/app/Activity;

    const-string v1, "clipboard"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 71
    iget-object v1, p0, Lcom/onevcat/UniPasteBoard/PasteBoard$2;->val$currentActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    .line 74
    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 80
    invoke-virtual {v0, v1}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v0

    .line 86
    iget-object v1, p0, Lcom/onevcat/UniPasteBoard/PasteBoard$2;->val$currentActivity:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/onevcat/UniPasteBoard/PasteBoard;->coerceToText(Landroid/content/Context;Landroid/content/ClipData$Item;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 89
    invoke-static {v0}, Lcom/onevcat/UniPasteBoard/PasteBoard;->access$002(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 93
    :cond_1
    :goto_0
    monitor-enter p0

    .line 94
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    .line 95
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
