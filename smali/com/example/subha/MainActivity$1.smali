.class Lcom/example/subha/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/media/SoundPool$OnLoadCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/subha/MainActivity;->loadSound()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/example/subha/MainActivity;


# direct methods
.method constructor <init>(Lcom/example/subha/MainActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 136
    iput-object p1, p0, Lcom/example/subha/MainActivity$1;->this$0:Lcom/example/subha/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLoadComplete(Landroid/media/SoundPool;II)V
    .locals 0

    .line 139
    if-nez p3, :cond_0

    iget-object p1, p0, Lcom/example/subha/MainActivity$1;->this$0:Lcom/example/subha/MainActivity;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/example/subha/MainActivity;->access$002(Lcom/example/subha/MainActivity;Z)Z

    .line 140
    :cond_0
    return-void
.end method
