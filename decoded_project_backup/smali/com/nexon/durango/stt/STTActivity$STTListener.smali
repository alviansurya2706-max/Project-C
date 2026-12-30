.class public interface abstract Lcom/nexon/durango/stt/STTActivity$STTListener;
.super Ljava/lang/Object;
.source "STTActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nexon/durango/stt/STTActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "STTListener"
.end annotation


# virtual methods
.method public abstract _onBeginningOfSpeech()V
.end method

.method public abstract _onBufferReceived([B)V
.end method

.method public abstract _onEndOfSpeech()V
.end method

.method public abstract _onError(I)V
.end method

.method public abstract _onPartialResult(Ljava/lang/String;)V
.end method

.method public abstract _onRmsChanged(F)V
.end method

.method public abstract _onSuccess(Ljava/lang/String;Ljava/lang/String;)V
.end method
