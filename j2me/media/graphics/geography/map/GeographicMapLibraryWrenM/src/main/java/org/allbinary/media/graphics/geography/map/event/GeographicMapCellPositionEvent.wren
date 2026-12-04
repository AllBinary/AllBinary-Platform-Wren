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
// package org.allbinary.media.graphics.geography.map.event

import "../../../../../../../allbinary_java" for JObject, JException, JR
import "../../../../../../../org/allbinary/logic/util/event/AllBinaryEventObject" for AllBinaryEventObject

class GeographicMapCellPositionEvent is AllBinaryEventObject {
  geographicMapCellPosition { _geographicMapCellPosition }
  geographicMapCellPosition=(value) { _geographicMapCellPosition = value }

  initFields_GeographicMapCellPositionEvent() {
    _geographicMapCellPosition = null
        _geographicMapCellPosition = CellPositionFactory.getInstance().NONE
  }
    

    construct new(anyType, geographicMapCellPosition) {
        super(anyType)
        initFields_GeographicMapCellPositionEvent()
        _geographicMapCellPosition = geographicMapCellPosition
    }
    

    init(anyType) {
        this.setSource(anyType)
    }
    

    setGeographicMapCellPosition(geographicMapCellPosition) {
        _geographicMapCellPosition = geographicMapCellPosition
    }
    

    getGeographicMapCellPosition() {
        return _geographicMapCellPosition
    }
    

    toString() {
        var stringBuffer = StringMaker.new()
        stringBuffer.append("CellPositionEvent: ")
        stringBuffer.append("\nGeographicMapCellPosition: ")
        stringBuffer.append(StringUtil.getInstance().toString(this.getGeographicMapCellPosition()))
        return stringBuffer.toString()
    }
}

import "../../../../../../../org/allbinary/graphics/CellPosition" for CellPosition
import "../../../../../../../org/allbinary/graphics/CellPositionFactory" for CellPositionFactory
import "../../../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition

