.class public final synthetic Lcom/example/subha/SettingsActivity$3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/example/subha/SettingsActivity;"
    method = "lambda$onCreate$3"
    proto = "(Landroid/view/View;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/example/subha/SettingsActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/example/subha/SettingsActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/example/subha/SettingsActivity$3;->f$0:Lcom/example/subha/SettingsActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/example/subha/SettingsActivity$3;->f$0:Lcom/example/subha/SettingsActivity;

    invoke-virtual {v0, p1}, Lcom/example/subha/SettingsActivity;->lambda$onCreate$3$com-example-subha-SettingsActivity(Landroid/view/View;)V

    return-void
.end method
