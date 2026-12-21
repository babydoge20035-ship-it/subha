.class public Lcom/example/subha/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# instance fields
.field private btnHaptics:Landroid/widget/Button;

.field private btnSound:Landroid/widget/Button;

.field private prefs:Landroid/content/SharedPreferences;

.field private ring:Lcom/example/subha/ProgressRingView;

.field private root:Landroid/view/View;

.field private soundId:I

.field private soundLoaded:Z

.field private soundPool:Landroid/media/SoundPool;

.field private store:Lcom/example/subha/DhikrStore;

.field private textCount:Landroid/widget/TextView;

.field private textDhikr:Landroid/widget/TextView;

.field private textProgress:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$002(Lcom/example/subha/MainActivity;Z)Z
    .locals 0

    .line 15
    iput-boolean p1, p0, Lcom/example/subha/MainActivity;->soundLoaded:Z

    return p1
.end method

.method private getStackTrace(Ljava/lang/Exception;)Ljava/lang/String;
    .locals 6

    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 93
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    invoke-virtual {p1}, Ljava/lang/Exception;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p1

    array-length v1, p1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v4, p1, v3

    .line 95
    const-string v5, "  at "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 97
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private haptic(I)V
    .locals 3

    .line 189
    :try_start_0
    iget-object v0, p0, Lcom/example/subha/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "haptics"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 190
    invoke-virtual {p0}, Lcom/example/subha/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->performHapticFeedback(I)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 193
    :cond_0
    goto :goto_0

    .line 192
    :catch_0
    move-exception p1

    .line 194
    :goto_0
    return-void
.end method

.method private loadSound()V
    .locals 3

    .line 134
    :try_start_0
    new-instance v0, Landroid/media/SoundPool;

    const/4 v1, 0x3

    const/4 v2, 0x1

    invoke-direct {v0, v2, v1, v2}, Landroid/media/SoundPool;-><init>(III)V

    iput-object v0, p0, Lcom/example/subha/MainActivity;->soundPool:Landroid/media/SoundPool;

    .line 135
    iget-object v0, p0, Lcom/example/subha/MainActivity;->soundPool:Landroid/media/SoundPool;

    const/high16 v1, 0x7f050000

    invoke-virtual {v0, p0, v1, v2}, Landroid/media/SoundPool;->load(Landroid/content/Context;II)I

    move-result v0

    iput v0, p0, Lcom/example/subha/MainActivity;->soundId:I

    .line 136
    iget-object v0, p0, Lcom/example/subha/MainActivity;->soundPool:Landroid/media/SoundPool;

    new-instance v1, Lcom/example/subha/MainActivity$1;

    invoke-direct {v1, p0}, Lcom/example/subha/MainActivity$1;-><init>(Lcom/example/subha/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/media/SoundPool;->setOnLoadCompleteListener(Landroid/media/SoundPool$OnLoadCompleteListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 146
    goto :goto_0

    .line 142
    :catch_0
    move-exception v0

    .line 143
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/example/subha/MainActivity;->soundPool:Landroid/media/SoundPool;

    .line 144
    const/4 v0, 0x0

    iput v0, p0, Lcom/example/subha/MainActivity;->soundId:I

    .line 145
    iput-boolean v0, p0, Lcom/example/subha/MainActivity;->soundLoaded:Z

    .line 147
    :goto_0
    return-void
.end method

.method private playTaka()V
    .locals 8

    .line 180
    :try_start_0
    iget-object v0, p0, Lcom/example/subha/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "sound"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/example/subha/MainActivity;->soundLoaded:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/example/subha/MainActivity;->soundId:I

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/example/subha/MainActivity;->soundPool:Landroid/media/SoundPool;

    if-eqz v0, :cond_0

    .line 181
    iget-object v1, p0, Lcom/example/subha/MainActivity;->soundPool:Landroid/media/SoundPool;

    iget v2, p0, Lcom/example/subha/MainActivity;->soundId:I

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x1

    invoke-virtual/range {v1 .. v7}, Landroid/media/SoundPool;->play(IFFIIF)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 184
    :cond_0
    goto :goto_0

    .line 183
    :catch_0
    move-exception v0

    .line 185
    :goto_0
    return-void
.end method

.method private safeIncrement()V
    .locals 1

    .line 102
    :try_start_0
    iget-object v0, p0, Lcom/example/subha/MainActivity;->store:Lcom/example/subha/DhikrStore;

    if-nez v0, :cond_0

    return-void

    .line 103
    :cond_0
    iget-object v0, p0, Lcom/example/subha/MainActivity;->store:Lcom/example/subha/DhikrStore;

    invoke-virtual {v0}, Lcom/example/subha/DhikrStore;->addCount()Z

    move-result v0

    .line 104
    invoke-direct {p0}, Lcom/example/subha/MainActivity;->updateUi()V

    .line 105
    if-eqz v0, :cond_1

    .line 106
    invoke-direct {p0}, Lcom/example/subha/MainActivity;->playTaka()V

    .line 107
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/example/subha/MainActivity;->haptic(I)V

    goto :goto_0

    .line 109
    :cond_1
    invoke-direct {p0}, Lcom/example/subha/MainActivity;->playTaka()V

    .line 110
    const/4 v0, 0x3

    invoke-direct {p0, v0}, Lcom/example/subha/MainActivity;->haptic(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 113
    :goto_0
    goto :goto_1

    .line 112
    :catch_0
    move-exception v0

    .line 114
    :goto_1
    return-void
.end method

.method private safeReset()V
    .locals 3

    .line 118
    :try_start_0
    iget-object v0, p0, Lcom/example/subha/MainActivity;->store:Lcom/example/subha/DhikrStore;

    if-nez v0, :cond_0

    return-void

    .line 119
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 120
    const v1, 0x7f06001e

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 121
    const v1, 0x7f06001d

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/example/subha/MainActivity$2;

    invoke-direct {v1, p0}, Lcom/example/subha/MainActivity$2;-><init>(Lcom/example/subha/MainActivity;)V

    .line 122
    const v2, 0x7f060007

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 126
    const v1, 0x7f060005

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 127
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 129
    goto :goto_0

    .line 128
    :catch_0
    move-exception v0

    .line 130
    :goto_0
    return-void
.end method

.method private showError(Ljava/lang/String;)V
    .locals 2

    .line 198
    :try_start_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u062e\u0637\u0623 \u0641\u064a \u0627\u0644\u062a\u0637\u0628\u064a\u0642"

    .line 199
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 200
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 201
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u0625\u063a\u0644\u0627\u0642"

    new-instance v1, Lcom/example/subha/MainActivity$0;

    invoke-direct {v1, p0}, Lcom/example/subha/MainActivity$0;-><init>(Lcom/example/subha/MainActivity;)V

    .line 202
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 203
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 205
    goto :goto_0

    .line 204
    :catch_0
    move-exception p1

    .line 206
    :goto_0
    return-void
.end method

.method private updateHapticsButton()V
    .locals 3

    .line 159
    :try_start_0
    iget-object v0, p0, Lcom/example/subha/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "haptics"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 160
    iget-object v1, p0, Lcom/example/subha/MainActivity;->btnHaptics:Landroid/widget/Button;

    if-eqz v0, :cond_0

    const v0, 0x7f060011

    goto :goto_0

    :cond_0
    const v0, 0x7f060010

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 162
    goto :goto_1

    .line 161
    :catch_0
    move-exception v0

    .line 163
    :goto_1
    return-void
.end method

.method private updateSoundButton()V
    .locals 3

    .line 151
    :try_start_0
    iget-object v0, p0, Lcom/example/subha/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "sound"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 152
    iget-object v1, p0, Lcom/example/subha/MainActivity;->btnSound:Landroid/widget/Button;

    if-eqz v0, :cond_0

    const v0, 0x7f060024

    goto :goto_0

    :cond_0
    const v0, 0x7f060023

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 154
    goto :goto_1

    .line 153
    :catch_0
    move-exception v0

    .line 155
    :goto_1
    return-void
.end method

.method private updateUi()V
    .locals 4

    .line 167
    :try_start_0
    iget-object v0, p0, Lcom/example/subha/MainActivity;->store:Lcom/example/subha/DhikrStore;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/example/subha/MainActivity;->textDhikr:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/example/subha/MainActivity;->textCount:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/example/subha/MainActivity;->textProgress:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/example/subha/MainActivity;->ring:Lcom/example/subha/ProgressRingView;

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 168
    :cond_0
    iget-object v0, p0, Lcom/example/subha/MainActivity;->store:Lcom/example/subha/DhikrStore;

    invoke-virtual {v0}, Lcom/example/subha/DhikrStore;->current()Lcom/example/subha/DhikrStore$Dhikr;

    move-result-object v0

    .line 169
    iget-object v1, p0, Lcom/example/subha/MainActivity;->textDhikr:Landroid/widget/TextView;

    iget-object v2, v0, Lcom/example/subha/DhikrStore$Dhikr;->text:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 170
    iget-object v1, p0, Lcom/example/subha/MainActivity;->textCount:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/example/subha/MainActivity;->store:Lcom/example/subha/DhikrStore;

    invoke-virtual {v2}, Lcom/example/subha/DhikrStore;->currentCount()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 171
    iget v1, v0, Lcom/example/subha/DhikrStore$Dhikr;->target:I

    if-nez v1, :cond_1

    const v0, 0x7f06002c

    invoke-virtual {p0, v0}, Lcom/example/subha/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    iget v0, v0, Lcom/example/subha/DhikrStore$Dhikr;->target:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 172
    :goto_0
    iget-object v1, p0, Lcom/example/subha/MainActivity;->textProgress:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/example/subha/MainActivity;->store:Lcom/example/subha/DhikrStore;

    invoke-virtual {v3}, Lcom/example/subha/DhikrStore;->currentCount()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " / "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "   |   \u0627\u0644\u062a\u0642\u062f\u0645: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/example/subha/MainActivity;->store:Lcom/example/subha/DhikrStore;

    invoke-virtual {v2}, Lcom/example/subha/DhikrStore;->currentProgress()F

    move-result v2

    const/high16 v3, 0x42c80000    # 100.0f

    mul-float v2, v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "%"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 173
    iget-object v0, p0, Lcom/example/subha/MainActivity;->ring:Lcom/example/subha/ProgressRingView;

    iget-object v1, p0, Lcom/example/subha/MainActivity;->store:Lcom/example/subha/DhikrStore;

    invoke-virtual {v1}, Lcom/example/subha/DhikrStore;->currentProgress()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/example/subha/ProgressRingView;->setProgress(F)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 175
    goto :goto_2

    .line 167
    :cond_2
    :goto_1
    return-void

    .line 174
    :catch_0
    move-exception v0

    .line 176
    :goto_2
    return-void
.end method


# virtual methods
.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    .line 226
    :try_start_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_1

    .line 227
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    .line 228
    const/16 v1, 0x18

    if-eq v0, v1, :cond_0

    const/16 v1, 0x19

    if-ne v0, v1, :cond_1

    .line 229
    :cond_0
    invoke-direct {p0}, Lcom/example/subha/MainActivity;->safeIncrement()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 230
    const/4 p1, 0x1

    return p1

    .line 234
    :cond_1
    goto :goto_0

    .line 233
    :catch_0
    move-exception v0

    .line 235
    :goto_0
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method synthetic lambda$onCreate$0$com-example-subha-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 61
    invoke-direct {p0}, Lcom/example/subha/MainActivity;->safeIncrement()V

    return-void
.end method

.method synthetic lambda$onCreate$1$com-example-subha-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 64
    invoke-direct {p0}, Lcom/example/subha/MainActivity;->safeIncrement()V

    return-void
.end method

.method synthetic lambda$onCreate$2$com-example-subha-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 67
    invoke-direct {p0}, Lcom/example/subha/MainActivity;->safeReset()V

    return-void
.end method

.method synthetic lambda$onCreate$3$com-example-subha-MainActivity(Landroid/view/View;)V
    .locals 1

    .line 69
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/example/subha/DhikrActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/example/subha/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$onCreate$4$com-example-subha-MainActivity(Landroid/view/View;)V
    .locals 1

    .line 71
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/example/subha/StatsActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/example/subha/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$onCreate$5$com-example-subha-MainActivity(Landroid/view/View;)V
    .locals 1

    .line 73
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/example/subha/SettingsActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/example/subha/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$onCreate$6$com-example-subha-MainActivity(Landroid/view/View;)V
    .locals 2

    .line 76
    iget-object p1, p0, Lcom/example/subha/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "sound"

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    .line 77
    xor-int/2addr p1, v1

    iget-object v1, p0, Lcom/example/subha/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 78
    invoke-direct {p0}, Lcom/example/subha/MainActivity;->updateSoundButton()V

    .line 79
    return-void
.end method

.method synthetic lambda$onCreate$7$com-example-subha-MainActivity(Landroid/view/View;)V
    .locals 2

    .line 82
    iget-object p1, p0, Lcom/example/subha/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "haptics"

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    .line 83
    xor-int/2addr p1, v1

    iget-object v1, p0, Lcom/example/subha/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 84
    invoke-direct {p0}, Lcom/example/subha/MainActivity;->updateHapticsButton()V

    .line 85
    return-void
.end method

.method synthetic lambda$safeReset$8$com-example-subha-MainActivity(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 123
    iget-object p1, p0, Lcom/example/subha/MainActivity;->store:Lcom/example/subha/DhikrStore;

    invoke-virtual {p1}, Lcom/example/subha/DhikrStore;->resetCurrent()V

    .line 124
    invoke-direct {p0}, Lcom/example/subha/MainActivity;->updateUi()V

    .line 125
    return-void
.end method

.method synthetic lambda$showError$9$com-example-subha-MainActivity(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 202
    invoke-virtual {p0}, Lcom/example/subha/MainActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 34
    :try_start_0
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 35
    const p1, 0x7f040001

    invoke-virtual {p0, p1}, Lcom/example/subha/MainActivity;->setContentView(I)V

    .line 37
    const-string p1, "subha"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/example/subha/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/example/subha/MainActivity;->prefs:Landroid/content/SharedPreferences;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 39
    :try_start_1
    new-instance p1, Lcom/example/subha/DhikrStore;

    invoke-direct {p1, p0}, Lcom/example/subha/DhikrStore;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/example/subha/MainActivity;->store:Lcom/example/subha/DhikrStore;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 44
    nop

    .line 46
    const p1, 0x7f03001b

    :try_start_2
    invoke-virtual {p0, p1}, Lcom/example/subha/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/example/subha/MainActivity;->textDhikr:Landroid/widget/TextView;

    .line 47
    const p1, 0x7f030018

    invoke-virtual {p0, p1}, Lcom/example/subha/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/example/subha/MainActivity;->textCount:Landroid/widget/TextView;

    .line 48
    const p1, 0x7f03001d

    invoke-virtual {p0, p1}, Lcom/example/subha/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/example/subha/MainActivity;->textProgress:Landroid/widget/TextView;

    .line 49
    const p1, 0x7f030014

    invoke-virtual {p0, p1}, Lcom/example/subha/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/example/subha/ProgressRingView;

    iput-object p1, p0, Lcom/example/subha/MainActivity;->ring:Lcom/example/subha/ProgressRingView;

    .line 50
    const p1, 0x7f030015

    invoke-virtual {p0, p1}, Lcom/example/subha/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/example/subha/MainActivity;->root:Landroid/view/View;

    .line 51
    const p1, 0x7f03000b

    invoke-virtual {p0, p1}, Lcom/example/subha/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/example/subha/MainActivity;->btnSound:Landroid/widget/Button;

    .line 52
    const p1, 0x7f030005

    invoke-virtual {p0, p1}, Lcom/example/subha/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/example/subha/MainActivity;->btnHaptics:Landroid/widget/Button;

    .line 54
    invoke-direct {p0}, Lcom/example/subha/MainActivity;->loadSound()V

    .line 55
    invoke-direct {p0}, Lcom/example/subha/MainActivity;->updateSoundButton()V

    .line 56
    invoke-direct {p0}, Lcom/example/subha/MainActivity;->updateHapticsButton()V

    .line 57
    invoke-direct {p0}, Lcom/example/subha/MainActivity;->updateUi()V

    .line 59
    const p1, 0x7f03000d

    invoke-virtual {p0, p1}, Lcom/example/subha/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 60
    if-eqz p1, :cond_0

    .line 61
    new-instance v0, Lcom/example/subha/MainActivity$3;

    invoke-direct {v0, p0}, Lcom/example/subha/MainActivity$3;-><init>(Lcom/example/subha/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 63
    :cond_0
    iget-object p1, p0, Lcom/example/subha/MainActivity;->root:Landroid/view/View;

    if-eqz p1, :cond_1

    .line 64
    iget-object p1, p0, Lcom/example/subha/MainActivity;->root:Landroid/view/View;

    new-instance v0, Lcom/example/subha/MainActivity$4;

    invoke-direct {v0, p0}, Lcom/example/subha/MainActivity$4;-><init>(Lcom/example/subha/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 67
    :cond_1
    const p1, 0x7f030008

    invoke-virtual {p0, p1}, Lcom/example/subha/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/example/subha/MainActivity$5;

    invoke-direct {v0, p0}, Lcom/example/subha/MainActivity$5;-><init>(Lcom/example/subha/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 68
    const p1, 0x7f030001

    invoke-virtual {p0, p1}, Lcom/example/subha/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/example/subha/MainActivity$6;

    invoke-direct {v0, p0}, Lcom/example/subha/MainActivity$6;-><init>(Lcom/example/subha/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 70
    const p1, 0x7f03000c

    invoke-virtual {p0, p1}, Lcom/example/subha/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/example/subha/MainActivity$7;

    invoke-direct {v0, p0}, Lcom/example/subha/MainActivity$7;-><init>(Lcom/example/subha/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 72
    const p1, 0x7f030009

    invoke-virtual {p0, p1}, Lcom/example/subha/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/example/subha/MainActivity$8;

    invoke-direct {v0, p0}, Lcom/example/subha/MainActivity$8;-><init>(Lcom/example/subha/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 75
    iget-object p1, p0, Lcom/example/subha/MainActivity;->btnSound:Landroid/widget/Button;

    new-instance v0, Lcom/example/subha/MainActivity$9;

    invoke-direct {v0, p0}, Lcom/example/subha/MainActivity$9;-><init>(Lcom/example/subha/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 81
    iget-object p1, p0, Lcom/example/subha/MainActivity;->btnHaptics:Landroid/widget/Button;

    new-instance v0, Lcom/example/subha/MainActivity$10;

    invoke-direct {v0, p0}, Lcom/example/subha/MainActivity$10;-><init>(Lcom/example/subha/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 88
    goto :goto_0

    .line 40
    :catch_0
    move-exception p1

    .line 41
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/example/subha/MainActivity;->store:Lcom/example/subha/DhikrStore;

    .line 42
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u062a\u0639\u0630\u0651\u0631 \u062a\u062d\u0645\u064a\u0644 \u0628\u064a\u0627\u0646\u0627\u062a \u0627\u0644\u062a\u0633\u0628\u064a\u062d:\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0, p1}, Lcom/example/subha/MainActivity;->getStackTrace(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/example/subha/MainActivity;->showError(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 43
    return-void

    .line 86
    :catch_1
    move-exception p1

    .line 87
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u062a\u0639\u0630\u0651\u0631 \u0641\u062a\u062d \u0627\u0644\u062a\u0637\u0628\u064a\u0642:\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0, p1}, Lcom/example/subha/MainActivity;->getStackTrace(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/example/subha/MainActivity;->showError(Ljava/lang/String;)V

    .line 89
    :goto_0
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 240
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 242
    :try_start_0
    iget-object v0, p0, Lcom/example/subha/MainActivity;->soundPool:Landroid/media/SoundPool;

    if-eqz v0, :cond_0

    .line 243
    iget-object v0, p0, Lcom/example/subha/MainActivity;->soundPool:Landroid/media/SoundPool;

    invoke-virtual {v0}, Landroid/media/SoundPool;->release()V

    .line 244
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/example/subha/MainActivity;->soundPool:Landroid/media/SoundPool;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 247
    :cond_0
    goto :goto_0

    .line 246
    :catch_0
    move-exception v0

    .line 248
    :goto_0
    return-void
.end method

.method protected onResume()V
    .locals 3

    .line 210
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 212
    :try_start_0
    invoke-direct {p0}, Lcom/example/subha/MainActivity;->updateUi()V

    .line 213
    iget-object v0, p0, Lcom/example/subha/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "keep_screen"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 214
    const/16 v1, 0x80

    if-eqz v0, :cond_0

    .line 215
    invoke-virtual {p0}, Lcom/example/subha/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    goto :goto_0

    .line 217
    :cond_0
    invoke-virtual {p0}, Lcom/example/subha/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 220
    :goto_0
    goto :goto_1

    .line 219
    :catch_0
    move-exception v0

    .line 221
    :goto_1
    return-void
.end method
