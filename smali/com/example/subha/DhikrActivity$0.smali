.class public final synthetic Lcom/example/subha/DhikrActivity$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/example/subha/DhikrActivity;"
    method = "lambda$onCreate$0"
    proto = "(Landroid/view/View;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/example/subha/DhikrActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/example/subha/DhikrActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/example/subha/DhikrActivity$0;->f$0:Lcom/example/subha/DhikrActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/example/subha/DhikrActivity$0;->f$0:Lcom/example/subha/DhikrActivity;

    invoke-virtual {v0, p1}, Lcom/example/subha/DhikrActivity;->lambda$onCreate$0$com-example-subha-DhikrActivity(Landroid/view/View;)V

    return-void
.end method
