.class public final synthetic Lcom/example/subha/DhikrActivity$1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/example/subha/DhikrActivity;"
    method = "lambda$showAddDialog$2"
    proto = "(Landroid/widget/EditText;Landroid/widget/Spinner;Landroid/content/DialogInterface;I)V"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/example/subha/DhikrActivity;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:Landroid/widget/Spinner;


# direct methods
.method public synthetic constructor <init>(Lcom/example/subha/DhikrActivity;Landroid/widget/EditText;Landroid/widget/Spinner;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/example/subha/DhikrActivity$1;->f$0:Lcom/example/subha/DhikrActivity;

    iput-object p2, p0, Lcom/example/subha/DhikrActivity$1;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/example/subha/DhikrActivity$1;->f$2:Landroid/widget/Spinner;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/example/subha/DhikrActivity$1;->f$0:Lcom/example/subha/DhikrActivity;

    iget-object v1, p0, Lcom/example/subha/DhikrActivity$1;->f$1:Landroid/widget/EditText;

    iget-object v2, p0, Lcom/example/subha/DhikrActivity$1;->f$2:Landroid/widget/Spinner;

    invoke-virtual {v0, v1, v2, p1, p2}, Lcom/example/subha/DhikrActivity;->lambda$showAddDialog$2$com-example-subha-DhikrActivity(Landroid/widget/EditText;Landroid/widget/Spinner;Landroid/content/DialogInterface;I)V

    return-void
.end method
