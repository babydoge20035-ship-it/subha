.class public final synthetic Lcom/example/subha/MainActivity$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/example/subha/MainActivity;"
    method = "lambda$showError$9"
    proto = "(Landroid/content/DialogInterface;I)V"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/example/subha/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/example/subha/MainActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/example/subha/MainActivity$0;->f$0:Lcom/example/subha/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/example/subha/MainActivity$0;->f$0:Lcom/example/subha/MainActivity;

    invoke-virtual {v0, p1, p2}, Lcom/example/subha/MainActivity;->lambda$showError$9$com-example-subha-MainActivity(Landroid/content/DialogInterface;I)V

    return-void
.end method
