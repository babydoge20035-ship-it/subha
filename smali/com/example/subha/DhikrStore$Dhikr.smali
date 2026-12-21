.class public Lcom/example/subha/DhikrStore$Dhikr;
.super Ljava/lang/Object;
.source "DhikrStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/example/subha/DhikrStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dhikr"
.end annotation


# instance fields
.field public count:I

.field public final id:Ljava/lang/String;

.field public final meaning:Ljava/lang/String;

.field public final target:I

.field public final text:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-object p1, p0, Lcom/example/subha/DhikrStore$Dhikr;->id:Ljava/lang/String;

    .line 44
    iput-object p2, p0, Lcom/example/subha/DhikrStore$Dhikr;->text:Ljava/lang/String;

    .line 45
    iput-object p3, p0, Lcom/example/subha/DhikrStore$Dhikr;->meaning:Ljava/lang/String;

    .line 46
    iput p4, p0, Lcom/example/subha/DhikrStore$Dhikr;->target:I

    .line 47
    iput p5, p0, Lcom/example/subha/DhikrStore$Dhikr;->count:I

    .line 48
    return-void
.end method
