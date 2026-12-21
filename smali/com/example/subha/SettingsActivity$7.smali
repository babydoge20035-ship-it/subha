.class public final synthetic Lcom/example/subha/SettingsActivity$7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/example/subha/SettingsActivity;"
    method = "lambda$editGoal$10"
    proto = "(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/example/subha/SettingsActivity;

.field public final synthetic f$1:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lcom/example/subha/SettingsActivity;Landroid/widget/EditText;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/example/subha/SettingsActivity$7;->f$0:Lcom/example/subha/SettingsActivity;

    iput-object p2, p0, Lcom/example/subha/SettingsActivity$7;->f$1:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/example/subha/SettingsActivity$7;->f$0:Lcom/example/subha/SettingsActivity;

    iget-object v1, p0, Lcom/example/subha/SettingsActivity$7;->f$1:Landroid/widget/EditText;

    invoke-virtual {v0, v1, p1, p2}, Lcom/example/subha/SettingsActivity;->lambda$editGoal$10$com-example-subha-SettingsActivity(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V

    return-void
.end method
