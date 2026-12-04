/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas

import "../../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../../org/allbinary/graphics/form/LockablePaintable" for LockablePaintable

class PreGameLockablePaintable is LockablePaintable {
  halfWidth { _halfWidth }
  halfWidth=(value) { _halfWidth = value }
  paintableForm { _paintableForm }
  paintableForm=(value) { _paintableForm = value }

  initFields_PreGameLockablePaintable() {
    _halfWidth = 0
    _paintableForm = null
        
        
  }
    

    construct new(paintableForm, lockedIndex) {
        super(lockedIndex)
        initFields_PreGameLockablePaintable()
        _paintableForm = paintableForm
        _halfWidth = (GameFeatureImageCacheFactory.getInstance().getWithKey(LockedResources.getInstance().LOCKED_DEMO_GAME_FEATURE_RESOURCE).getWidth() / 2)
    }
    

    paint(graphics, currentIndex, x, y) {
        if ((LockedUtil.getInstance().isLocked() && (this.getPaintableForm().getSelectedIndex() >= this.getLockedIndex()))) {
            this.getAnimation().paintXY(graphics, (this.getPaintableForm().getDx() - _halfWidth), (this.getPaintableForm().getDy() + 34))
        }
    }
    

    getPaintableForm() {
        return _paintableForm
    }
}

import "../../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../../org/allbinary/image/GameFeatureImageCacheFactory" for GameFeatureImageCacheFactory
import "../../../../../org/allbinary/logic/system/security/licensing/LockedResources" for LockedResources
import "../../../../../org/allbinary/logic/system/security/licensing/LockedUtil" for LockedUtil
import "../../../../../org/allbinary/graphics/form/ScrollCurrentSelectionForm" for ScrollCurrentSelectionForm

