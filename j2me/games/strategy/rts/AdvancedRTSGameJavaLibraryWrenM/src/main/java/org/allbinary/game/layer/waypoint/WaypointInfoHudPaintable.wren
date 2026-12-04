/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.layer.waypoint

import "../../../../../allbinary_java" for JObject, JException, JR
import "../../../../../org/allbinary/game/layer/SelectionHudPaintable" for SelectionHudPaintable

class WaypointInfoHudPaintable is SelectionHudPaintable {
  keyvalueDrawString { _keyvalueDrawString }
  keyvalueDrawString=(value) { _keyvalueDrawString = value }
  rtsLayerP { _rtsLayerP }
  rtsLayerP=(value) { _rtsLayerP = value }
  textLine2Y { _textLine2Y }
  textLine2Y=(value) { _textLine2Y = value }

  initFields_WaypointInfoHudPaintable() {
    _keyvalueDrawString = null
    _rtsLayerP = null
    _textLine2Y = 0
        
        _rtsLayerP = NullPathFindingLayer.NULL_PATH_FINDING_LAYER
        _textLine2Y = 0
  }
    

    construct new() {
    super()
    initFields_WaypointInfoHudPaintable()
        _keyvalueDrawString = KeyValueDrawString.new("Owner: ", this.textX)
    }
    

    updateMeasurement(graphics) {
        super.updateMeasurement(graphics)
        var font = graphics.getFont()
        _textLine2Y = ((this.y + font.getHeight()))
    }
    

    updateSelectionInfo() {
        var rtsLayer = _rtsLayerP
        this.setName(rtsLayer.getName())
        this.setAnimationInterface(rtsLayer.getVerticleBuildAnimationInterface())
        _keyvalueDrawString.update(rtsLayer.getParentLayer().getName())
    }
    

    setRtsLayer(rtsLayer) {
        _rtsLayerP = rtsLayer
    }
    

    getRtsLayer() {
        return _rtsLayerP
    }
    

    paint(graphics) {
        super.paint(graphics)
        _keyvalueDrawString.paint(graphics, _textLine2Y)
        this.getAnimationInterface().paintXY(graphics, this.imageX, this.y)
    }
}

import "../../../../../javax/microedition/lcdui/Font" for Font
import "../../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../../org/allbinary/game/layer/NullPathFindingLayer" for NullPathFindingLayer
import "../../../../../org/allbinary/game/layer/PathFindingLayerInterface" for PathFindingLayerInterface
import "../../../../../org/allbinary/game/layer/RTSLayer" for RTSLayer
import "../../../../../org/allbinary/graphics/draw/KeyValueDrawString" for KeyValueDrawString

