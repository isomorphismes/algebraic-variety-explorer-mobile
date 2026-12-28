.class public final Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;
.super Landroid/app/Instrumentation;
.implements Ljava/lang/Runnable;
.implements Landroid/app/Application$ActivityLifecycleCallbacks;

.field private activity:Landroid/app/Activity;
.field private editor:Landroid/widget/EditText;
.field private image:Landroid/widget/ImageView;
.field private status:Landroid/widget/TextView;
.field private render:Landroid/view/View;
.field private examples:Landroid/view/View;
.field private save:Landroid/view/View;
.field private about:Landroid/view/View;
.field private root:Landroid/view/View;
.field private mode:I
.field private refusalIndex:I
.field private volatile pendingLaunch:Landroid/os/Bundle;
.field private observedWidth:I
.field private observedHeight:I
.field private observedTime:J
.field private uiError:Ljava/lang/Throwable;
.field private observedBitmap:Landroid/graphics/Bitmap;
.field private observedPixels:[I
.field private observedStatus:Ljava/lang/String;
.field private observedFormula:Ljava/lang/String;
.field private completed:I
.field private negativeControl:Z
.field private negativeApplied:Z
.field private cleanupState:Ljava/lang/String;
.field private exportUri:Landroid/net/Uri;
.field private examplesNode:Ljava/lang/String;
.field private examplesDialogWindow:I
.field private examplesInputInjected:Z
.field private examplesFormulaApplied:Z
.field private examplesDialogDismissed:Z
# Instrumentation-owned, main-thread lifecycle observations.
.field private recreatedActivity:Landroid/app/Activity;
.field private recreatedResumed:Z
.field private previousDestroyed:Z

.method public constructor <init>()V
    .registers 1
    invoke-direct {p0}, Landroid/app/Instrumentation;-><init>()V
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 4
    invoke-super {p0, p1}, Landroid/app/Instrumentation;->onCreate(Landroid/os/Bundle;)V
    if-eqz p1, :start
    const-string v0, "ave_negative_control"
    const-string v1, ""
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "blank_bitmap"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    iput-boolean v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->negativeControl:Z
  :start
    invoke-virtual {p0}, Landroid/app/Instrumentation;->start()V
    return-void
.end method


# Framework lifecycle events are emitted by Application, not by a test-made
# Activity object or a direct checked-DEX export. This interface exists at API14.
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 5
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->activity:Landroid/app/Activity;
    if-eq p1, v0, :done
    invoke-virtual {p1}, Landroid/app/Activity;->getComponentName()Landroid/content/ComponentName;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;
    move-result-object v0
    const-string v1, "org.algebraicvarietyexplorer.AVEActivity"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :done
    iput-object p1, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->recreatedActivity:Landroid/app/Activity;
  :done
    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .registers 2
    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .registers 3
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->recreatedActivity:Landroid/app/Activity;
    if-eqz v0, :done
    if-ne p1, v0, :done
    const/4 v0, 1
    iput-boolean v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->recreatedResumed:Z
  :done
    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .registers 2
    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .registers 2
    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3
    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .registers 3
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->activity:Landroid/app/Activity;
    if-ne p1, v0, :done
    const/4 v0, 1
    iput-boolean v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->previousDestroyed:Z
  :done
    return-void
.end method

.method private static require(ZLjava/lang/String;)V
    .registers 3
    if-nez p0, :ok
    new-instance v0, Ljava/lang/AssertionError;
    invoke-direct {v0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V
    throw v0
  :ok
    return-void
.end method

.method private view(Ljava/lang/String;)Landroid/view/View;
    .registers 7
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->activity:Landroid/app/Activity;
    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    const-string v2, "id"
    const-string v3, "org.algebraicvarietyexplorer"
    invoke-virtual {v1, p1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    const/4 v2, 0
    if-eqz v1, :require
    const/4 v2, 1
  :require
    invoke-static {v2, p1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    const/4 v2, 0
    if-eqz v0, :found
    const/4 v2, 1
  :found
    invoke-static {v2, p1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    return-object v0
.end method

.method private bind()V
    .registers 3
    const-string v0, "root"
    invoke-direct {p0, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->view(Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->root:Landroid/view/View;
    const-string v0, "formula"
    invoke-direct {p0, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->view(Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/EditText;
    iput-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->editor:Landroid/widget/EditText;
    const-string v0, "surface_view"
    invoke-direct {p0, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->view(Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
    iput-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->image:Landroid/widget/ImageView;
    const-string v0, "status"
    invoke-direct {p0, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->view(Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->status:Landroid/widget/TextView;
    const-string v0, "render"
    invoke-direct {p0, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->view(Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->render:Landroid/view/View;
    const-string v0, "examples"
    invoke-direct {p0, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->view(Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->examples:Landroid/view/View;
    const-string v0, "save"
    invoke-direct {p0, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->view(Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->save:Landroid/view/View;
    const-string v0, "about"
    invoke-direct {p0, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->view(Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->about:Landroid/view/View;
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->root:Landroid/view/View;
    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z
    move-result v0
    const-string v1, "real resource controls must be attached to the framework window"
    invoke-static {v0, v1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    return-void
.end method

.method private click(Landroid/view/View;)V
    .registers 3
    invoke-virtual {p1}, Landroid/view/View;->performClick()Z
    move-result v0
    const-string p1, "actual installed control did not handle performClick"
    invoke-static {v0, p1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    return-void
.end method

# All view/drawable reads and actions occur on the real main thread.
.method public run()V
    .registers 5
  :begin
    iget v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->mode:I
    packed-switch v0, :modes
    new-instance v0, Ljava/lang/AssertionError;
    const-string v1, "unknown observer action"
    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V
    throw v0
  :bind
    invoke-direct {p0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->bind()V
    goto :done
  :affine
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->editor:Landroid/widget/EditText;
    const-string v1, "y+0.25*x+0.1"
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->render:Landroid/view/View;
    invoke-direct {p0, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->click(Landroid/view/View;)V
    goto :done
  :invalid
    invoke-direct {p0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->snapshot()V
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->editor:Landroid/widget/EditText;
    const-string v1, "x/y"
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->render:Landroid/view/View;
    invoke-direct {p0, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->click(Landroid/view/View;)V
    goto :done
  :done_editor
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->editor:Landroid/widget/EditText;
    const-string v1, "x^2+y^2+z^2-0.64"
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    const/4 v1, 6
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->onEditorAction(I)V
    goto :done
  :examples
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->examples:Landroid/view/View;
    invoke-direct {p0, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->click(Landroid/view/View;)V
    goto :done
  :save
    invoke-direct {p0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->snapshot()V
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->save:Landroid/view/View;
    invoke-direct {p0, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->click(Landroid/view/View;)V
    goto :done
  :recreate
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->activity:Landroid/app/Activity;
    invoke-virtual {v0}, Landroid/app/Activity;->recreate()V
    goto :done
  :close
    # Submit a fresh real request immediately before framework close. This is
    # bounded lifecycle behavior; production native live counters are private.
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->editor:Landroid/widget/EditText;
    const-string v1, "x^2+y^2+z^2-0.64"
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->render:Landroid/view/View;
    invoke-direct {p0, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->click(Landroid/view/View;)V
  :close_only
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->activity:Landroid/app/Activity;
    invoke-virtual {v0}, Landroid/app/Activity;->finish()V
    goto :done
  :snapshot
    invoke-direct {p0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->snapshot()V
    goto :done
  :other_refusal
    iget v1, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->refusalIndex:I
    invoke-direct {p0, v1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->refusalIntent(I)Landroid/content/Intent;
    move-result-object v1
    goto :single_top
  :warm_exact
    const/4 v1, 0
    goto :send
  :wrong_sign
    const/4 v1, 1
  :send
    invoke-direct {p0, v1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->exactIntent(Z)Landroid/content/Intent;
    move-result-object v1
  :single_top
    const/high16 v2, 0x20000000
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    iget-object v2, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->activity:Landroid/app/Activity;
    invoke-direct {p0, v1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->recordLaunch(Landroid/content/Intent;)V
    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    goto :done
  :blank_bitmap
    # Observer sensitivity control only: change the real ImageView after a
    # completed real frame, then reuse its ordinary full-pixel assertion.
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedBitmap:Landroid/graphics/Bitmap;
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I
    move-result v1
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I
    move-result v2
    const-string v0, "ARGB_8888"
    invoke-static {v0}, Landroid/graphics/Bitmap$Config;->valueOf(Ljava/lang/String;)Landroid/graphics/Bitmap$Config;
    move-result-object v3
    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v0
    const v1, 0xff112233
    invoke-virtual {v0, v1}, Landroid/graphics/Bitmap;->eraseColor(I)V
    iget-object v1, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->image:Landroid/widget/ImageView;
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
    invoke-direct {p0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->snapshot()V
    const/4 v0, 1
    iput-boolean v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->negativeApplied:Z
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedPixels:[I
    invoke-static {v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->actualPixels([I)V
  :done
    return-void
  :caught
    move-exception v0
    iput-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->uiError:Ljava/lang/Throwable;
    return-void
    .catch Ljava/lang/Throwable; {:begin .. :done} :caught
  :modes
    .packed-switch 0
      :bind
      :affine
      :invalid
      :done_editor
      :examples
      :save
      :recreate
      :close
      :snapshot
      :blank_bitmap
      :close_only
      :warm_exact
      :wrong_sign
      :other_refusal
    .end packed-switch
.end method

.method private step(I)V
    .registers 4
    iput p1, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->mode:I
    const/4 v0, 0
    iput-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->uiError:Ljava/lang/Throwable;
    invoke-virtual {p0, p0}, Landroid/app/Instrumentation;->runOnMainSync(Ljava/lang/Runnable;)V
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->uiError:Ljava/lang/Throwable;
    if-eqz v0, :done
    throw v0
  :done
    return-void
.end method

.method private snapshot()V
    .registers 12
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->status:Landroid/widget/TextView;
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object v0
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedStatus:Ljava/lang/String;
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->editor:Landroid/widget/EditText;
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedFormula:Ljava/lang/String;
    const/4 v0, 0
    iput-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedBitmap:Landroid/graphics/Bitmap;
    iput-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedPixels:[I
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->image:Landroid/widget/ImageView;
    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    instance-of v1, v0, Landroid/graphics/drawable/BitmapDrawable;
    if-eqz v1, :done
    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;
    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;
    move-result-object v0
    iput-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedBitmap:Landroid/graphics/Bitmap;
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z
    move-result v1
    if-nez v1, :done
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I
    move-result v6
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I
    move-result v7
    if-lez v6, :done
    if-lez v7, :done
    mul-int v1, v6, v7
    new-array v1, v1, [I
    move v3, v6
    const/4 v2, 0
    const/4 v4, 0
    const/4 v5, 0
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V
    iput-object v1, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedPixels:[I
    iput v6, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedWidth:I
    iput v7, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedHeight:I
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J
    move-result-wide v2
    iput-wide v2, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedTime:J
  :done
    return-void
.end method

.method private static actualPixels([I)V
    .registers 8
    const/4 v0, 0
    if-eqz p0, :invalid
    array-length v1, p0
    const/4 v2, 4
    if-lt v1, v2, :invalid
    aget v2, p0, v0
    const/4 v3, 0
  :next
    if-ge v0, v1, :complete
    aget v4, p0, v0
    ushr-int/lit8 v5, v4, 24
    const/16 v6, 255
    if-ne v5, v6, :invalid
    if-eq v4, v2, :same
    const/4 v3, 1
  :same
    add-int/lit8 v0, v0, 1
    goto :next
  :complete
    const-string v0, "actual ImageView Bitmap must contain more than one opaque pixel color"
    invoke-static {v3, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    return-void
  :invalid
    const/4 v0, 0
    const-string v1, "actual ImageView Bitmap pixels are absent, recycled, empty or nonopaque"
    invoke-static {v0, v1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    return-void
.end method

# Polling only the instrumentation thread; each sample synchronizes with UI.
.method private waitFrame(ZLandroid/graphics/Bitmap;)V
    .registers 10
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v0
    const-wide/32 v2, 90000
    add-long/2addr v0, v2
  :poll
    const/16 v2, 8
    invoke-direct {p0, v2}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->step(I)V
    iget-object v2, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedStatus:Ljava/lang/String;
    if-eqz p1, :success
    const-string v3, "Formula error:"
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v2
    if-nez v2, :ready
    goto :later
  :success
    const-string v3, "Degree "
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :later
    iget-object v2, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedBitmap:Landroid/graphics/Bitmap;
    if-eqz v2, :later
    if-eq v2, p2, :later
  :ready
    iget-object v2, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedPixels:[I
    invoke-static {v2}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->actualPixels([I)V
    return-void
  :later
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v2
    cmp-long v4, v2, v0
    if-gez v4, :timeout
    const-wide/16 v2, 200
    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V
    goto :poll
  :timeout
    new-instance v2, Ljava/lang/AssertionError;
    iget-object v3, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedStatus:Ljava/lang/String;
    invoke-direct {v2, v3}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V
    throw v2
.end method

.method private count()V
    .registers 2
    iget v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->completed:I
    add-int/lit8 v0, v0, 1
    iput v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->completed:I
    return-void
.end method

# Failure cleanup preserves the first diagnostic and reports its own outcome.
.method private cleanupActivity()V
    .registers 7
  :begin
    const-string v0, "absent"
    iput-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->cleanupState:Ljava/lang/String;
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->activity:Landroid/app/Activity;
    if-eqz v0, :end
    const/16 v1, 10
    invoke-direct {p0, v1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->step(I)V
    const/4 v1, 0
  :poll
    invoke-virtual {p0}, Landroid/app/Instrumentation;->waitForIdleSync()V
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->activity:Landroid/app/Activity;
    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z
    move-result v0
    if-nez v0, :destroyed
    const/16 v0, 50
    if-ge v1, v0, :failed
    const-wide/16 v2, 200
    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V
    add-int/lit8 v1, v1, 1
    goto :poll
  :destroyed
    const-string v0, "destroyed"
    goto :store
  :failed
    const-string v0, "failed"
  :store
    iput-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->cleanupState:Ljava/lang/String;
  :end
    return-void
  :caught
    move-exception v0
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintStream;)V
    const-string v0, "failed"
    iput-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->cleanupState:Ljava/lang/String;
    return-void
    .catch Ljava/lang/Throwable; {:begin .. :end} :caught
.end method

.method private tapTorus(Landroid/graphics/Rect;)V
    .registers 14
    invoke-virtual {p0}, Landroid/app/Instrumentation;->getUiAutomation()Landroid/app/UiAutomation;
    move-result-object v9
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
    move-wide v2, v0
    const/4 v4, 0
    invoke-virtual {p1}, Landroid/graphics/Rect;->centerX()I
    move-result v5
    int-to-float v5, v5
    invoke-virtual {p1}, Landroid/graphics/Rect;->centerY()I
    move-result v6
    int-to-float v6, v6
    const/4 v7, 0
    invoke-static/range {v0 .. v7}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;
    move-result-object v8
    const/16 v11, 0x1002
    invoke-virtual {v8, v11}, Landroid/view/MotionEvent;->setSource(I)V
    const/4 v10, 1
    invoke-virtual {v9, v8, v10}, Landroid/app/UiAutomation;->injectInputEvent(Landroid/view/InputEvent;Z)Z
    move-result v10
    invoke-virtual {v8}, Landroid/view/MotionEvent;->recycle()V
    const-string v11, "Torus row touchscreen ACTION_DOWN was not injected"
    invoke-static {v10, v11}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    const-wide/16 v2, 40
    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v2
    const/4 v4, 1
    invoke-static/range {v0 .. v7}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;
    move-result-object v8
    const/16 v11, 0x1002
    invoke-virtual {v8, v11}, Landroid/view/MotionEvent;->setSource(I)V
    const/4 v10, 1
    invoke-virtual {v9, v8, v10}, Landroid/app/UiAutomation;->injectInputEvent(Landroid/view/InputEvent;Z)Z
    move-result v10
    invoke-virtual {v8}, Landroid/view/MotionEvent;->recycle()V
    const-string v11, "Torus row touchscreen ACTION_UP was not injected"
    invoke-static {v10, v11}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    const/4 v10, 1
    iput-boolean v10, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->examplesInputInjected:Z
    invoke-virtual {p0}, Landroid/app/Instrumentation;->waitForIdleSync()V
    return-void
.end method

.method private waitTorusApplied()V
    .registers 9
    invoke-virtual {p0}, Landroid/app/Instrumentation;->getUiAutomation()Landroid/app/UiAutomation;
    move-result-object v0
    const/4 v1, 0
  :poll
    const/16 v2, 100
    if-ge v1, v2, :missing
    const/16 v2, 8
    invoke-direct {p0, v2}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->step(I)V
    iget-object v2, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedFormula:Ljava/lang/String;
    const-string v3, "(x^2+y^2+z^2+0.36)^2-1.69*(x^2+y^2)"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :later
    const/4 v2, 1
    iput-boolean v2, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->examplesFormulaApplied:Z
    invoke-virtual {v0}, Landroid/app/UiAutomation;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;
    move-result-object v2
    if-eqz v2, :later
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getWindowId()I
    move-result v3
    iget v4, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->examplesDialogWindow:I
    if-eq v3, v4, :later
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;
    move-result-object v2
    if-eqz v2, :later
    const-string v3, "org.algebraicvarietyexplorer"
    invoke-virtual {v3, v2}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z
    move-result v2
    if-eqz v2, :later
    const/4 v2, 1
    iput-boolean v2, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->examplesDialogDismissed:Z
    return-void
  :later
    const-wide/16 v5, 100
    invoke-static {v5, v6}, Landroid/os/SystemClock;->sleep(J)V
    add-int/lit8 v1, v1, 1
    goto :poll
  :missing
    const/4 v0, 0
    const-string v1, "injected Torus row tap did not apply the exact formula and dismiss the dialog within10seconds"
    invoke-static {v0, v1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    return-void
.end method

.method private selectTorus()V
    .registers 11
    invoke-virtual {p0}, Landroid/app/Instrumentation;->getUiAutomation()Landroid/app/UiAutomation;
    move-result-object v0
    invoke-virtual {p0}, Landroid/app/Instrumentation;->waitForIdleSync()V
    const/4 v1, 0
  :poll
    const/16 v2, 50
    if-ge v1, v2, :missing
    invoke-virtual {v0}, Landroid/app/UiAutomation;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;
    move-result-object v2
    if-eqz v2, :later
    const-string v3, "Torus"
    invoke-virtual {v2, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->findAccessibilityNodeInfosByText(Ljava/lang/String;)Ljava/util/List;
    move-result-object v3
    const/4 v4, 0
  :node
    invoke-interface {v3}, Ljava/util/List;->size()I
    move-result v5
    if-ge v4, v5, :later
    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Landroid/view/accessibility/AccessibilityNodeInfo;
    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->refresh()Z
    move-result v6
    if-eqz v6, :next_node
    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;
    move-result-object v6
    if-eqz v6, :next_node
    const-string v7, "Torus"
    invoke-virtual {v7, v6}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z
    move-result v6
    if-eqz v6, :next_node
    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z
    move-result v6
    if-eqz v6, :next_node
    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->isEnabled()Z
    move-result v6
    if-eqz v6, :next_node
    new-instance v6, Landroid/graphics/Rect;
    invoke-direct {v6}, Landroid/graphics/Rect;-><init>()V
    invoke-virtual {v5, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V
    invoke-virtual {v6}, Landroid/graphics/Rect;->isEmpty()Z
    move-result v7
    if-nez v7, :next_node
    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;
    move-result-object v7
    if-eqz v7, :next_node
    const-string v8, "org.algebraicvarietyexplorer"
    invoke-virtual {v8, v7}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z
    move-result v7
    if-eqz v7, :next_node
    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->toString()Ljava/lang/String;
    move-result-object v7
    iput-object v7, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->examplesNode:Ljava/lang/String;
    const-string v8, "AVEExamplesObserver"
    invoke-static {v8, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->getWindowId()I
    move-result v7
    if-ltz v7, :next_node
    iput v7, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->examplesDialogWindow:I
    invoke-direct {p0, v6}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->tapTorus(Landroid/graphics/Rect;)V
    invoke-direct {p0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->waitTorusApplied()V
    return-void
  :next_node
    add-int/lit8 v4, v4, 1
    goto :node
  :later
    const-wide/16 v8, 200
    invoke-static {v8, v9}, Landroid/os/SystemClock;->sleep(J)V
    add-int/lit8 v1, v1, 1
    goto :poll
  :missing
    const/4 v0, 0
    const-string v1, "Examples dialog Torus item had no fresh enabled visible bounds within10seconds"
    invoke-static {v0, v1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    return-void
.end method

.method private retained(Landroid/graphics/Bitmap;[I)V
    .registers 5
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedBitmap:Landroid/graphics/Bitmap;
    const/4 v1, 0
    if-ne v0, p1, :identity
    const/4 v1, 1
  :identity
    const-string v0, "failed/cancelled operation replaced the previous actual ImageView Bitmap"
    invoke-static {v1, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedPixels:[I
    invoke-static {v0, p2}, Ljava/util/Arrays;->equals([I[I)Z
    move-result v0
    const-string v1, "failed/cancelled operation changed pixels of the previous actual Bitmap"
    invoke-static {v0, v1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    return-void
.end method

# The observer supplies only a destination. The real Activity receives the
# framework result, opens the provider and encodes its pending Bitmap itself.
.method private inspectPng()Landroid/os/Bundle;
    .registers 7
    invoke-virtual {p0}, Landroid/app/Instrumentation;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    iget-object v1, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->exportUri:Landroid/net/Uri;
    const-string v2, "inspect"
    invoke-virtual {v1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;
    move-result-object v3
    const/4 v4, 0
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    move-result-object v0
    const/4 v1, 0
    if-eqz v0, :checked
    const/4 v1, 1
  :checked
    const-string v2, "isolated PNG provider must return its own inspection"
    invoke-static {v1, v2}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    return-object v0
.end method

.method private waitPngClosed()V
    .registers 9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v0
    const-wide/32 v2, 90000
    add-long/2addr v0, v2
  :poll
    invoke-direct {p0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->inspectPng()Landroid/os/Bundle;
    move-result-object v4
    const-string v5, "failed"
    invoke-virtual {v4, v5}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z
    move-result v5
    xor-int/lit8 v5, v5, 1
    const-string v6, "actual PNG output descriptor reported a close error"
    invoke-static {v5, v6}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    const-string v5, "closed"
    invoke-virtual {v4, v5}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z
    move-result v5
    if-eqz v5, :later
    const-string v5, "opened"
    invoke-virtual {v4, v5}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z
    move-result v5
    const-string v6, "PNG descriptor closed without the single fresh production w open"
    invoke-static {v5, v6}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    const-string v5, "length"
    invoke-virtual {v4, v5}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J
    move-result-wide v2
    const-wide/16 v4, 8
    cmp-long v6, v2, v4
    const/4 v5, 0
    if-lez v6, :length_check
    const/4 v5, 1
  :length_check
    const-string v6, "closed production PNG output is empty or only a signature"
    invoke-static {v5, v6}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    return-void
  :later
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v2
    cmp-long v4, v2, v0
    if-gez v4, :timeout
    const-wide/16 v2, 100
    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V
    goto :poll
  :timeout
    const/4 v0, 0
    const-string v1, "production PNG output descriptor did not close within90seconds"
    invoke-static {v0, v1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    return-void
.end method

.method private pngSignature()V
    .registers 9
    invoke-virtual {p0}, Landroid/app/Instrumentation;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    iget-object v1, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->exportUri:Landroid/net/Uri;
    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object v0
    new-instance v1, Ljava/io/DataInputStream;
    invoke-direct {v1, v0}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
  :read
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readLong()J
    move-result-wide v2
    const-wide v4, 0x89504e470d0a1a0aL
    cmp-long v6, v2, v4
    const/4 v7, 0
    if-nez v6, :signature_check
    const/4 v7, 1
  :signature_check
    const-string v6, "production export must contain the exact PNG signature"
    invoke-static {v7, v6}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
  :end
    invoke-virtual {v1}, Ljava/io/DataInputStream;->close()V
    return-void
  :failed
    move-exception v0
    invoke-virtual {v1}, Ljava/io/DataInputStream;->close()V
    throw v0
    .catch Ljava/lang/Throwable; {:read .. :end} :failed
.end method

.method private pngPixels(Landroid/graphics/Bitmap;[I)V
    .registers 12
    invoke-direct {p0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->pngSignature()V
    invoke-virtual {p0}, Landroid/app/Instrumentation;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    iget-object v1, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->exportUri:Landroid/net/Uri;
    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object v8
  :decode
    invoke-static {v8}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;
    move-result-object v0
  :decoded
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    const/4 v1, 0
    if-eqz v0, :decoded_check
    const/4 v1, 1
  :decoded_check
    const-string v2, "actual production PNG bytes must decode to a Bitmap"
    invoke-static {v1, v2}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I
    move-result v6
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I
    move-result v7
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I
    move-result v1
    const/4 v2, 0
    if-ne v1, v6, :width_check
    const/4 v2, 1
  :width_check
    const-string v1, "actual PNG width differs from the saved ImageView frame"
    invoke-static {v2, v1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I
    move-result v1
    const/4 v2, 0
    if-ne v1, v7, :height_check
    const/4 v2, 1
  :height_check
    const-string v1, "actual PNG height differs from the saved ImageView frame"
    invoke-static {v2, v1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    mul-int v1, v6, v7
    new-array v1, v1, [I
    move v3, v6
    const/4 v2, 0
    const/4 v4, 0
    const/4 v5, 0
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V
    invoke-static {v1, p2}, Ljava/util/Arrays;->equals([I[I)Z
    move-result v1
    const-string v2, "actual PNG pixels must exactly equal the saved ImageView frame"
    invoke-static {v1, v2}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    return-void
  :failed
    move-exception v0
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    throw v0
    .catch Ljava/lang/Throwable; {:decode .. :decoded} :failed
.end method

.method private positivePng()V
    .registers 13
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;
    move-result-object v0
    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "-"
    const-string v2, ""
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "content://org.algebraicvarietyexplorer.idricqualification.export/exports/"
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v0
    iput-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->exportUri:Landroid/net/Uri;
    invoke-direct {p0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->inspectPng()Landroid/os/Bundle;
    move-result-object v0
    const-string v1, "opened"
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z
    move-result v1
    xor-int/lit8 v1, v1, 1
    const-string v2, "PNG destination must not have been opened before the Save click"
    invoke-static {v1, v2}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    const-string v1, "length"
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J
    move-result-wide v0
    const-wide/16 v2, 0
    cmp-long v1, v0, v2
    const/4 v0, 0
    if-nez v1, :fresh_check
    const/4 v0, 1
  :fresh_check
    const-string v1, "PNG destination must have zero prior bytes"
    invoke-static {v0, v1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    new-instance v4, Landroid/content/IntentFilter;
    const-string v0, "android.intent.action.CREATE_DOCUMENT"
    invoke-direct {v4, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V
    const-string v0, "android.intent.category.OPENABLE"
    invoke-virtual {v4, v0}, Landroid/content/IntentFilter;->addCategory(Ljava/lang/String;)V
    const-string v0, "image/png"
    invoke-virtual {v4, v0}, Landroid/content/IntentFilter;->addDataType(Ljava/lang/String;)V
    new-instance v5, Landroid/content/Intent;
    invoke-direct {v5}, Landroid/content/Intent;-><init>()V
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->exportUri:Landroid/net/Uri;
    invoke-virtual {v5, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;
    new-instance v6, Landroid/app/Instrumentation$ActivityResult;
    const/4 v0, -1
    invoke-direct {v6, v0, v5}, Landroid/app/Instrumentation$ActivityResult;-><init>(ILandroid/content/Intent;)V
    const/4 v0, 1
    invoke-virtual {p0, v4, v6, v0}, Landroid/app/Instrumentation;->addMonitor(Landroid/content/IntentFilter;Landroid/app/Instrumentation$ActivityResult;Z)Landroid/app/Instrumentation$ActivityMonitor;
    move-result-object v4
    const/4 v0, 5
    invoke-direct {p0, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->step(I)V
    iget-object v10, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedBitmap:Landroid/graphics/Bitmap;
    iget-object v11, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedPixels:[I
    invoke-virtual {p0}, Landroid/app/Instrumentation;->waitForIdleSync()V
    invoke-virtual {v4}, Landroid/app/Instrumentation$ActivityMonitor;->getHits()I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :bad_hits
    const/4 v0, 1
    goto :hits_check
  :bad_hits
    const/4 v0, 0
  :hits_check
    const-string v1, "positive PNG Save must issue exactly one real CREATE_DOCUMENT request"
    invoke-static {v0, v1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    invoke-virtual {p0, v4}, Landroid/app/Instrumentation;->removeMonitor(Landroid/app/Instrumentation$ActivityMonitor;)V
    invoke-direct {p0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->waitPngClosed()V
    invoke-direct {p0, v10, v11}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->pngPixels(Landroid/graphics/Bitmap;[I)V
    const/16 v0, 8
    invoke-direct {p0, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->step(I)V
    invoke-direct {p0, v10, v11}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->retained(Landroid/graphics/Bitmap;[I)V
    invoke-direct {p0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->count()V
    return-void
.end method

.method private recreateAndBind()V
    .registers 11
    # The new instance is reported by the same framework Application that
    # creates/resumes/destroys it. ActivityMonitor observes starts, and is not
    # an independent recreation observer on the API23 floor.
    iget-object v5, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->activity:Landroid/app/Activity;
    invoke-virtual {v5}, Landroid/app/Activity;->getApplication()Landroid/app/Application;
    move-result-object v4
    const/4 v0, 0
    iput-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->recreatedActivity:Landroid/app/Activity;
    iput-boolean v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->recreatedResumed:Z
    iput-boolean v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->previousDestroyed:Z
    invoke-virtual {v4, p0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V
    const/4 v0, 6
    invoke-direct {p0, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->step(I)V
    const/4 v0, 0
  :recreate_poll
    # Idle synchronization also makes the main-thread callback observations
    # visible on the instrumentation thread without inspecting private state.
    invoke-virtual {p0}, Landroid/app/Instrumentation;->waitForIdleSync()V
    iget-object v1, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->recreatedActivity:Landroid/app/Activity;
    iget-boolean v8, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->recreatedResumed:Z
    iget-boolean v9, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->previousDestroyed:Z
    if-eqz v1, :recreate_wait
    if-eq v1, v5, :recreate_wait
    if-eqz v8, :recreate_wait
    if-eqz v9, :recreate_wait
    goto :recreate_observed
  :recreate_wait
    const/16 v6, 450
    if-ge v0, v6, :recreate_timeout
    const-wide/16 v6, 200
    invoke-static {v6, v7}, Landroid/os/SystemClock;->sleep(J)V
    add-int/lit8 v0, v0, 1
    goto :recreate_poll
  :recreate_timeout
    invoke-virtual {v4, p0}, Landroid/app/Application;->unregisterActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V
    const/4 v0, 0
    const-string v8, "framework recreation must supply a distinct resumed Activity and destroy the predecessor"
    invoke-static {v0, v8}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
  :recreate_observed
    invoke-virtual {v4, p0}, Landroid/app/Application;->unregisterActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V
    iput-object v1, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->activity:Landroid/app/Activity;
    invoke-virtual {p0}, Landroid/app/Instrumentation;->waitForIdleSync()V
    const/4 v0, 0
    invoke-direct {p0, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->step(I)V
    invoke-virtual {v5}, Landroid/app/Activity;->isDestroyed()Z
    move-result v0
    const-string v1, "recreated prior Activity must be destroyed"
    invoke-static {v0, v1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    return-void
.end method

# Test-only API34 intent sender. Keep this fixture independent of app constants.
.method private exactIntent(Z)Landroid/content/Intent;
    .registers 6
    new-instance v0, Landroid/content/Intent;
    const-string v1, "org.algebraicvarietyexplorer.action.RESTORE_EXACT_SURFACE"
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v1, "org.algebraicvarietyexplorer"
    const-string v2, "org.algebraicvarietyexplorer.AVEActivity"
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    const-string v1, "AVE-EXACT-1|isomorphisms/ib@e45d4cd328aab363b74160e0fe9878e4eb77c504:tests/fixtures/arxiv_site/html/2401.00001|2401.00001|math[1]|cb39fd3ab307be7dc6e96d8bd1ec2807935a491360d2a1eb5ac91226ab29ccd8|real|W=1|x^4 - x*y^3 - z^4 + z = 0|+1:4,0,0;-1:1,3,0;-1:0,0,4;+1:0,0,1|65x65|height=2|yaw=0|pitch=0|zoom=1|OG_1X1|unit-sphere|default|math-bottom-up"
    if-eqz p1, :put
    const-string v2, "- z^4"
    const-string v3, "+ z^4"
    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v1
  :put
    const-string v2, "org.algebraicvarietyexplorer.extra.EXACT_SURFACE_V1"
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    return-object v0
.end method

# Keep indices and extra values in lockstep with exact-intent-smoke.py.
# Case 0 uses exactIntent(true). Each of the other eleven starts from a new
# valid Intent, so removed or incorrectly typed extras cannot leak across cases.
.method private refusalIntent(I)Landroid/content/Intent;
    .registers 8
    const/4 v0, 0
    invoke-direct {p0, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->exactIntent(Z)Landroid/content/Intent;
    move-result-object v0
    const-string v1, "org.algebraicvarietyexplorer.extra.EXACT_SURFACE_V1"
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    packed-switch p1, :refusal_cases
    new-instance v3, Ljava/lang/AssertionError;
    const-string v4, "unknown exact refusal index"
    invoke-direct {v3, v4}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V
    throw v3
  :wrong_exponent
    const-string v3, "y^3"
    const-string v4, "y^2"
    goto :mutate
  :wrong_source
    const-string v3, "cb39fd3ab307be7dc6e96d8bd1ec2807935a491360d2a1eb5ac91226ab29ccd8"
    const-string v4, "0000000000000000000000000000000000000000000000000000000000000000"
    goto :mutate
  :wrong_chart
    const-string v3, "W=1"
    const-string v4, "W=0"
    goto :mutate
  :wrong_domain
    const-string v3, "|real|"
    const-string v4, "|complex|"
    goto :mutate
  :wrong_settings
    const-string v3, "zoom=1"
    const-string v4, "zoom=1.5"
    goto :mutate
  :bad_version
    const-string v3, "AVE-EXACT-1"
    const-string v4, "AVE-EXACT-2"
    goto :mutate
  :wrong_sparse
    const-string v3, "-1:0,0,4"
    const-string v4, "+1:0,0,4"
  :mutate
    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v2
    goto :put
  :malformed
    const-string v2, "{not valid JSON"
    goto :put
  :missing
    invoke-virtual {v0, v1}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V
    return-object v0
  :wrong_type
    const/4 v3, 1
    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    return-object v0
  :oversized
    const/16 v3, 1024
    new-array v3, v3, [C
    const/16 v4, 120
    invoke-static {v3, v4}, Ljava/util/Arrays;->fill([CC)V
    new-instance v4, Ljava/lang/String;
    invoke-direct {v4, v3}, Ljava/lang/String;-><init>([C)V
    invoke-virtual {v2, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
  :put
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    return-object v0
  :refusal_cases
    .packed-switch 1
      :wrong_exponent
      :wrong_source
      :wrong_chart
      :wrong_domain
      :wrong_settings
      :bad_version
      :wrong_sparse
      :malformed
      :missing
      :wrong_type
      :oversized
    .end packed-switch
.end method

# API34 evidence travels as one small instrumentation status per observation.
# Capture the actual outgoing Intent before dispatch. Any later observation
# without a dispatch (framework recreation or running the held callback)
# must not inherit a previous launch.
.method private recordLaunch(Landroid/content/Intent;)V
    .registers 8
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->pendingLaunch:Landroid/os/Bundle;
    if-eqz v0, :fresh
    new-instance v0, Ljava/lang/AssertionError;
    const-string v1, "previous launch not yet observed"
    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V
    throw v0
  :fresh
    new-instance v0, Landroid/os/Bundle;
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V
    const-string v1, "ave_action"
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    const-string v1, "ave_component"
    invoke-virtual {p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;
    move-result-object v2
    invoke-virtual {v2}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    const-string v1, "org.algebraicvarietyexplorer.extra.EXACT_SURFACE_V1"
    const-string v2, "missing"
    const-string v3, ""
    invoke-virtual {p1, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :store
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;
    move-result-object v4
    invoke-virtual {v4, v1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v4
    instance-of v5, v4, Ljava/lang/String;
    if-eqz v5, :integer
    const-string v2, "string"
    goto :payload
  :integer
    instance-of v5, v4, Ljava/lang/Integer;
    const-string v2, "unrecognized extra type on observed launch"
    invoke-static {v5, v2}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    const-string v2, "int"
  :payload
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v3
  :store
    const-string v1, "ave_extra_type"
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    const-string v1, "ave_payload"
    invoke-virtual {v0, v1, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    iput-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->pendingLaunch:Landroid/os/Bundle;
    return-void
.end method

.method private static putNumber(Landroid/os/Bundle;Ljava/lang/String;I)V
    .registers 4
    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;
    move-result-object v0
    invoke-virtual {p0, p1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method

# Preserve the full getPixels row order in big-endian ARGB. The ordinary
# screen-sized Sphere can exceed the Binder limit, so send its digest only.
.method private static encodePixels([IZ)Ljava/lang/String;
    .registers 8
    array-length v0, p0
    mul-int/lit8 v0, v0, 4
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;
    move-result-object v0
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asIntBuffer()Ljava/nio/IntBuffer;
    move-result-object v1
    invoke-virtual {v1, p0}, Ljava/nio/IntBuffer;->put([I)Ljava/nio/IntBuffer;
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B
    move-result-object v0
    if-nez p1, :digest
    const/4 v1, 2
    invoke-static {v0, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;
    move-result-object v0
    return-object v0
  :digest
    const-string v1, "SHA-256"
    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;
    move-result-object v1
    invoke-virtual {v1, v0}, Ljava/security/MessageDigest;->digest([B)[B
    move-result-object v0
    const/4 v1, 1
    new-instance v2, Ljava/math/BigInteger;
    invoke-direct {v2, v1, v0}, Ljava/math/BigInteger;-><init>(I[B)V
    new-array v3, v1, [Ljava/lang/Object;
    const/4 v4, 0
    aput-object v2, v3, v4
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    const-string v2, "%064x"
    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method private emitExact(Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 10
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->pendingLaunch:Landroid/os/Bundle;
    const/4 v1, 0
    iput-object v1, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->pendingLaunch:Landroid/os/Bundle;
    iget-object v4, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->activity:Landroid/app/Activity;
    if-nez v0, :observed
    new-instance v0, Landroid/os/Bundle;
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V
    const-string v1, "ave_action"
    const-string v2, ""
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    const-string v1, "ave_payload"
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    const-string v1, "ave_extra_type"
    const-string v2, "none"
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    const-string v1, "ave_component"
    invoke-virtual {v4}, Landroid/app/Activity;->getComponentName()Landroid/content/ComponentName;
    move-result-object v2
    invoke-virtual {v2}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
  :observed
    const-string v1, "ave_case"
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    const-string v1, "ave_activity"
    invoke-static {v4}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I
    move-result v2
    invoke-static {v0, v1, v2}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->putNumber(Landroid/os/Bundle;Ljava/lang/String;I)V
    const-string v1, "ave_bitmap"
    iget-object v2, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedBitmap:Landroid/graphics/Bitmap;
    invoke-static {v2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I
    move-result v2
    invoke-static {v0, v1, v2}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->putNumber(Landroid/os/Bundle;Ljava/lang/String;I)V
    const-string v1, "ave_width"
    iget v2, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedWidth:I
    invoke-static {v0, v1, v2}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->putNumber(Landroid/os/Bundle;Ljava/lang/String;I)V
    const-string v1, "ave_height"
    iget v2, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedHeight:I
    invoke-static {v0, v1, v2}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->putNumber(Landroid/os/Bundle;Ljava/lang/String;I)V
    const-string v1, "ave_editor"
    iget-object v2, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedFormula:Ljava/lang/String;
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    const-string v1, "ave_status"
    iget-object v2, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedStatus:Ljava/lang/String;
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    const-string v1, "ave_time"
    iget-wide v2, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedTime:J
    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    const-string v1, "ave_callback"
    invoke-static {p2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I
    move-result v2
    invoke-static {v0, v1, v2}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->putNumber(Landroid/os/Bundle;Ljava/lang/String;I)V
    const-string v1, "ave_argb"
    const-string v2, "baseline"
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    iget-object v3, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedPixels:[I
    invoke-static {v3, v2}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->encodePixels([IZ)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    const/4 v1, 2
    invoke-virtual {p0, v1, v0}, Landroid/app/Instrumentation;->sendStatus(ILandroid/os/Bundle;)V
    return-void
.end method

# A new Activity in the instrumented process, distinct from the adb cold
# process launch. Warm deliveries use startActivity, never a callback call.
.method private openFresh(Landroid/content/Intent;)V
    .registers 4
    const/high16 v0, 0x10000000
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    invoke-direct {p0, p1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->recordLaunch(Landroid/content/Intent;)V
    invoke-virtual {p0, p1}, Landroid/app/Instrumentation;->startActivitySync(Landroid/content/Intent;)Landroid/app/Activity;
    move-result-object v0
    iput-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->activity:Landroid/app/Activity;
    invoke-virtual {p0}, Landroid/app/Instrumentation;->waitForIdleSync()V
    const/4 v0, 0
    invoke-direct {p0, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->step(I)V
    return-void
.end method

.method private finishExact()V
    .registers 3
    invoke-direct {p0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->cleanupActivity()V
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->cleanupState:Ljava/lang/String;
    const-string v1, "destroyed"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    const-string v1, "prior exact-test Activity did not finish"
    invoke-static {v0, v1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    return-void
.end method

# Sample the actual editor, status and Bitmap together on the main thread.
.method private waitExact(ZLandroid/graphics/Bitmap;)V
    .registers 11
    const-string v0, "Exact fixture restored (65x65 OG_1X1)"
    if-eqz p1, :start
    const-string v0, "Exact fixture refused: invalid or unrecognized source binding"
  :start
    const/16 v1, 450
  :poll
    const/16 v2, 8
    invoke-direct {p0, v2}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->step(I)V
    iget-object v2, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedStatus:Ljava/lang/String;
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :check
    add-int/lit8 v1, v1, -1
    if-lez v1, :timeout
    const-wide/16 v4, 200
    invoke-static {v4, v5}, Landroid/os/SystemClock;->sleep(J)V
    goto :poll
  :timeout
    new-instance v3, Ljava/lang/AssertionError;
    invoke-direct {v3, v2}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V
    throw v3
  :check
    const-string v0, "x^4 - x*y^3 - z^4 + z = 0"
    iget-object v1, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedFormula:Ljava/lang/String;
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    const-string v1, "expected the exact source formula in the live editor"
    invoke-static {v0, v1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedPixels:[I
    invoke-static {v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->actualPixels([I)V
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedBitmap:Landroid/graphics/Bitmap;
    const/4 v1, 0
    if-nez p1, :dimensions
    if-eq v0, p2, :verify
  :dimensions
    const/16 v2, 65
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I
    move-result v3
    if-ne v2, v3, :verify
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I
    move-result v3
    if-ne v2, v3, :verify
    const/4 v1, 1
  :verify
    const-string v0, "accepted exact frame needs a new 65x65 ImageView Bitmap"
    invoke-static {v1, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    return-void
.end method

# API34 only. Withhold the worker's real queued delivery, never a test-made
# result. Process other framework messages normally until the callback arrives.
.method private holdExactDelivery()Ljava/lang/Runnable;
    .registers 11
    invoke-virtual {p0}, Landroid/app/Instrumentation;->waitForIdleSync()V
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v0
    new-instance v1, Landroid/os/Handler;
    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    invoke-virtual {p0, v0}, Landroid/app/Instrumentation;->acquireLooperManager(Landroid/os/Looper;)Landroid/os/TestLooperManager;
    move-result-object v2
  :begin
    const/4 v3, 0
    iput-object v3, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->uiError:Ljava/lang/Throwable;
    const/16 v3, 11
    iput v3, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->mode:I
    invoke-virtual {v1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    move-result v3
    const-string v4, "could not post warm exact launch"
    invoke-static {v3, v4}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    # A message on this private handler bounds next() even on an idle queue.
    const/4 v3, 1
    const-wide/32 v4, 90000
    invoke-virtual {v1, v3, v4, v5}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z
    move-result v3
    const-string v4, "could not arm exact delivery timeout"
    invoke-static {v3, v4}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    const/4 v7, 0
  :poll
    invoke-virtual {v2}, Landroid/os/TestLooperManager;->next()Landroid/os/Message;
    move-result-object v3
    invoke-virtual {v3}, Landroid/os/Message;->getCallback()Ljava/lang/Runnable;
    move-result-object v4
    if-nez v4, :callback
    invoke-virtual {v3}, Landroid/os/Message;->getTarget()Landroid/os/Handler;
    move-result-object v5
    if-ne v5, v1, :dispatch
    invoke-virtual {v2, v3}, Landroid/os/TestLooperManager;->recycle(Landroid/os/Message;)V
    new-instance v5, Ljava/lang/AssertionError;
    const-string v6, "no exact render callback reached the main queue"
    invoke-direct {v5, v6}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V
    throw v5
  :callback
    if-eqz v7, :dispatch
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v5
    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v5
    const-string v6, "org.algebraicvarietyexplorer.AVEActivity$CapturedRunnable"
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-nez v5, :held
  :dispatch
    invoke-virtual {v2, v3}, Landroid/os/TestLooperManager;->execute(Landroid/os/Message;)V
    invoke-virtual {v2, v3}, Landroid/os/TestLooperManager;->recycle(Landroid/os/Message;)V
    if-ne v4, p0, :poll
    iget-object v5, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->uiError:Ljava/lang/Throwable;
    if-eqz v5, :started
    throw v5
  :started
    const/4 v7, 1
    goto :poll
  :held
    invoke-virtual {v2, v3}, Landroid/os/TestLooperManager;->recycle(Landroid/os/Message;)V
    const/4 v5, 1
    invoke-virtual {v1, v5}, Landroid/os/Handler;->removeMessages(I)V
  :end
    .catchall {:begin .. :end} :failed
    invoke-virtual {v2}, Landroid/os/TestLooperManager;->release()V
    return-object v4
  :failed
    move-exception v5
    invoke-virtual {v2}, Landroid/os/TestLooperManager;->release()V
    throw v5
.end method

.method private staleExact(Landroid/graphics/Bitmap;[ILandroid/os/Bundle;)V
    .registers 10
    invoke-direct {p0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->holdExactDelivery()Ljava/lang/Runnable;
    move-result-object v0
    const/16 v1, 8
    invoke-direct {p0, v1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->step(I)V
    iget-object v1, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedStatus:Ljava/lang/String;
    const-string v2, "Rendering 65 × 65"
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    const-string v2, "held callback must follow a new 65x65 render"
    invoke-static {v1, v2}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    invoke-direct {p0, p1, p2}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->retained(Landroid/graphics/Bitmap;[I)V
    const-string v2, "held"
    invoke-direct {p0, v2, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->emitExact(Ljava/lang/String;Ljava/lang/Runnable;)V
    const/16 v1, 12
    invoke-direct {p0, v1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->step(I)V
    const/4 v1, 1
    invoke-direct {p0, v1, p1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->waitExact(ZLandroid/graphics/Bitmap;)V
    invoke-direct {p0, p1, p2}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->retained(Landroid/graphics/Bitmap;[I)V
    const-string v2, "superseded"
    invoke-direct {p0, v2, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->emitExact(Ljava/lang/String;Ljava/lang/Runnable;)V
    # Dispatch the intercepted action on the same main thread after refusal.
    invoke-virtual {p0, v0}, Landroid/app/Instrumentation;->runOnMainSync(Ljava/lang/Runnable;)V
    invoke-virtual {p0}, Landroid/app/Instrumentation;->waitForIdleSync()V
    invoke-direct {p0, v1, p1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->waitExact(ZLandroid/graphics/Bitmap;)V
    invoke-direct {p0, p1, p2}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->retained(Landroid/graphics/Bitmap;[I)V
    const-string v2, "stale"
    invoke-direct {p0, v2, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->emitExact(Ljava/lang/String;Ljava/lang/Runnable;)V
    const-string v1, "exact_stale"
    const-string v2, "PASS held worker callback delivered after refusal with Bitmap unchanged"
    invoke-virtual {p3, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method private exactScenarios(Landroid/os/Bundle;)V
    .registers 10
    # Fresh exact Activity. Keep the actual sampled pixels across destruction.
    const/4 v0, 0
    invoke-direct {p0, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->exactIntent(Z)Landroid/content/Intent;
    move-result-object v1
    invoke-direct {p0, v1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->openFresh(Landroid/content/Intent;)V
    invoke-direct {p0, v0, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->waitExact(ZLandroid/graphics/Bitmap;)V
    const-string v1, "cold"
    invoke-direct {p0, v1, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->emitExact(Ljava/lang/String;Ljava/lang/Runnable;)V
    iget-object v4, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedPixels:[I
    invoke-direct {p0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->finishExact()V

    # Start a different Activity from MAIN. Replaying its original intent
    # during recreation would incorrectly return to the sphere.
    new-instance v1, Landroid/content/Intent;
    const-string v2, "android.intent.action.MAIN"
    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v2, "org.algebraicvarietyexplorer"
    const-string v3, "org.algebraicvarietyexplorer.AVEActivity"
    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    invoke-direct {p0, v1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->openFresh(Landroid/content/Intent;)V
    invoke-direct {p0, v0, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->waitFrame(ZLandroid/graphics/Bitmap;)V
    iget-object v1, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedFormula:Ljava/lang/String;
    const-string v2, "x^2+y^2+z^2-0.64"
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    const-string v2, "warm exact launch must start from the ordinary sphere"
    invoke-static {v1, v2}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    iget-object v1, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedPixels:[I
    invoke-static {v1, v4}, Ljava/util/Arrays;->equals([I[I)Z
    move-result v1
    xor-int/lit8 v1, v1, 1
    const-string v2, "warm baseline must differ from exact pixels"
    invoke-static {v1, v2}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    const-string v1, "baseline"
    invoke-direct {p0, v1, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->emitExact(Ljava/lang/String;Ljava/lang/Runnable;)V

    iget-object v3, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedBitmap:Landroid/graphics/Bitmap;
    const/16 v1, 11
    invoke-direct {p0, v1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->step(I)V
    invoke-direct {p0, v0, v3}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->waitExact(ZLandroid/graphics/Bitmap;)V
    iget-object v1, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedPixels:[I
    invoke-static {v1, v4}, Ljava/util/Arrays;->equals([I[I)Z
    move-result v1
    const-string v2, "warm launch differs from fresh exact pixels"
    invoke-static {v1, v2}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    const-string v1, "warm"
    invoke-direct {p0, v1, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->emitExact(Ljava/lang/String;Ljava/lang/Runnable;)V

    iget-object v3, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedBitmap:Landroid/graphics/Bitmap;
    invoke-direct {p0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->recreateAndBind()V
    invoke-direct {p0, v0, v3}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->waitExact(ZLandroid/graphics/Bitmap;)V
    iget-object v5, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedPixels:[I
    invoke-static {v5, v4}, Ljava/util/Arrays;->equals([I[I)Z
    move-result v1
    const-string v2, "recreated exact pixels differ from the fresh and warm frames"
    invoke-static {v1, v2}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    const-string v1, "recreated"
    invoke-direct {p0, v1, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->emitExact(Ljava/lang/String;Ljava/lang/Runnable;)V

    # Every refusal starts with an accepted frame. Check identity and every
    # pixel on refusal, then require a new Bitmap and identical pixels on
    # recovery. This makes a stale refusal status fail the next transition.
    const/4 v6, 0
  :next_refusal
    const-string v1, "exact_pending_refusal_index"
    invoke-virtual {p1, v1, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    iget-object v3, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedBitmap:Landroid/graphics/Bitmap;
    const/16 v1, 12
    if-eqz v6, :reject
    iput v6, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->refusalIndex:I
    const/16 v1, 13
  :reject
    invoke-direct {p0, v1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->step(I)V
    const/4 v1, 1
    invoke-direct {p0, v1, v3}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->waitExact(ZLandroid/graphics/Bitmap;)V
    invoke-direct {p0, v3, v5}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->retained(Landroid/graphics/Bitmap;[I)V
    const-string v1, "refuse-"
    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-direct {p0, v1, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->emitExact(Ljava/lang/String;Ljava/lang/Runnable;)V
    const/16 v1, 11
    invoke-direct {p0, v1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->step(I)V
    invoke-direct {p0, v0, v3}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->waitExact(ZLandroid/graphics/Bitmap;)V
    iget-object v1, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedPixels:[I
    invoke-static {v1, v5}, Ljava/util/Arrays;->equals([I[I)Z
    move-result v1
    const-string v2, "recovery after refusal must reproduce the entire exact frame"
    invoke-static {v1, v2}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    const-string v1, "recover-"
    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-direct {p0, v1, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->emitExact(Ljava/lang/String;Ljava/lang/Runnable;)V
    add-int/lit8 v6, v6, 1
    const/16 v1, 12
    if-lt v6, v1, :next_refusal
    const-string v1, "exact_pending_refusal_index"
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V
    const-string v1, "exact_refusal_count"
    invoke-virtual {p1, v1, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    iget-object v3, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedBitmap:Landroid/graphics/Bitmap;
    invoke-direct {p0, v3, v5, p1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->staleExact(Landroid/graphics/Bitmap;[ILandroid/os/Bundle;)V
    invoke-direct {p0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->finishExact()V

    # Return the recreated ImageView's ARGB words, big-endian, in getPixels
    # row order. All observed exact arrays matched it in full above.
    const/4 v0, 0
    invoke-static {v5, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->encodePixels([IZ)Ljava/lang/String;
    move-result-object v0
    const-string v1, "exact_argb_base64"
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    const-string v0, "exact_restore"
    const-string v1, "PASS cold warm recreation refusal 65x65 ImageView pixels"
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method private scenarios()V
    .registers 14
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.MAIN"
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v1, "org.algebraicvarietyexplorer"
    const-string v2, "org.algebraicvarietyexplorer.AVEActivity"
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    const/high16 v1, 0x10000000
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    invoke-virtual {p0, v0}, Landroid/app/Instrumentation;->startActivitySync(Landroid/content/Intent;)Landroid/app/Activity;
    move-result-object v0
    iput-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->activity:Landroid/app/Activity;
    invoke-virtual {p0}, Landroid/app/Instrumentation;->waitForIdleSync()V
    const/4 v0, 0
    invoke-direct {p0, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->step(I)V
    const/4 v1, 0
    invoke-direct {p0, v0, v1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->waitFrame(ZLandroid/graphics/Bitmap;)V
    iget-boolean v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->negativeControl:Z
    if-eqz v0, :normal_initial
    const/16 v0, 9
    invoke-direct {p0, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->step(I)V
  :normal_initial
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedFormula:Ljava/lang/String;
    const-string v1, "x^2+y^2+z^2-0.64"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    const-string v1, "initial formula must come from source-owned Sphere example"
    invoke-static {v0, v1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    invoke-direct {p0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->count()V
    iget-object v2, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedBitmap:Landroid/graphics/Bitmap;
    iget-object v3, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedPixels:[I
    const/4 v0, 1
    invoke-direct {p0, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->step(I)V
    const/4 v0, 0
    invoke-direct {p0, v0, v2}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->waitFrame(ZLandroid/graphics/Bitmap;)V
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedPixels:[I
    invoke-static {v0, v3}, Ljava/util/Arrays;->equals([I[I)Z
    move-result v0
    xor-int/lit8 v0, v0, 1
    const-string v1, "Render must produce pixels different from the initial Sphere"
    invoke-static {v0, v1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    invoke-direct {p0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->count()V
    iget-object v2, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedBitmap:Landroid/graphics/Bitmap;
    iget-object v3, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedPixels:[I
    const/4 v0, 2
    invoke-direct {p0, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->step(I)V
    iget-object v2, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedBitmap:Landroid/graphics/Bitmap;
    iget-object v3, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedPixels:[I
    const/4 v0, 1
    invoke-direct {p0, v0, v2}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->waitFrame(ZLandroid/graphics/Bitmap;)V
    invoke-direct {p0, v2, v3}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->retained(Landroid/graphics/Bitmap;[I)V
    invoke-direct {p0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->count()V
    const/4 v0, 3
    invoke-direct {p0, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->step(I)V
    const/4 v0, 0
    invoke-direct {p0, v0, v2}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->waitFrame(ZLandroid/graphics/Bitmap;)V
    invoke-direct {p0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->count()V
    iget-object v2, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedBitmap:Landroid/graphics/Bitmap;
    iget-object v3, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedPixels:[I
    const/4 v0, 4
    invoke-direct {p0, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->step(I)V
    invoke-direct {p0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->selectTorus()V
    const/4 v0, 0
    invoke-direct {p0, v0, v2}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->waitFrame(ZLandroid/graphics/Bitmap;)V
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedFormula:Ljava/lang/String;
    const-string v1, "(x^2+y^2+z^2+0.36)^2-1.69*(x^2+y^2)"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    const-string v1, "Examples must select the actual source-owned Torus formula"
    invoke-static {v0, v1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedPixels:[I
    invoke-static {v0, v3}, Ljava/util/Arrays;->equals([I[I)Z
    move-result v0
    xor-int/lit8 v0, v0, 1
    const-string v1, "Examples Torus must produce pixels different from the prior Sphere"
    invoke-static {v0, v1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    invoke-direct {p0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->count()V
    # Block only the real CREATE_DOCUMENT/image/png request; return cancellation.
    new-instance v4, Landroid/content/IntentFilter;
    const-string v0, "android.intent.action.CREATE_DOCUMENT"
    invoke-direct {v4, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V
    const-string v0, "android.intent.category.OPENABLE"
    invoke-virtual {v4, v0}, Landroid/content/IntentFilter;->addCategory(Ljava/lang/String;)V
    const-string v0, "image/png"
    invoke-virtual {v4, v0}, Landroid/content/IntentFilter;->addDataType(Ljava/lang/String;)V
    new-instance v5, Landroid/app/Instrumentation$ActivityResult;
    const/4 v0, 0
    const/4 v1, 0
    invoke-direct {v5, v0, v1}, Landroid/app/Instrumentation$ActivityResult;-><init>(ILandroid/content/Intent;)V
    const/4 v0, 1
    invoke-virtual {p0, v4, v5, v0}, Landroid/app/Instrumentation;->addMonitor(Landroid/content/IntentFilter;Landroid/app/Instrumentation$ActivityResult;Z)Landroid/app/Instrumentation$ActivityMonitor;
    move-result-object v4
    iget-object v2, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedBitmap:Landroid/graphics/Bitmap;
    iget-object v3, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedPixels:[I
    const/4 v0, 5
    invoke-direct {p0, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->step(I)V
    iget-object v2, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedBitmap:Landroid/graphics/Bitmap;
    iget-object v3, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedPixels:[I
    invoke-virtual {p0}, Landroid/app/Instrumentation;->waitForIdleSync()V
    invoke-virtual {v4}, Landroid/app/Instrumentation$ActivityMonitor;->getHits()I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :bad_picker
    const/4 v0, 1
    goto :picker_check
  :bad_picker
    const/4 v0, 0
  :picker_check
    const-string v1, "Save PNG must launch exactly one actual CREATE_DOCUMENT/image/png request"
    invoke-static {v0, v1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    invoke-virtual {p0, v4}, Landroid/app/Instrumentation;->removeMonitor(Landroid/app/Instrumentation$ActivityMonitor;)V
    const/16 v0, 8
    invoke-direct {p0, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->step(I)V
    invoke-direct {p0, v2, v3}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->retained(Landroid/graphics/Bitmap;[I)V
    invoke-direct {p0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->count()V
    invoke-direct {p0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->positivePng()V
    invoke-direct {p0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->recreateAndBind()V
    const/4 v0, 0
    invoke-direct {p0, v0, v2}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->waitFrame(ZLandroid/graphics/Bitmap;)V
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedFormula:Ljava/lang/String;
    const-string v1, "(x^2+y^2+z^2+0.36)^2-1.69*(x^2+y^2)"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    const-string v1, "recreation must restore the selected formula"
    invoke-static {v0, v1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    iget-object v0, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->observedPixels:[I
    invoke-static {v0, v3}, Ljava/util/Arrays;->equals([I[I)Z
    move-result v0
    const-string v1, "recreated frame must reproduce the prior formula and camera pixels"
    invoke-static {v0, v1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    invoke-direct {p0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->count()V
    const/4 v0, 7
    invoke-direct {p0, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->step(I)V
    const/4 v0, 0
  :close_poll
    invoke-virtual {p0}, Landroid/app/Instrumentation;->waitForIdleSync()V
    iget-object v1, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->activity:Landroid/app/Activity;
    invoke-virtual {v1}, Landroid/app/Activity;->isDestroyed()Z
    move-result v1
    if-nez v1, :closed
    const/16 v1, 50
    if-ge v0, v1, :close_timeout
    const-wide/16 v6, 200
    invoke-static {v6, v7}, Landroid/os/SystemClock;->sleep(J)V
    add-int/lit8 v0, v0, 1
    goto :close_poll
  :closed
    const/4 v1, 1
    goto :close_check
  :close_timeout
    const/4 v1, 0
  :close_check
    const-string v0, "finished installed Activity must reach framework destruction"
    invoke-static {v1, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->require(ZLjava/lang/String;)V
    const-wide/16 v6, 1000
    invoke-static {v6, v7}, Landroid/os/SystemClock;->sleep(J)V
    invoke-virtual {p0}, Landroid/app/Instrumentation;->waitForIdleSync()V
    invoke-direct {p0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->count()V
    return-void
.end method


.method private recordLifecycle(Landroid/os/Bundle;)V
    .registers 5
    const-string v0, "recreation_new_instance_seen"
    iget-object v1, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->recreatedActivity:Landroid/app/Activity;
    const/4 v2, 0
    if-eqz v1, :created_record
    const/4 v2, 1
  :created_record
    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V
    const-string v0, "recreation_new_instance_resumed"
    iget-boolean v1, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->recreatedResumed:Z
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V
    const-string v0, "recreation_previous_destroyed"
    iget-boolean v1, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->previousDestroyed:Z
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V
    return-void
.end method

.method private recordExamples(Landroid/os/Bundle;)V
    .registers 4
    const-string v0, "examples_action"
    const-string v1, "real_torus_row_touchscreen_tap"
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    const-string v0, "examples_node"
    iget-object v1, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->examplesNode:Ljava/lang/String;
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    const-string v0, "examples_input_injected"
    iget-boolean v1, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->examplesInputInjected:Z
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V
    const-string v0, "examples_formula_applied"
    iget-boolean v1, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->examplesFormulaApplied:Z
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V
    const-string v0, "examples_dialog_dismissed"
    iget-boolean v1, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->examplesDialogDismissed:Z
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V
    invoke-direct {p0, p1}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->recordLifecycle(Landroid/os/Bundle;)V
    return-void
.end method

.method public onStart()V
    .registers 7
    new-instance v0, Landroid/os/Bundle;
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V
  :begin
    invoke-direct {p0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->scenarios()V
    iget v1, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->completed:I
    const/16 v2, 9
    if-ne v1, v2, :wrong_count
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v2, 34
    if-ne v1, v2, :ordinary_pass
    invoke-direct {p0, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->exactScenarios(Landroid/os/Bundle;)V
  :ordinary_pass
    const-string v1, "ave_observer_result"
    const-string v2, "PASS Explorer installed checked-DEX Activity"
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    const-string v1, "scenarios"
    iget v2, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->completed:I
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    const-string v1, "png_export_token"
    iget-object v2, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->exportUri:Landroid/net/Uri;
    invoke-virtual {v2}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    const-string v1, "png_export"
    const-string v2, "PASS actual provider bytes dimensions pixels and descriptor close"
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    invoke-direct {p0, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->recordExamples(Landroid/os/Bundle;)V
    const/4 v1, -1
    invoke-virtual {p0, v1, v0}, Landroid/app/Instrumentation;->finish(ILandroid/os/Bundle;)V
    return-void
  :wrong_count
    new-instance v1, Ljava/lang/AssertionError;
    const-string v2, "installed observer did not finish all nine scenarios"
    invoke-direct {v1, v2}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V
    throw v1
  :end
    .catch Ljava/lang/Throwable; {:begin .. :end} :failed
  :failed
    move-exception v1
    new-instance v2, Ljava/io/StringWriter;
    invoke-direct {v2}, Ljava/io/StringWriter;-><init>()V
    new-instance v3, Ljava/io/PrintWriter;
    invoke-direct {v3, v2}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V
    invoke-virtual {v1, v3}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V
    invoke-virtual {v3}, Ljava/io/PrintWriter;->flush()V
    invoke-virtual {v2}, Ljava/io/StringWriter;->toString()Ljava/lang/String;
    move-result-object v2
    const-string v3, "ave_observer_result"
    const-string v4, "FAIL Explorer installed checked-DEX Activity"
    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    const-string v3, "stack"
    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    const-string v3, "scenarios"
    iget v4, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->completed:I
    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    invoke-direct {p0, v0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->recordExamples(Landroid/os/Bundle;)V
    invoke-direct {p0}, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->cleanupActivity()V
    const-string v3, "observer_cleanup"
    iget-object v4, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->cleanupState:Ljava/lang/String;
    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    iget-boolean v3, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->negativeControl:Z
    if-eqz v3, :ordinary_failure
    const-string v3, "ave_negative_control"
    const-string v4, "blank_bitmap"
    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    const-string v3, "ave_negative_control_applied"
    iget-boolean v4, p0, Lorg/algebraicvarietyexplorer/idricqualification/InstalledObserver;->negativeApplied:Z
    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V
  :ordinary_failure
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;
    invoke-virtual {v1, v3}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintStream;)V
    const/4 v1, 0
    invoke-virtual {p0, v1, v0}, Landroid/app/Instrumentation;->finish(ILandroid/os/Bundle;)V
    return-void
.end method

