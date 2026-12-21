.class public Lcom/example/subha/DhikrStore;
.super Ljava/lang/Object;
.source "DhikrStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/example/subha/DhikrStore$Dhikr;
    }
.end annotation


# static fields
.field private static final KEY_ALL_TIME:Ljava/lang/String; = "all_time_total"

.field private static final KEY_CURRENT_COUNT:Ljava/lang/String; = "current_count"

.field private static final KEY_CURRENT_ID:Ljava/lang/String; = "current_id"

.field private static final KEY_DAILY_GOAL:Ljava/lang/String; = "daily_goal"

.field private static final KEY_DATE:Ljava/lang/String; = "date"

.field private static final KEY_DHIKRS:Ljava/lang/String; = "dhikrs"

.field private static final KEY_TODAY:Ljava/lang/String; = "today_total"

.field private static final PREFS:Ljava/lang/String; = "subha"


# instance fields
.field private allTimeTotal:J

.field private currentCount:I

.field private currentId:Ljava/lang/String;

.field private dailyGoal:I

.field private date:Ljava/lang/String;

.field private final dhikrs:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/example/subha/DhikrStore$Dhikr;",
            ">;"
        }
    .end annotation
.end field

.field private final prefs:Landroid/content/SharedPreferences;

.field private todayTotal:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/example/subha/DhikrStore;->dhikrs:Ljava/util/ArrayList;

    .line 30
    const/16 v0, 0x12c

    iput v0, p0, Lcom/example/subha/DhikrStore;->dailyGoal:I

    .line 31
    const-string v0, ""

    iput-object v0, p0, Lcom/example/subha/DhikrStore;->date:Ljava/lang/String;

    .line 52
    const-string v0, "subha"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/example/subha/DhikrStore;->prefs:Landroid/content/SharedPreferences;

    .line 53
    invoke-direct {p0}, Lcom/example/subha/DhikrStore;->load()V

    .line 54
    return-void
.end method

.method private advance()V
    .locals 3

    .line 210
    iget-object v0, p0, Lcom/example/subha/DhikrStore;->currentId:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/example/subha/DhikrStore;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 211
    const/4 v1, 0x0

    if-ltz v0, :cond_0

    iget-object v2, p0, Lcom/example/subha/DhikrStore;->dhikrs:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ge v0, v2, :cond_0

    .line 212
    iget-object v2, p0, Lcom/example/subha/DhikrStore;->dhikrs:Ljava/util/ArrayList;

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/example/subha/DhikrStore$Dhikr;

    iget-object v0, v0, Lcom/example/subha/DhikrStore$Dhikr;->id:Ljava/lang/String;

    iput-object v0, p0, Lcom/example/subha/DhikrStore;->currentId:Ljava/lang/String;

    goto :goto_0

    .line 214
    :cond_0
    iget-object v0, p0, Lcom/example/subha/DhikrStore;->dhikrs:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/example/subha/DhikrStore$Dhikr;

    iget-object v0, v0, Lcom/example/subha/DhikrStore$Dhikr;->id:Ljava/lang/String;

    iput-object v0, p0, Lcom/example/subha/DhikrStore;->currentId:Ljava/lang/String;

    .line 216
    :goto_0
    iput v1, p0, Lcom/example/subha/DhikrStore;->currentCount:I

    .line 217
    return-void
.end method

.method private createDefaults()V
    .locals 14

    .line 96
    iget-object v0, p0, Lcom/example/subha/DhikrStore;->dhikrs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 97
    const/16 v0, 0xa

    new-array v1, v0, [[Ljava/lang/String;

    const-string v2, "\u0627\u0644\u0644\u0647\u0645 \u0623\u0646\u062a \u0627\u0644\u0633\u0644\u0627\u0645 \u0648\u0645\u0646\u0643 \u0627\u0644\u0633\u0644\u0627\u0645"

    const-string v3, ""

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    aput-object v2, v1, v4

    const-string v2, "\u0633\u0628\u062d\u0627\u0646 \u0627\u0644\u0644\u0647"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x1

    aput-object v2, v1, v5

    const-string v2, "\u0627\u0644\u062d\u0645\u062f \u0644\u0644\u0647"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x2

    aput-object v2, v1, v6

    const-string v2, "\u0644\u0627 \u0625\u0644\u0647 \u0625\u0644\u0627 \u0627\u0644\u0644\u0647"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x3

    aput-object v2, v1, v6

    const-string v2, "\u0627\u0644\u0644\u0647 \u0623\u0643\u0628\u0631"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x4

    aput-object v2, v1, v6

    const-string v2, "\u0623\u0633\u062a\u063a\u0641\u0631 \u0627\u0644\u0644\u0647"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x5

    aput-object v2, v1, v6

    const-string v2, "\u0644\u0627 \u062d\u0648\u0644 \u0648\u0644\u0627 \u0642\u0648\u0629 \u0625\u0644\u0627 \u0628\u0627\u0644\u0644\u0647"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x6

    aput-object v2, v1, v6

    const-string v2, "\u0635\u0644\u0627\u0629 \u0639\u0644\u0649 \u0627\u0644\u0646\u0628\u064a \ufdfa"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x7

    aput-object v2, v1, v6

    const-string v2, "\u0633\u0628\u062d\u0627\u0646 \u0627\u0644\u0644\u0647 \u0648\u0628\u062d\u0645\u062f\u0647 \u0633\u0628\u062d\u0627\u0646 \u0627\u0644\u0644\u0647 \u0627\u0644\u0639\u0638\u064a\u0645"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const/16 v6, 0x8

    aput-object v2, v1, v6

    const-string v2, "\u0631\u0636\u064a\u062a \u0628\u0631\u0636\u0627 \u0627\u0644\u0644\u0647"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const/16 v6, 0x9

    aput-object v2, v1, v6

    .line 109
    new-array v2, v0, [I

    fill-array-data v2, :array_0

    .line 110
    const/4 v6, 0x0

    .line 113
    :goto_0
    iget-object v7, p0, Lcom/example/subha/DhikrStore;->dhikrs:Ljava/util/ArrayList;

    .line 110
    if-ge v6, v0, :cond_0

    .line 111
    new-instance v8, Lcom/example/subha/DhikrStore$Dhikr;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "d"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    aget-object v10, v1, v6

    aget-object v10, v10, v4

    aget-object v11, v1, v6

    aget-object v11, v11, v5

    aget v12, v2, v6

    const/4 v13, 0x0

    invoke-direct/range {v8 .. v13}, Lcom/example/subha/DhikrStore$Dhikr;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 110
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 113
    :cond_0
    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/example/subha/DhikrStore$Dhikr;

    iget-object v0, v0, Lcom/example/subha/DhikrStore$Dhikr;->id:Ljava/lang/String;

    iput-object v0, p0, Lcom/example/subha/DhikrStore;->currentId:Ljava/lang/String;

    .line 114
    iput v4, p0, Lcom/example/subha/DhikrStore;->currentCount:I

    .line 115
    const/16 v0, 0x12c

    iput v0, p0, Lcom/example/subha/DhikrStore;->dailyGoal:I

    .line 116
    iput-object v3, p0, Lcom/example/subha/DhikrStore;->date:Ljava/lang/String;

    .line 117
    iput v4, p0, Lcom/example/subha/DhikrStore;->todayTotal:I

    .line 118
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/example/subha/DhikrStore;->allTimeTotal:J

    .line 119
    return-void

    nop

    :array_0
    .array-data 4
        0x64
        0x21
        0x21
        0x21
        0x22
        0x1
        0x64
        0x64
        0x64
        0x64
    .end array-data
.end method

.method private ensureToday()V
    .locals 3

    .line 165
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 166
    iget-object v1, p0, Lcom/example/subha/DhikrStore;->date:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 167
    iput-object v0, p0, Lcom/example/subha/DhikrStore;->date:Ljava/lang/String;

    .line 168
    const/4 v0, 0x0

    iput v0, p0, Lcom/example/subha/DhikrStore;->todayTotal:I

    .line 169
    iget-object v0, p0, Lcom/example/subha/DhikrStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "date"

    iget-object v2, p0, Lcom/example/subha/DhikrStore;->date:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "today_total"

    iget v2, p0, Lcom/example/subha/DhikrStore;->todayTotal:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 171
    :cond_0
    return-void
.end method

.method private find(Ljava/lang/String;)Lcom/example/subha/DhikrStore$Dhikr;
    .locals 3

    .line 147
    iget-object v0, p0, Lcom/example/subha/DhikrStore;->dhikrs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/example/subha/DhikrStore$Dhikr;

    .line 148
    iget-object v2, v1, Lcom/example/subha/DhikrStore$Dhikr;->id:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 149
    return-object v1

    .line 151
    :cond_0
    goto :goto_0

    .line 152
    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private indexOf(Ljava/lang/String;)I
    .locals 2

    .line 156
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/example/subha/DhikrStore;->dhikrs:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 157
    iget-object v1, p0, Lcom/example/subha/DhikrStore;->dhikrs:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/example/subha/DhikrStore$Dhikr;

    iget-object v1, v1, Lcom/example/subha/DhikrStore$Dhikr;->id:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 158
    return v0

    .line 156
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 161
    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method private load()V
    .locals 12

    .line 57
    iget-object v0, p0, Lcom/example/subha/DhikrStore;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "dhikrs"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 58
    if-nez v0, :cond_0

    .line 59
    invoke-direct {p0}, Lcom/example/subha/DhikrStore;->createDefaults()V

    .line 60
    invoke-direct {p0}, Lcom/example/subha/DhikrStore;->save()V

    .line 61
    return-void

    .line 64
    :cond_0
    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 65
    iget-object v0, p0, Lcom/example/subha/DhikrStore;->dhikrs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 66
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v4, ""

    if-ge v0, v3, :cond_1

    .line 67
    :try_start_1
    invoke-virtual {v2, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 68
    iget-object v5, p0, Lcom/example/subha/DhikrStore;->dhikrs:Ljava/util/ArrayList;

    new-instance v6, Lcom/example/subha/DhikrStore$Dhikr;

    const-string v7, "id"

    .line 69
    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "text"

    .line 70
    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "meaning"

    .line 71
    invoke-virtual {v3, v9, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v4, "target"

    .line 72
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v10

    const-string v4, "count"

    .line 73
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v11

    invoke-direct/range {v6 .. v11}, Lcom/example/subha/DhikrStore$Dhikr;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    .line 68
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 66
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 76
    :cond_1
    iget-object v0, p0, Lcom/example/subha/DhikrStore;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "current_id"

    iget-object v3, p0, Lcom/example/subha/DhikrStore;->dhikrs:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/example/subha/DhikrStore$Dhikr;

    iget-object v3, v3, Lcom/example/subha/DhikrStore$Dhikr;->id:Ljava/lang/String;

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/example/subha/DhikrStore;->currentId:Ljava/lang/String;

    .line 77
    iget-object v0, p0, Lcom/example/subha/DhikrStore;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "current_count"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/example/subha/DhikrStore;->currentCount:I

    .line 78
    iget-object v0, p0, Lcom/example/subha/DhikrStore;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "daily_goal"

    const/16 v3, 0x12c

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/example/subha/DhikrStore;->dailyGoal:I

    .line 79
    iget-object v0, p0, Lcom/example/subha/DhikrStore;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "all_time_total"

    const-wide/16 v5, 0x0

    invoke-interface {v0, v2, v5, v6}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/example/subha/DhikrStore;->allTimeTotal:J

    .line 80
    iget-object v0, p0, Lcom/example/subha/DhikrStore;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "date"

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/example/subha/DhikrStore;->date:Ljava/lang/String;

    .line 81
    iget-object v0, p0, Lcom/example/subha/DhikrStore;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "today_total"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/example/subha/DhikrStore;->todayTotal:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 85
    goto :goto_1

    .line 82
    :catch_0
    move-exception v0

    .line 83
    invoke-direct {p0}, Lcom/example/subha/DhikrStore;->createDefaults()V

    .line 84
    invoke-direct {p0}, Lcom/example/subha/DhikrStore;->save()V

    .line 86
    :goto_1
    iget-object v0, p0, Lcom/example/subha/DhikrStore;->dhikrs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 87
    invoke-direct {p0}, Lcom/example/subha/DhikrStore;->createDefaults()V

    .line 88
    invoke-direct {p0}, Lcom/example/subha/DhikrStore;->save()V

    .line 90
    :cond_2
    iget-object v0, p0, Lcom/example/subha/DhikrStore;->currentId:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/example/subha/DhikrStore;->find(Ljava/lang/String;)Lcom/example/subha/DhikrStore$Dhikr;

    move-result-object v0

    if-nez v0, :cond_3

    .line 91
    iget-object v0, p0, Lcom/example/subha/DhikrStore;->dhikrs:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/example/subha/DhikrStore$Dhikr;

    iget-object v0, v0, Lcom/example/subha/DhikrStore$Dhikr;->id:Ljava/lang/String;

    iput-object v0, p0, Lcom/example/subha/DhikrStore;->currentId:Ljava/lang/String;

    .line 93
    :cond_3
    return-void
.end method

.method private save()V
    .locals 6

    .line 122
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 123
    iget-object v1, p0, Lcom/example/subha/DhikrStore;->dhikrs:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/example/subha/DhikrStore$Dhikr;

    .line 124
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 126
    :try_start_0
    const-string v4, "id"

    iget-object v5, v2, Lcom/example/subha/DhikrStore$Dhikr;->id:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 127
    const-string v4, "text"

    iget-object v5, v2, Lcom/example/subha/DhikrStore$Dhikr;->text:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 128
    const-string v4, "meaning"

    iget-object v5, v2, Lcom/example/subha/DhikrStore$Dhikr;->meaning:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 129
    const-string v4, "target"

    iget v5, v2, Lcom/example/subha/DhikrStore$Dhikr;->target:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 130
    const-string v4, "count"

    iget v2, v2, Lcom/example/subha/DhikrStore$Dhikr;->count:I

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 131
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 133
    goto :goto_1

    .line 132
    :catch_0
    move-exception v2

    .line 134
    :goto_1
    goto :goto_0

    .line 135
    :cond_0
    iget-object v1, p0, Lcom/example/subha/DhikrStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 136
    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "dhikrs"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lcom/example/subha/DhikrStore;->currentId:Ljava/lang/String;

    .line 137
    const-string v2, "current_id"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget v1, p0, Lcom/example/subha/DhikrStore;->currentCount:I

    .line 138
    const-string v2, "current_count"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget v1, p0, Lcom/example/subha/DhikrStore;->dailyGoal:I

    .line 139
    const-string v2, "daily_goal"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-wide v1, p0, Lcom/example/subha/DhikrStore;->allTimeTotal:J

    .line 140
    const-string v3, "all_time_total"

    invoke-interface {v0, v3, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lcom/example/subha/DhikrStore;->date:Ljava/lang/String;

    .line 141
    const-string v2, "date"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget v1, p0, Lcom/example/subha/DhikrStore;->todayTotal:I

    .line 142
    const-string v2, "today_total"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 143
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 144
    return-void
.end method


# virtual methods
.method public addCount()Z
    .locals 7

    .line 195
    invoke-direct {p0}, Lcom/example/subha/DhikrStore;->ensureToday()V

    .line 196
    invoke-virtual {p0}, Lcom/example/subha/DhikrStore;->current()Lcom/example/subha/DhikrStore$Dhikr;

    move-result-object v0

    .line 197
    iget v1, p0, Lcom/example/subha/DhikrStore;->currentCount:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, Lcom/example/subha/DhikrStore;->currentCount:I

    .line 198
    iget v1, v0, Lcom/example/subha/DhikrStore$Dhikr;->count:I

    add-int/2addr v1, v2

    iput v1, v0, Lcom/example/subha/DhikrStore$Dhikr;->count:I

    .line 199
    iget-wide v3, p0, Lcom/example/subha/DhikrStore;->allTimeTotal:J

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    iput-wide v3, p0, Lcom/example/subha/DhikrStore;->allTimeTotal:J

    .line 200
    iget v1, p0, Lcom/example/subha/DhikrStore;->todayTotal:I

    add-int/2addr v1, v2

    iput v1, p0, Lcom/example/subha/DhikrStore;->todayTotal:I

    .line 201
    iget v1, v0, Lcom/example/subha/DhikrStore$Dhikr;->target:I

    if-lez v1, :cond_0

    iget v1, p0, Lcom/example/subha/DhikrStore;->currentCount:I

    iget v0, v0, Lcom/example/subha/DhikrStore$Dhikr;->target:I

    if-lt v1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 202
    :goto_0
    if-eqz v2, :cond_1

    .line 203
    invoke-direct {p0}, Lcom/example/subha/DhikrStore;->advance()V

    .line 205
    :cond_1
    invoke-direct {p0}, Lcom/example/subha/DhikrStore;->save()V

    .line 206
    return v2
.end method

.method public addDhikr(Ljava/lang/String;I)V
    .locals 6

    .line 235
    new-instance v0, Lcom/example/subha/DhikrStore$Dhikr;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "c"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, ""

    const/4 v5, 0x0

    move-object v2, p1

    move v4, p2

    invoke-direct/range {v0 .. v5}, Lcom/example/subha/DhikrStore$Dhikr;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    .line 236
    iget-object p1, p0, Lcom/example/subha/DhikrStore;->dhikrs:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 237
    iget-object p1, v0, Lcom/example/subha/DhikrStore$Dhikr;->id:Ljava/lang/String;

    iput-object p1, p0, Lcom/example/subha/DhikrStore;->currentId:Ljava/lang/String;

    .line 238
    const/4 p1, 0x0

    iput p1, p0, Lcom/example/subha/DhikrStore;->currentCount:I

    .line 239
    invoke-direct {p0}, Lcom/example/subha/DhikrStore;->save()V

    .line 240
    return-void
.end method

.method public allTimeTotal()J
    .locals 2

    .line 248
    iget-wide v0, p0, Lcom/example/subha/DhikrStore;->allTimeTotal:J

    return-wide v0
.end method

.method public current()Lcom/example/subha/DhikrStore$Dhikr;
    .locals 2

    .line 174
    iget-object v0, p0, Lcom/example/subha/DhikrStore;->currentId:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/example/subha/DhikrStore;->find(Ljava/lang/String;)Lcom/example/subha/DhikrStore$Dhikr;

    move-result-object v0

    .line 175
    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/example/subha/DhikrStore;->dhikrs:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/example/subha/DhikrStore$Dhikr;

    :goto_0
    return-object v0
.end method

.method public currentCount()I
    .locals 1

    .line 179
    iget v0, p0, Lcom/example/subha/DhikrStore;->currentCount:I

    return v0
.end method

.method public currentProgress()F
    .locals 2

    .line 187
    invoke-virtual {p0}, Lcom/example/subha/DhikrStore;->currentTarget()I

    move-result v0

    .line 188
    if-gtz v0, :cond_0

    .line 189
    const/4 v0, 0x0

    return v0

    .line 191
    :cond_0
    iget v1, p0, Lcom/example/subha/DhikrStore;->currentCount:I

    int-to-float v1, v1

    int-to-float v0, v0

    div-float/2addr v1, v0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    return v0
.end method

.method public currentTarget()I
    .locals 1

    .line 183
    invoke-virtual {p0}, Lcom/example/subha/DhikrStore;->current()Lcom/example/subha/DhikrStore$Dhikr;

    move-result-object v0

    iget v0, v0, Lcom/example/subha/DhikrStore$Dhikr;->target:I

    return v0
.end method

.method public dailyGoal()I
    .locals 1

    .line 257
    iget v0, p0, Lcom/example/subha/DhikrStore;->dailyGoal:I

    return v0
.end method

.method public dhikrs()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/example/subha/DhikrStore$Dhikr;",
            ">;"
        }
    .end annotation

    .line 266
    iget-object v0, p0, Lcom/example/subha/DhikrStore;->dhikrs:Ljava/util/ArrayList;

    return-object v0
.end method

.method public resetCurrent()V
    .locals 1

    .line 220
    const/4 v0, 0x0

    iput v0, p0, Lcom/example/subha/DhikrStore;->currentCount:I

    .line 221
    invoke-direct {p0}, Lcom/example/subha/DhikrStore;->save()V

    .line 222
    return-void
.end method

.method public setCurrent(Ljava/lang/String;)V
    .locals 1

    .line 225
    invoke-direct {p0, p1}, Lcom/example/subha/DhikrStore;->find(Ljava/lang/String;)Lcom/example/subha/DhikrStore$Dhikr;

    move-result-object v0

    .line 226
    if-nez v0, :cond_0

    .line 227
    return-void

    .line 229
    :cond_0
    iput-object p1, p0, Lcom/example/subha/DhikrStore;->currentId:Ljava/lang/String;

    .line 230
    const/4 p1, 0x0

    iput p1, p0, Lcom/example/subha/DhikrStore;->currentCount:I

    .line 231
    invoke-direct {p0}, Lcom/example/subha/DhikrStore;->save()V

    .line 232
    return-void
.end method

.method public setDailyGoal(I)V
    .locals 1

    .line 261
    const/4 v0, 0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/example/subha/DhikrStore;->dailyGoal:I

    .line 262
    invoke-direct {p0}, Lcom/example/subha/DhikrStore;->save()V

    .line 263
    return-void
.end method

.method public todayTotal()I
    .locals 1

    .line 252
    invoke-direct {p0}, Lcom/example/subha/DhikrStore;->ensureToday()V

    .line 253
    iget v0, p0, Lcom/example/subha/DhikrStore;->todayTotal:I

    return v0
.end method

.method public totalFor(Ljava/lang/String;)I
    .locals 0

    .line 243
    invoke-direct {p0, p1}, Lcom/example/subha/DhikrStore;->find(Ljava/lang/String;)Lcom/example/subha/DhikrStore$Dhikr;

    move-result-object p1

    .line 244
    if-eqz p1, :cond_0

    iget p1, p1, Lcom/example/subha/DhikrStore$Dhikr;->count:I

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
