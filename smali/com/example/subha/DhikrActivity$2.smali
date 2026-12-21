.class public final synthetic Lcom/example/subha/DhikrActivity$2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/example/subha/DhikrActivity;"
    method = "lambda$refreshList$1"
    proto = "(Landroid/widget/AdapterView;Landroid/view/View;IJ)V"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/example/subha/DhikrActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/example/subha/DhikrActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/example/subha/DhikrActivity$2;->f$0:Lcom/example/subha/DhikrActivity;

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/example/subha/DhikrActivity$2;->f$0:Lcom/example/subha/DhikrActivity;

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/example/subha/DhikrActivity;->lambda$refreshList$1$com-example-subha-DhikrActivity(Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method
