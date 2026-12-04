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
// package org.allbinary.game.layer.geological.resources

import "../../../../../../allbinary_java" for JObject, JException, JR
import "../../../../../../org/allbinary/game/layer/waypoint/WaypointInfoHudPaintable" for WaypointInfoHudPaintable

class GeologicalResourceInfoHudPaintable is WaypointInfoHudPaintable {
    static RESOURCES { "Resources: " }
  keyvalueDrawString { _keyvalueDrawString }
  keyvalueDrawString=(value) { _keyvalueDrawString = value }
  fontHeight { _fontHeight }
  fontHeight=(value) { _fontHeight = value }

  initFields_GeologicalResourceInfoHudPaintable() {
    _keyvalueDrawString = null
    _fontHeight = 0
        
        _fontHeight = 0
  }
    

    construct new() {
    super()
    initFields_GeologicalResourceInfoHudPaintable()
        _keyvalueDrawString = KeyValueDrawCharArray.new(GeologicalResourceInfoHudPaintable.RESOURCES, this.textX)
    }
    

    updateMeasurement(graphics) {
        super.updateMeasurement(graphics)
        var font = graphics.getFont()
        _fontHeight = ((2 * font.getHeight()))
    }
    

    updateSelectionInfo() {
        super.updateSelectionInfo()
        var rtsLayer = this.rtsLayerP
        var list = rtsLayer.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList()
        var total = 0
        if (true) {
            var index = list.size()
            var jfirst = true
            while (true) {
                jfirst = false
                if (!((Fn.new {
index = JR.i32(index - 1)
return index
}.call() >= 0))) break
            var geographicMapCellPosition = list.get(index)
            total = JR.i32(total + geographicMapCellPosition.getGeologicalResource().getTotal())
            }
        }
        _keyvalueDrawString.update(this.getPrimitiveLongUtil().getCharArray(total), this.getPrimitiveLongUtil().getCurrentTotalDigits())
    }
    

    paint(graphics) {
        super.paint(graphics)
        _keyvalueDrawString.paint(graphics, ((this.y + _fontHeight)))
    }
}

import "../../../../../../javax/microedition/lcdui/Font" for Font
import "../../../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../../../org/allbinary/game/layer/RTSLayer" for RTSLayer
import "../../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../../org/allbinary/graphics/draw/KeyValueDrawCharArray" for KeyValueDrawCharArray
import "./GeologicalGeographicMapCellPosition" for GeologicalGeographicMapCellPosition

