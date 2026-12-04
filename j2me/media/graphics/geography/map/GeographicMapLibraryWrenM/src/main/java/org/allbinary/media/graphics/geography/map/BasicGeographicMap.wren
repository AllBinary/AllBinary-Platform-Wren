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
// package org.allbinary.media.graphics.geography.map

import "../../../../../../allbinary_java" for JObject, JException, JR, Exception
import "./SimpleGeographicMap" for SimpleGeographicMap

class BasicGeographicMap is SimpleGeographicMap {
    static NULL_BASIC_GEOGRAPHIC_MAP_ARRAY {
    if (__NULL_BASIC_GEOGRAPHIC_MAP_ARRAY_set == null) {
      __NULL_BASIC_GEOGRAPHIC_MAP_ARRAY_set = true
      __NULL_BASIC_GEOGRAPHIC_MAP_ARRAY = List.filled(0, null)
    }
    return __NULL_BASIC_GEOGRAPHIC_MAP_ARRAY
  }
  static NULL_BASIC_GEOGRAPHIC_MAP_ARRAY=(value) {
    __NULL_BASIC_GEOGRAPHIC_MAP_ARRAY_set = true
    __NULL_BASIC_GEOGRAPHIC_MAP_ARRAY = value
  }
  mathUtil { _mathUtil }
  mathUtil=(value) { _mathUtil = value }
  geographicMapCellPositionFactory { _geographicMapCellPositionFactory }
  geographicMapCellPositionFactory=(value) { _geographicMapCellPositionFactory = value }
  geographicMapCellPositionFactoryInterface { _geographicMapCellPositionFactoryInterface }
  geographicMapCellPositionFactoryInterface=(value) { _geographicMapCellPositionFactoryInterface = value }
  geographicMapCellTypeFactory { _geographicMapCellTypeFactory }
  geographicMapCellTypeFactory=(value) { _geographicMapCellTypeFactory = value }

  initFields_BasicGeographicMap() {
    _mathUtil = null
    _geographicMapCellPositionFactory = null
    _geographicMapCellPositionFactoryInterface = null
    _geographicMapCellTypeFactory = null
        _mathUtil = MathUtil.getInstance()
        
        
        
  }
    

    construct new(id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor, geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory) {
        super(id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor)
        initFields_BasicGeographicMap()
        _geographicMapCellPositionFactoryInterface = geographicMapCellPositionFactoryInterface
        _geographicMapCellPositionFactory = geographicMapCellPositionBaseFactory.getInstance(this)
        _geographicMapCellTypeFactory = geographicMapCellTypeFactory
    }
    

    getCellPosition(direction, oldGeographicMapCellPosition) {
        var jswitch0 = direction
        if (jswitch0 == 0) {
                return _geographicMapCellPositionFactory.getAt((oldGeographicMapCellPosition.getColumn() - 1), oldGeographicMapCellPosition.getRow())
        } else if (jswitch0 == 1) {
                return _geographicMapCellPositionFactory.getAt((oldGeographicMapCellPosition.getColumn() + 1), oldGeographicMapCellPosition.getRow())
        } else if (jswitch0 == 2) {
                return _geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn(), (oldGeographicMapCellPosition.getRow() - 1))
        } else if (jswitch0 == 3) {
                return _geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn(), (oldGeographicMapCellPosition.getRow() + 1))
        } else {
                Fiber.abort(JR.exception("Exception", "Only Four Directions"))
        }
    }
    

    getCellPositionNoThrow(direction, oldGeographicMapCellPosition) {
        var jswitch1 = direction
        if (jswitch1 == 0) {
                if (((oldGeographicMapCellPosition.getColumn() - 1) >= 0)) {
                    return _geographicMapCellPositionFactory.getAt((oldGeographicMapCellPosition.getColumn() - 1), oldGeographicMapCellPosition.getRow())
                } else {
                    return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
                }
        } else if (jswitch1 == 1) {
                if (((oldGeographicMapCellPosition.getColumn() + 1) < this.getAllBinaryTiledLayer().getColumns())) {
                    return _geographicMapCellPositionFactory.getAt((oldGeographicMapCellPosition.getColumn() + 1), oldGeographicMapCellPosition.getRow())
                } else {
                    return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
                }
        } else if (jswitch1 == 2) {
                if (((oldGeographicMapCellPosition.getRow() - 1) >= 0)) {
                    return _geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn(), (oldGeographicMapCellPosition.getRow() - 1))
                } else {
                    return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
                }
        } else if (jswitch1 == 3) {
                if (((oldGeographicMapCellPosition.getRow() + 1) < this.getAllBinaryTiledLayer().getRows())) {
                    return _geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn(), (oldGeographicMapCellPosition.getRow() + 1))
                } else {
                    return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
                }
        } else {
                return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        }
    }
    

    isOfFourDirections(oldGeographicMapCellPosition, newGeographicMapCellPosition) {
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < 4))) break
            if ((newGeographicMapCellPosition == this.getCellPositionNoThrow(index, oldGeographicMapCellPosition))) {
                return true
            }
            }
        }
        return false
    }
    

    getCellPositionAtXY(x, y) {
        var allBinaryTiledLayer = this.getAllBinaryTiledLayer()
        var i_column = _mathUtil.abs((x / allBinaryTiledLayer.getCellHeight()))
        var i_row = _mathUtil.abs((y / allBinaryTiledLayer.getCellWidth()))
        return _geographicMapCellPositionFactory.getAt(i_column, i_row)
    }
    

    getCellPositionAtXYNoThrow(x, y) {
        var allBinaryTiledLayer = this.getAllBinaryTiledLayer()
        var i_column = _mathUtil.abs((x / allBinaryTiledLayer.getCellHeight()))
        var i_row = _mathUtil.abs((y / allBinaryTiledLayer.getCellWidth()))
        if (((allBinaryTiledLayer.getColumns() > i_column) && (allBinaryTiledLayer.getRows() > i_row))) {
            var jerror0 = Fiber.new {
                return _geographicMapCellPositionFactory.getAt(i_column, i_row)
            }.try()
            if (jerror0 != null) {
                var e = jerror0
                return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
            }
        } else {
            return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        }
    }
    

    isOnMap(geographicMapCellPosition) {
        var allBinaryTiledLayer = this.getAllBinaryTiledLayer()
        var i_column = geographicMapCellPosition.getColumn()
        var i_row = geographicMapCellPosition.getRow()
        if (((allBinaryTiledLayer.getColumns() > i_column) && (allBinaryTiledLayer.getRows() > i_row))) {
            return true
        } else {
            return false
        }
    }
    

    getCellPositionAtNoThrow(x, y, x2, y2, geographicMapCellPositionList) {
        geographicMapCellPositionList.clear()
        var allBinaryTiledLayer = this.getAllBinaryTiledLayer()
        var i_columnMin = _mathUtil.abs((x / allBinaryTiledLayer.getCellHeight()))
        var i_rowMin = _mathUtil.abs((y / allBinaryTiledLayer.getCellWidth()))
        var i_columnMax = (_mathUtil.abs((x2 / allBinaryTiledLayer.getCellHeight())) + 1)
        var i_rowMax = (_mathUtil.abs((y2 / allBinaryTiledLayer.getCellWidth())) + 1)
        if (true) {
            var columnIndex = i_columnMin
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    columnIndex = JR.i32(columnIndex + 1)
                }
                jfirst = false
                if (!((columnIndex < i_columnMax))) break
            if (true) {
                var rowIndex = i_rowMin
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        rowIndex = JR.i32(rowIndex + 1)
                    }
                    jfirst = false
                    if (!((rowIndex < i_rowMax))) break
                if (((allBinaryTiledLayer.getColumns() > columnIndex) && (allBinaryTiledLayer.getRows() > rowIndex))) {
                    geographicMapCellPositionList.add(_geographicMapCellPositionFactory.getAt(columnIndex, rowIndex))
                }
                }
            }
            }
        }
        return geographicMapCellPositionList
    }
    

    getCellPositionsAt(layer, currentCellPositionArray, cellPositionArray) {
        var hasChanged = false
        var size = cellPositionArray.count
        var size2 = cellPositionArray[0].count
        var xPortion = (layer.getXP() / (JR.i32(size - 1)))
        var yPortion = (layer.getYP() / (JR.i32(size - 1)))
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            if (true) {
                var index2 = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index2 = JR.i32(index2 + 1)
                    }
                    jfirst = false
                    if (!((index2 < size2))) break
                var x = JR.i32(xPortion * index)
                var y = JR.i32(yPortion * index)
                cellPositionArray[index][index2] = this.getCellPositionAtXY(x, y)
                if ((currentCellPositionArray[index][index2] != cellPositionArray[index][index2])) {
                    hasChanged = true
                }
                }
            }
            }
        }
        return hasChanged
    }
    

    getCellTypeAtXY(x, y) {
        var cellPosition = this.getCellPositionAtXY(x, y)
        return this.getCellTypeAt(cellPosition)
    }
    

    getGeographicMapCellPositionFactory() {
        return _geographicMapCellPositionFactory
    }
    

    getGeographicMapCellPositionFactoryInterface() {
        return _geographicMapCellPositionFactoryInterface
    }
    

    getGeographicMapCellTypeFactory() {
        return _geographicMapCellTypeFactory
    }
    

    getId() {
        return super.getId()
    }
    

    getName() {
        return super.getName()
    }
    

    reset() {
        super.reset()
    }
    

    getAllBinaryTiledLayer() {
        return super.getAllBinaryTiledLayer()
    }
    

    getCellTypeFromMapCellTypeInt(cellTypeId) {
        return super.getCellTypeFromMapCellTypeInt(cellTypeId)
    }
    

    getCellTypeAt(cellPosition) {
        return super.getCellTypeAt(cellPosition)
    }
    

    getForegroundBasicColor() {
        return super.getForegroundBasicColor()
    }
    

    getBackgroundBasicColor() {
        return super.getBackgroundBasicColor()
    }
}

import "../../../../../../org/allbinary/game/layer/AllBinaryTiledLayer" for AllBinaryTiledLayer
import "../../../../../../org/allbinary/graphics/color/BasicColor" for BasicColor
import "../../../../../../org/allbinary/layer/Layer" for Layer
import "../../../../../../org/allbinary/logic/math/MathUtil" for MathUtil
import "../../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../../java/lang/Integer" for Integer
import "./GeographicMapInterface" for GeographicMapInterface
import "./BasicGeographicMapCellPositionFactory" for BasicGeographicMapCellPositionFactory
import "./GeographicMapCellPositionFactoryInterface" for GeographicMapCellPositionFactoryInterface
import "./GeographicMapCellTypeFactory" for GeographicMapCellTypeFactory
import "./GeographicMapCellPositionBaseFactory" for GeographicMapCellPositionBaseFactory
import "./GeographicMapCellPosition" for GeographicMapCellPosition
import "./SimpleGeographicMapCellPositionFactory" for SimpleGeographicMapCellPositionFactory
import "./GeographicMapCellType" for GeographicMapCellType

