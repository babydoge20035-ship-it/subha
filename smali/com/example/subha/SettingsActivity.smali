.class public Lcom/example/subha/SettingsActivity;
.super Landroid/app/Activity;
.source "SettingsActivity.java"


# static fields
.field private static final PREFS:Ljava/lang/String; = "subha"


# instance fields
.field private prefs:Landroid/content/SharedPreferences;

.field private store:Lcom/example/subha/DhikrStore;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private chooseDarkMode()V
    .locals 6

    .line 86
    const-string v0, "light"

    const-string v1, "night"

    const-string v2, "auto"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 87
    const v1, 0x7f060004

    invoke-virtual {p0, v1}, Lcom/example/subha/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v3, 0x7f060014

    invoke-virtual {p0, v3}, Lcom/example/subha/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const v4, 0x7f060015

    invoke-virtual {p0, v4}, Lcom/example/subha/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v1, v3, v4}, [Ljava/lang/String;

    move-result-object v1

    .line 88
    iget-object v3, p0, Lcom/example/subha/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "dark_mode"

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 89
    nop

    .line 90
    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    const/4 v5, 0x3

    if-ge v3, v5, :cond_1

    .line 91
    aget-object v5, v0, v3

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    move v4, v3

    .line 90
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 93
    :cond_1
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 94
    const v3, 0x7f06000a

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lcom/example/subha/SettingsActivity$8;

    invoke-direct {v3, p0, v0}, Lcom/example/subha/SettingsActivity$8;-><init>(Lcom/example/subha/SettingsActivity;[Ljava/lang/String;)V

    .line 95
    invoke-virtual {v2, v1, v4, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 99
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 100
    return-void
.end method

.method private chooseReminder()V
    .locals 10

    .line 103
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    .line 104
    iget-object v0, p0, Lcom/example/subha/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "reminder_hour"

    const/4 v2, -0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 105
    iget-object v1, p0, Lcom/example/subha/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "reminder_minute"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 106
    if-gez v0, :cond_0

    const/16 v0, 0x8

    const/16 v7, 0x8

    const/4 v8, 0x0

    goto :goto_0

    :cond_0
    move v7, v0

    move v8, v1

    .line 107
    :goto_0
    new-instance v4, Landroid/app/TimePickerDialog;

    new-instance v6, Lcom/example/subha/SettingsActivity$9;

    invoke-direct {v6, p0}, Lcom/example/subha/SettingsActivity$9;-><init>(Lcom/example/subha/SettingsActivity;)V

    const/4 v9, 0x1

    move-object v5, p0

    invoke-direct/range {v4 .. v9}, Landroid/app/TimePickerDialog;-><init>(Landroid/content/Context;Landroid/app/TimePickerDialog$OnTimeSetListener;IIZ)V

    .line 117
    invoke-virtual {v4}, Landroid/app/TimePickerDialog;->show()V

    .line 118
    return-void
.end method

.method private chooseTheme()V
    .locals 6

    .line 69
    const-string v0, "navy"

    const-string v1, "beige"

    const-string v2, "emerald"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 70
    const-string v1, "\u0627\u0644\u0623\u0632\u0631\u0642 \u0627\u0644\u0644\u064a\u0644\u064a"

    const-string v3, "\u0627\u0644\u0628\u064a\u062c \u0627\u0644\u062f\u0627\u0641\u0626"

    const-string v4, "\u0627\u0644\u0623\u062e\u0636\u0631 \u0627\u0644\u0632\u0645\u0631\u062f\u064a"

    filled-new-array {v4, v1, v3}, [Ljava/lang/String;

    move-result-object v1

    .line 71
    iget-object v3, p0, Lcom/example/subha/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "theme"

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 72
    nop

    .line 73
    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    const/4 v5, 0x3

    if-ge v3, v5, :cond_1

    .line 74
    aget-object v5, v0, v3

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    move v4, v3

    .line 73
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 76
    :cond_1
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 77
    const v3, 0x7f06002d

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lcom/example/subha/SettingsActivity$10;

    invoke-direct {v3, p0, v0}, Lcom/example/subha/SettingsActivity$10;-><init>(Lcom/example/subha/SettingsActivity;[Ljava/lang/String;)V

    .line 78
    invoke-virtual {v2, v1, v4, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 82
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 83
    return-void
.end method

.method private editGoal()V
    .locals 4

    .line 121
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 122
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 123
    invoke-virtual {p0}, Lcom/example/subha/SettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41c00000    # 24.0f

    mul-float v1, v1, v2

    float-to-int v1, v1

    .line 124
    div-int/lit8 v2, v1, 0x2

    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 126
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 127
    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setInputType(I)V

    .line 128
    iget-object v2, p0, Lcom/example/subha/SettingsActivity;->store:Lcom/example/subha/DhikrStore;

    invoke-virtual {v2}, Lcom/example/subha/DhikrStore;->dailyGoal()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 129
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 131
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 132
    const v3, 0x7f06000d

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 133
    invoke-virtual {v2, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lcom/example/subha/SettingsActivity$7;

    invoke-direct {v2, p0, v1}, Lcom/example/subha/SettingsActivity$7;-><init>(Lcom/example/subha/SettingsActivity;Landroid/widget/EditText;)V

    .line 134
    const v1, 0x7f060007

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 143
    const v1, 0x7f060005

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 144
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 145
    return-void
.end method

.method private updateLabels()V
    .locals 9

    .line 148
    iget-object v0, p0, Lcom/example/subha/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "theme"

    const-string v2, "emerald"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 149
    nop

    .line 150
    const-string v1, "navy"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "\u0627\u0644\u0623\u0632\u0631\u0642 \u0627\u0644\u0644\u064a\u0644\u064a"

    goto :goto_0

    .line 151
    :cond_0
    const-string v1, "beige"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "\u0627\u0644\u0628\u064a\u062c \u0627\u0644\u062f\u0627\u0641\u0626"

    goto :goto_0

    :cond_1
    const-string v0, "\u0627\u0644\u0623\u062e\u0636\u0631 \u0627\u0644\u0632\u0645\u0631\u062f\u064a"

    .line 152
    :goto_0
    const v1, 0x7f03000e

    invoke-virtual {p0, v1}, Lcom/example/subha/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 153
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const v3, 0x7f06002d

    invoke-virtual {p0, v3}, Lcom/example/subha/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 155
    iget-object v0, p0, Lcom/example/subha/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "dark_mode"

    const-string v2, "auto"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 156
    const v1, 0x7f060004

    invoke-virtual {p0, v1}, Lcom/example/subha/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 157
    const-string v2, "light"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const v0, 0x7f060014

    invoke-virtual {p0, v0}, Lcom/example/subha/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 158
    :cond_2
    const-string v2, "night"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const v0, 0x7f060015

    invoke-virtual {p0, v0}, Lcom/example/subha/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 159
    :cond_3
    :goto_1
    const v0, 0x7f030003

    invoke-virtual {p0, v0}, Lcom/example/subha/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 160
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const v4, 0x7f06000a

    invoke-virtual {p0, v4}, Lcom/example/subha/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 162
    const v0, 0x7f03000b

    invoke-virtual {p0, v0}, Lcom/example/subha/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 163
    iget-object v1, p0, Lcom/example/subha/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "sound"

    const/4 v4, 0x1

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_4

    const v1, 0x7f060024

    goto :goto_2

    :cond_4
    const v1, 0x7f060023

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(I)V

    .line 164
    const v0, 0x7f030005

    invoke-virtual {p0, v0}, Lcom/example/subha/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 165
    iget-object v1, p0, Lcom/example/subha/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "haptics"

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_5

    const v1, 0x7f060011

    goto :goto_3

    :cond_5
    const v1, 0x7f060010

    :goto_3
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(I)V

    .line 166
    const v0, 0x7f030006

    invoke-virtual {p0, v0}, Lcom/example/subha/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 167
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const v2, 0x7f060013

    invoke-virtual {p0, v2}, Lcom/example/subha/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 168
    iget-object v2, p0, Lcom/example/subha/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "keep_screen"

    invoke-interface {v2, v5, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_6

    const-string v2, "\u0645\u0641\u0639\u0651\u0644"

    goto :goto_4

    :cond_6
    const-string v2, "\u0645\u0643\u062a\u0648\u0645"

    :goto_4
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 167
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 170
    iget-object v0, p0, Lcom/example/subha/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "reminder_hour"

    const/4 v2, -0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 171
    const v1, 0x7f030007

    invoke-virtual {p0, v1}, Lcom/example/subha/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 172
    if-gez v0, :cond_7

    .line 173
    const v0, 0x7f060016

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(I)V

    goto :goto_5

    .line 175
    :cond_7
    iget-object v2, p0, Lcom/example/subha/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "reminder_minute"

    const/4 v6, 0x0

    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 176
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const v7, 0x7f060019

    invoke-virtual {p0, v7}, Lcom/example/subha/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v8, 0x2

    new-array v8, v8, [Ljava/lang/Object;

    aput-object v0, v8, v6

    aput-object v2, v8, v4

    const-string v0, "%02d:%02d"

    invoke-static {v7, v0, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 179
    :goto_5
    const v0, 0x7f030002

    invoke-virtual {p0, v0}, Lcom/example/subha/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 180
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const v2, 0x7f060009

    invoke-virtual {p0, v2}, Lcom/example/subha/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/example/subha/SettingsActivity;->store:Lcom/example/subha/DhikrStore;

    invoke-virtual {v2}, Lcom/example/subha/DhikrStore;->dailyGoal()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 181
    return-void
.end method


# virtual methods
.method synthetic lambda$chooseDarkMode$8$com-example-subha-SettingsActivity([Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 96
    iget-object p2, p0, Lcom/example/subha/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v0, "dark_mode"

    aget-object p1, p1, p3

    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 97
    invoke-virtual {p0}, Lcom/example/subha/SettingsActivity;->recreate()V

    .line 98
    return-void
.end method

.method synthetic lambda$chooseReminder$9$com-example-subha-SettingsActivity(Landroid/widget/TimePicker;II)V
    .locals 1

    .line 109
    iget-object p1, p0, Lcom/example/subha/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 110
    const-string v0, "reminder_hour"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 111
    const-string v0, "reminder_minute"

    invoke-interface {p1, v0, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 112
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 113
    invoke-static {p0, p2, p3}, Lcom/example/subha/ReminderReceiver;->schedule(Landroid/content/Context;II)V

    .line 114
    invoke-direct {p0}, Lcom/example/subha/SettingsActivity;->updateLabels()V

    .line 115
    return-void
.end method

.method synthetic lambda$chooseTheme$7$com-example-subha-SettingsActivity([Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 79
    iget-object p2, p0, Lcom/example/subha/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v0, "theme"

    aget-object p1, p1, p3

    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 80
    invoke-virtual {p0}, Lcom/example/subha/SettingsActivity;->recreate()V

    .line 81
    return-void
.end method

.method synthetic lambda$editGoal$10$com-example-subha-SettingsActivity(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 135
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 136
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    .line 138
    :cond_0
    :try_start_0
    iget-object p2, p0, Lcom/example/subha/SettingsActivity;->store:Lcom/example/subha/DhikrStore;

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p2, p1}, Lcom/example/subha/DhikrStore;->setDailyGoal(I)V

    .line 139
    invoke-direct {p0}, Lcom/example/subha/SettingsActivity;->updateLabels()V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 141
    goto :goto_0

    .line 140
    :catch_0
    move-exception p1

    .line 142
    :goto_0
    return-void
.end method

.method synthetic lambda$onCreate$0$com-example-subha-SettingsActivity(Landroid/view/View;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lcom/example/subha/SettingsActivity;->chooseTheme()V

    return-void
.end method

.method synthetic lambda$onCreate$1$com-example-subha-SettingsActivity(Landroid/view/View;)V
    .locals 0

    .line 47
    invoke-direct {p0}, Lcom/example/subha/SettingsActivity;->chooseDarkMode()V

    return-void
.end method

.method synthetic lambda$onCreate$2$com-example-subha-SettingsActivity(Landroid/view/View;)V
    .locals 2

    .line 49
    iget-object p1, p0, Lcom/example/subha/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "sound"

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    .line 50
    xor-int/2addr p1, v1

    iget-object v1, p0, Lcom/example/subha/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 51
    invoke-direct {p0}, Lcom/example/subha/SettingsActivity;->updateLabels()V

    .line 52
    return-void
.end method

.method synthetic lambda$onCreate$3$com-example-subha-SettingsActivity(Landroid/view/View;)V
    .locals 2

    .line 54
    iget-object p1, p0, Lcom/example/subha/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "haptics"

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    .line 55
    xor-int/2addr p1, v1

    iget-object v1, p0, Lcom/example/subha/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 56
    invoke-direct {p0}, Lcom/example/subha/SettingsActivity;->updateLabels()V

    .line 57
    return-void
.end method

.method synthetic lambda$onCreate$4$com-example-subha-SettingsActivity(Landroid/view/View;)V
    .locals 2

    .line 59
    iget-object p1, p0, Lcom/example/subha/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "keep_screen"

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    .line 60
    xor-int/2addr p1, v1

    iget-object v1, p0, Lcom/example/subha/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 61
    invoke-direct {p0}, Lcom/example/subha/SettingsActivity;->updateLabels()V

    .line 62
    return-void
.end method

.method synthetic lambda$onCreate$5$com-example-subha-SettingsActivity(Landroid/view/View;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/example/subha/SettingsActivity;->chooseReminder()V

    return-void
.end method

.method synthetic lambda$onCreate$6$com-example-subha-SettingsActivity(Landroid/view/View;)V
    .locals 0

    .line 64
    invoke-direct {p0}, Lcom/example/subha/SettingsActivity;->editGoal()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 7

    .line 33
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 34
    const p1, 0x7f040002

    invoke-virtual {p0, p1}, Lcom/example/subha/SettingsActivity;->setContentView(I)V

    .line 35
    const-string p1, "subha"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/example/subha/SettingsActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/example/subha/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    .line 36
    new-instance p1, Lcom/example/subha/DhikrStore;

    invoke-direct {p1, p0}, Lcom/example/subha/DhikrStore;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/example/subha/SettingsActivity;->store:Lcom/example/subha/DhikrStore;

    .line 38
    const p1, 0x7f03000e

    invoke-virtual {p0, p1}, Lcom/example/subha/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 39
    const v0, 0x7f030003

    invoke-virtual {p0, v0}, Lcom/example/subha/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 40
    const v1, 0x7f03000b

    invoke-virtual {p0, v1}, Lcom/example/subha/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 41
    const v2, 0x7f030005

    invoke-virtual {p0, v2}, Lcom/example/subha/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 42
    const v3, 0x7f030006

    invoke-virtual {p0, v3}, Lcom/example/subha/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    .line 43
    const v4, 0x7f030007

    invoke-virtual {p0, v4}, Lcom/example/subha/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    .line 44
    const v5, 0x7f030002

    invoke-virtual {p0, v5}, Lcom/example/subha/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/Button;

    .line 46
    new-instance v6, Lcom/example/subha/SettingsActivity$0;

    invoke-direct {v6, p0}, Lcom/example/subha/SettingsActivity$0;-><init>(Lcom/example/subha/SettingsActivity;)V

    invoke-virtual {p1, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 47
    new-instance p1, Lcom/example/subha/SettingsActivity$1;

    invoke-direct {p1, p0}, Lcom/example/subha/SettingsActivity$1;-><init>(Lcom/example/subha/SettingsActivity;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 48
    new-instance p1, Lcom/example/subha/SettingsActivity$2;

    invoke-direct {p1, p0}, Lcom/example/subha/SettingsActivity$2;-><init>(Lcom/example/subha/SettingsActivity;)V

    invoke-virtual {v1, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 53
    new-instance p1, Lcom/example/subha/SettingsActivity$3;

    invoke-direct {p1, p0}, Lcom/example/subha/SettingsActivity$3;-><init>(Lcom/example/subha/SettingsActivity;)V

    invoke-virtual {v2, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 58
    new-instance p1, Lcom/example/subha/SettingsActivity$4;

    invoke-direct {p1, p0}, Lcom/example/subha/SettingsActivity$4;-><init>(Lcom/example/subha/SettingsActivity;)V

    invoke-virtual {v3, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 63
    new-instance p1, Lcom/example/subha/SettingsActivity$5;

    invoke-direct {p1, p0}, Lcom/example/subha/SettingsActivity$5;-><init>(Lcom/example/subha/SettingsActivity;)V

    invoke-virtual {v4, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 64
    new-instance p1, Lcom/example/subha/SettingsActivity$6;

    invoke-direct {p1, p0}, Lcom/example/subha/SettingsActivity$6;-><init>(Lcom/example/subha/SettingsActivity;)V

    invoke-virtual {v5, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 65
    invoke-direct {p0}, Lcom/example/subha/SettingsActivity;->updateLabels()V

    .line 66
    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 185
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 186
    invoke-direct {p0}, Lcom/example/subha/SettingsActivity;->updateLabels()V

    .line 187
    return-void
.end method
