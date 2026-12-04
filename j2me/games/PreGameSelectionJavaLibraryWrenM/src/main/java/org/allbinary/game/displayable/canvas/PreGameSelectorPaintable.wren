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

import "../../../../../allbinary_java" for JObject, JException, JR
import "../../../../../org/allbinary/graphics/paint/InitUpdatePaintable" for InitUpdatePaintable

class PreGameSelectorPaintable is InitUpdatePaintable {
  title { _title }
  title=(value) { _title = value }
  canvasDrawLineString { _canvasDrawLineString }
  canvasDrawLineString=(value) { _canvasDrawLineString = value }
  preGameScrollSelectionForm { _preGameScrollSelectionForm }
  preGameScrollSelectionForm=(value) { _preGameScrollSelectionForm = value }

  initFields_PreGameSelectorPaintable() {
    _title = null
    _canvasDrawLineString = null
    _preGameScrollSelectionForm = null
        
        
        
  }
    

    construct new(title, preGameScrollSelectionForm) {
    super()
    initFields_PreGameSelectorPaintable()
        _title = title
        var displayInfo = DisplayInfoSingleton.getInstance()
        _canvasDrawLineString = CanvasDrawLineString.new(displayInfo.getLastHalfWidth(), 0)
        _preGameScrollSelectionForm = preGameScrollSelectionForm
    }
    

    update() {
        var displayInfo = DisplayInfoSingleton.getInstance()
        _canvasDrawLineString = CanvasDrawLineString.new(displayInfo.getLastHalfWidth(), 0)
    }
    

    paint(graphics) {
        graphics.setColor(BasicColorFactory.getInstance().WHITE.intValue())
        _canvasDrawLineString.paint(graphics, _title, 0)
        this.getPreGameSelectionForm().paint(graphics)
    }
    

    getPreGameSelectionForm() {
        return _preGameScrollSelectionForm
    }
}

import "../../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" for DisplayInfoSingleton
import "../../../../../org/allbinary/graphics/draw/CanvasDrawLineString" for CanvasDrawLineString
import "./PreGameScrollSelectionForm" for PreGameScrollSelectionForm

