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
import "../../../../../org/allbinary/graphics/form/ItemPaintableFactory" for ItemPaintableFactory

class PreGameLockableFormPaintableFactory is ItemPaintableFactory {
  lockedIndex { _lockedIndex }
  lockedIndex=(value) { _lockedIndex = value }

  initFields_PreGameLockableFormPaintableFactory() {
    _lockedIndex = 0
        
  }
    

    construct new(lockedIndex) {
    super()
    initFields_PreGameLockableFormPaintableFactory()
        _lockedIndex = lockedIndex
    }
    

    getInstanceItemPaintable(paintableForm) {
        return PreGameLockablePaintable.new(paintableForm, _lockedIndex)
    }
}

import "../../../../../org/allbinary/graphics/form/ItemPaintable" for ItemPaintable
import "../../../../../org/allbinary/graphics/form/PaintableForm" for PaintableForm
import "../../../../../org/allbinary/graphics/form/ScrollCurrentSelectionForm" for ScrollCurrentSelectionForm
import "./PreGameLockablePaintable" for PreGameLockablePaintable

