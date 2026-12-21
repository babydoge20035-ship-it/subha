.class public Lcom/example/subha/ProgressRingView;
.super Landroid/view/View;
.source "ProgressRingView.java"


# instance fields
.field private progress:F

.field private progressPaint:Landroid/graphics/Paint;

.field private trackPaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 13
    const/4 p1, 0x0

    iput p1, p0, Lcom/example/subha/ProgressRingView;->progress:F

    .line 19
    invoke-direct {p0}, Lcom/example/subha/ProgressRingView;->init()V

    .line 20
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 13
    const/4 p1, 0x0

    iput p1, p0, Lcom/example/subha/ProgressRingView;->progress:F

    .line 19
    invoke-direct {p0}, Lcom/example/subha/ProgressRingView;->init()V

    .line 20
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 13
    const/4 p1, 0x0

    iput p1, p0, Lcom/example/subha/ProgressRingView;->progress:F

    .line 19
    invoke-direct {p0}, Lcom/example/subha/ProgressRingView;->init()V

    .line 20
    return-void
.end method

.method private dp(I)I
    .locals 1

    .line 36
    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/example/subha/ProgressRingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private init()V
    .locals 4

    .line 23
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/example/subha/ProgressRingView;->trackPaint:Landroid/graphics/Paint;

    .line 24
    iget-object v0, p0, Lcom/example/subha/ProgressRingView;->trackPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 25
    iget-object v0, p0, Lcom/example/subha/ProgressRingView;->trackPaint:Landroid/graphics/Paint;

    const/16 v2, 0xc

    invoke-direct {p0, v2}, Lcom/example/subha/ProgressRingView;->dp(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 26
    iget-object v0, p0, Lcom/example/subha/ProgressRingView;->trackPaint:Landroid/graphics/Paint;

    const v3, -0xedcad6

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 28
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/example/subha/ProgressRingView;->progressPaint:Landroid/graphics/Paint;

    .line 29
    iget-object v0, p0, Lcom/example/subha/ProgressRingView;->progressPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 30
    iget-object v0, p0, Lcom/example/subha/ProgressRingView;->progressPaint:Landroid/graphics/Paint;

    invoke-direct {p0, v2}, Lcom/example/subha/ProgressRingView;->dp(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 31
    iget-object v0, p0, Lcom/example/subha/ProgressRingView;->progressPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 32
    iget-object v0, p0, Lcom/example/subha/ProgressRingView;->progressPaint:Landroid/graphics/Paint;

    const v1, -0xff0061

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 33
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 46
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 47
    invoke-virtual {p0}, Lcom/example/subha/ProgressRingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 48
    invoke-virtual {p0}, Lcom/example/subha/ProgressRingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 49
    const/4 v2, 0x0

    cmpg-float v3, v0, v2

    if-lez v3, :cond_2

    cmpg-float v3, v1, v2

    if-gtz v3, :cond_0

    goto :goto_0

    .line 52
    :cond_0
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    iget-object v5, p0, Lcom/example/subha/ProgressRingView;->trackPaint:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v5

    div-float/2addr v5, v4

    sub-float/2addr v3, v5

    .line 53
    new-instance v6, Landroid/graphics/RectF;

    div-float/2addr v0, v4

    sub-float v5, v0, v3

    div-float/2addr v1, v4

    sub-float v4, v1, v3

    add-float/2addr v0, v3

    add-float/2addr v1, v3

    invoke-direct {v6, v5, v4, v0, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 54
    const/4 v9, 0x0

    iget-object v10, p0, Lcom/example/subha/ProgressRingView;->trackPaint:Landroid/graphics/Paint;

    const/high16 v7, -0x3d4c0000    # -90.0f

    const/high16 v8, 0x43b40000    # 360.0f

    move-object v5, p1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 55
    iget p1, p0, Lcom/example/subha/ProgressRingView;->progress:F

    cmpl-float p1, p1, v2

    if-lez p1, :cond_1

    .line 56
    const/high16 p1, 0x43b40000    # 360.0f

    iget v0, p0, Lcom/example/subha/ProgressRingView;->progress:F

    mul-float v8, v0, p1

    const/4 v9, 0x0

    iget-object v10, p0, Lcom/example/subha/ProgressRingView;->progressPaint:Landroid/graphics/Paint;

    const/high16 v7, -0x3d4c0000    # -90.0f

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 58
    :cond_1
    return-void

    .line 50
    :cond_2
    :goto_0
    return-void
.end method

.method public setProgress(F)V
    .locals 1

    .line 40
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/example/subha/ProgressRingView;->progress:F

    .line 41
    invoke-virtual {p0}, Lcom/example/subha/ProgressRingView;->invalidate()V

    .line 42
    return-void
.end method
