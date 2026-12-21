.class public Lcom/example/subha/DhikrActivity;
.super Landroid/app/Activity;
.source "DhikrActivity.java"


# instance fields
.field private store:Lcom/example/subha/DhikrStore;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private refreshList()V
    .locals 7

    .line 29
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 30
    iget-object v1, p0, Lcom/example/subha/DhikrActivity;->store:Lcom/example/subha/DhikrStore;

    invoke-virtual {v1}, Lcom/example/subha/DhikrStore;->current()Lcom/example/subha/DhikrStore$Dhikr;

    move-result-object v1

    iget-object v1, v1, Lcom/example/subha/DhikrStore$Dhikr;->id:Ljava/lang/String;

    .line 31
    iget-object v2, p0, Lcom/example/subha/DhikrActivity;->store:Lcom/example/subha/DhikrStore;

    invoke-virtual {v2}, Lcom/example/subha/DhikrStore;->dhikrs()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/example/subha/DhikrStore$Dhikr;

    .line 32
    iget v4, v3, Lcom/example/subha/DhikrStore$Dhikr;->target:I

    if-nez v4, :cond_0

    const v4, 0x7f06002c

    invoke-virtual {p0, v4}, Lcom/example/subha/DhikrActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_0
    iget v4, v3, Lcom/example/subha/DhikrStore$Dhikr;->target:I

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    .line 33
    :goto_1
    iget-object v5, v3, Lcom/example/subha/DhikrStore$Dhikr;->id:Ljava/lang/String;

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const-string v5, "\u2713 "

    goto :goto_2

    :cond_1
    const-string v5, ""

    .line 34
    :goto_2
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v3, v3, Lcom/example/subha/DhikrStore$Dhikr;->text:Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "  ("

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 35
    goto :goto_0

    .line 36
    :cond_2
    const v1, 0x7f030012

    invoke-virtual {p0, v1}, Lcom/example/subha/DhikrActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ListView;

    .line 37
    new-instance v2, Landroid/widget/ArrayAdapter;

    const v3, 0x1090003

    invoke-direct {v2, p0, v3, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 38
    new-instance v0, Lcom/example/subha/DhikrActivity$2;

    invoke-direct {v0, p0}, Lcom/example/subha/DhikrActivity$2;-><init>(Lcom/example/subha/DhikrActivity;)V

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 44
    return-void
.end method

.method private showAddDialog()V
    .locals 8

    .line 47
    invoke-virtual {p0}, Lcom/example/subha/DhikrActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const/4 v1, 0x0

    const v2, 0x7f040004

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 48
    const v1, 0x7f030013

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    .line 49
    const v2, 0x7f030016

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Spinner;

    .line 51
    nop

    .line 52
    const v4, 0x7f06002b

    invoke-virtual {p0, v4}, Lcom/example/subha/DhikrActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 53
    const v5, 0x7f060029

    invoke-virtual {p0, v5}, Lcom/example/subha/DhikrActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 54
    const v6, 0x7f06002a

    invoke-virtual {p0, v6}, Lcom/example/subha/DhikrActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 55
    const v7, 0x7f06002c

    invoke-virtual {p0, v7}, Lcom/example/subha/DhikrActivity;->getString(I)Ljava/lang/String;

    move-result-object v7

    filled-new-array {v4, v5, v6, v7}, [Ljava/lang/String;

    move-result-object v4

    .line 57
    new-instance v5, Landroid/widget/ArrayAdapter;

    const v6, 0x1090009

    invoke-direct {v5, p0, v6, v4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    invoke-virtual {v2, v5}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 59
    new-instance v4, Landroid/app/AlertDialog$Builder;

    invoke-direct {v4, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 60
    const-string v5, "\u0623\u0630\u0643\u0627\u0631 \u062c\u062f\u064a\u062f\u0629"

    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    .line 61
    invoke-virtual {v4, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v4, Lcom/example/subha/DhikrActivity$1;

    invoke-direct {v4, p0, v1, v2}, Lcom/example/subha/DhikrActivity$1;-><init>(Lcom/example/subha/DhikrActivity;Landroid/widget/EditText;Landroid/widget/Spinner;)V

    .line 62
    const/high16 v1, 0x7f060000

    invoke-virtual {v0, v1, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 74
    const v1, 0x7f060005

    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 75
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 76
    return-void
.end method


# virtual methods
.method synthetic lambda$onCreate$0$com-example-subha-DhikrActivity(Landroid/view/View;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Lcom/example/subha/DhikrActivity;->showAddDialog()V

    return-void
.end method

.method synthetic lambda$refreshList$1$com-example-subha-DhikrActivity(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 39
    iget-object p1, p0, Lcom/example/subha/DhikrActivity;->store:Lcom/example/subha/DhikrStore;

    invoke-virtual {p1}, Lcom/example/subha/DhikrStore;->dhikrs()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/example/subha/DhikrStore$Dhikr;

    .line 40
    iget-object p2, p0, Lcom/example/subha/DhikrActivity;->store:Lcom/example/subha/DhikrStore;

    iget-object p3, p1, Lcom/example/subha/DhikrStore$Dhikr;->id:Ljava/lang/String;

    invoke-virtual {p2, p3}, Lcom/example/subha/DhikrStore;->setCurrent(Ljava/lang/String;)V

    .line 41
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u062a\u0645 \u0627\u062e\u062a\u064a\u0627\u0631: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object p1, p1, Lcom/example/subha/DhikrStore$Dhikr;->text:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 42
    invoke-virtual {p0}, Lcom/example/subha/DhikrActivity;->finish()V

    .line 43
    return-void
.end method

.method synthetic lambda$showAddDialog$2$com-example-subha-DhikrActivity(Landroid/widget/EditText;Landroid/widget/Spinner;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 63
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 64
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    const/4 p4, 0x0

    if-eqz p3, :cond_0

    .line 65
    const p1, 0x7f060012

    invoke-static {p0, p1, p4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 66
    return-void

    .line 68
    :cond_0
    invoke-virtual {p2}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    .line 69
    const p3, 0x7f06002c

    invoke-virtual {p0, p3}, Lcom/example/subha/DhikrActivity;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    const/4 p2, 0x0

    goto :goto_0

    :cond_1
    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    .line 70
    :goto_0
    iget-object p3, p0, Lcom/example/subha/DhikrActivity;->store:Lcom/example/subha/DhikrStore;

    invoke-virtual {p3, p1, p2}, Lcom/example/subha/DhikrStore;->addDhikr(Ljava/lang/String;I)V

    .line 71
    const-string p1, "\u062a\u0645\u062a \u0625\u0636\u0627\u0641\u0629 \u0627\u0644\u0630\u0643\u0631"

    invoke-static {p0, p1, p4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 72
    invoke-direct {p0}, Lcom/example/subha/DhikrActivity;->refreshList()V

    .line 73
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 20
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 21
    const/high16 p1, 0x7f040000

    invoke-virtual {p0, p1}, Lcom/example/subha/DhikrActivity;->setContentView(I)V

    .line 22
    new-instance p1, Lcom/example/subha/DhikrStore;

    invoke-direct {p1, p0}, Lcom/example/subha/DhikrStore;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/example/subha/DhikrActivity;->store:Lcom/example/subha/DhikrStore;

    .line 23
    invoke-direct {p0}, Lcom/example/subha/DhikrActivity;->refreshList()V

    .line 25
    const/high16 p1, 0x7f030000

    invoke-virtual {p0, p1}, Lcom/example/subha/DhikrActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/example/subha/DhikrActivity$0;

    invoke-direct {v0, p0}, Lcom/example/subha/DhikrActivity$0;-><init>(Lcom/example/subha/DhikrActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 26
    return-void
.end method
