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
// package org.allbinary.media.graphics.geography.pathfinding

import "../../../../../../allbinary_java" for JObject, JException, JR, Exception

class PathFindingNode is JObject {
  parent { _parent }
  parent=(value) { _parent = value }
  geographicMapCellPosition { _geographicMapCellPosition }
  geographicMapCellPosition=(value) { _geographicMapCellPosition = value }

  initFields_PathFindingNode() {
    _parent = null
    _geographicMapCellPosition = null
        _parent = NullUtil.getInstance().NULL_OBJECT
        _geographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  }
    

    construct new(parent, geographicMapCellPosition) {
    super()
    initFields_PathFindingNode()
        _parent = parent
        this.setGeographicMapCellPositionP(geographicMapCellPosition)
        if ((_geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            Fiber.abort(JR.exception("Exception", "No GeographicMapCellPosition"))
        }
    }
    

    getParentP() {
        return _parent
    }
    

    setGeographicMapCellPositionP(geographicMapCellPosition) {
        _geographicMapCellPosition = geographicMapCellPosition
    }
    

    toString() {
        var stringBuffer = StringMaker.new()
        stringBuffer.append(JR.className(this))
        stringBuffer.append(CommonLabels.getInstance().COLON_SEP)
        stringBuffer.append(" Path: ")
        stringBuffer.append(_geographicMapCellPosition.toString())
        var pathFindingNode = this.getParentP()
        while ((pathFindingNode != null)) {
            stringBuffer.append(pathFindingNode.geographicMapCellPosition.toString())
            stringBuffer.append(CommonSeps.getInstance().SPACE)
            pathFindingNode = pathFindingNode.getParentP()
        }
        return stringBuffer.toString()
    }
}

import "../../../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" for SimpleGeographicMapCellPositionFactory
import "../../../../../../org/allbinary/string/CommonLabels" for CommonLabels

