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

class GeographicMapDirectionUtil is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GeographicMapDirectionUtil.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  MESSAGE { _MESSAGE }
  MESSAGE=(value) { _MESSAGE = value }
  ERROR { _ERROR }
  ERROR=(value) { _ERROR = value }
  EQUAL { _EQUAL }
  EQUAL=(value) { _EQUAL = value }

  initFields_GeographicMapDirectionUtil() {
    _MESSAGE = null
    _ERROR = null
    _EQUAL = null
        _MESSAGE = "Cell Position should have been cached!!!"
        _ERROR = "Error: "
        _EQUAL = " == "
  }
    

    static getInstance() {
        return GeographicMapDirectionUtil.instance
    }
    

    construct new() {
    super()
    initFields_GeographicMapDirectionUtil()
    }
    

    getDirectionFromCellPositionToAdjacentCellPosition(fromGeographicMapCellPosition, toGeographicMapCellPosition) {
        var fromColumn = fromGeographicMapCellPosition.getColumn()
        var fromRow = fromGeographicMapCellPosition.getRow()
        var goColumn = toGeographicMapCellPosition.getColumn()
        var goRow = toGeographicMapCellPosition.getRow()
        var directionFactory = DirectionFactory.getInstance()
        if ((JR.i32(fromColumn - 1) == goColumn)) {
            return directionFactory.LEFT
        } else if ((JR.i32(fromColumn + 1) == goColumn)) {
            return directionFactory.RIGHT
        } else if ((JR.i32(fromRow - 1) == goRow)) {
            return directionFactory.UP
        } else if ((JR.i32(fromRow + 1) == goRow)) {
            return directionFactory.DOWN
        } else if ((fromGeographicMapCellPosition == toGeographicMapCellPosition)) {
            return directionFactory.NO_DIRECTION
        } else if (((fromRow == goRow) && (fromColumn == goColumn))) {
            Fiber.abort(JR.exception("Exception", _MESSAGE))
        }
        return directionFactory.NOT_BORDERED_WITH
    }
    

    getEightDirectionFromCellPositionToAdjacentCellPosition(fromGeographicMapCellPosition, toGeographicMapCellPosition) {
        var fromColumn = fromGeographicMapCellPosition.getColumn()
        var fromRow = fromGeographicMapCellPosition.getRow()
        var goColumn = toGeographicMapCellPosition.getColumn()
        var goRow = toGeographicMapCellPosition.getRow()
        var directionFactory = DirectionFactory.getInstance()
        if ((fromRow == goRow)) {
            if ((JR.i32(fromColumn - 1) == goColumn)) {
                return directionFactory.LEFT
            } else if ((JR.i32(fromColumn + 1) == goColumn)) {
                return directionFactory.RIGHT
            }
        } else if ((JR.i32(fromRow - 1) == goRow)) {
            if ((fromColumn == goColumn)) {
                return directionFactory.UP
            }
            if ((JR.i32(fromColumn - 1) == goColumn)) {
                return directionFactory.UP_LEFT
            } else if ((JR.i32(fromColumn + 1) == goColumn)) {
                return directionFactory.UP_RIGHT
            }
        } else if ((JR.i32(fromRow + 1) == goRow)) {
            if ((fromColumn == goColumn)) {
                return directionFactory.DOWN
            }
            if ((JR.i32(fromColumn - 1) == goColumn)) {
                return directionFactory.DOWN_LEFT
            } else if ((JR.i32(fromColumn + 1) == goColumn)) {
                return directionFactory.DOWN_RIGHT
            }
        } else if ((fromGeographicMapCellPosition == toGeographicMapCellPosition)) {
            return directionFactory.NO_DIRECTION
        } else if (((fromRow == goRow) && (fromColumn == goColumn))) {
            Fiber.abort(JR.exception("Exception", _MESSAGE))
        }
        return directionFactory.NOT_BORDERED_WITH
    }
    

    getDirectionFromCellPositionToCellPosition(fromGeographicMapCellPosition, toGeographicMapCellPosition) {
        var fromColumn = fromGeographicMapCellPosition.getColumn()
        var fromRow = fromGeographicMapCellPosition.getRow()
        var goColumn = toGeographicMapCellPosition.getColumn()
        var goRow = toGeographicMapCellPosition.getRow()
        var directionFactory = DirectionFactory.getInstance()
        if ((fromColumn > goColumn)) {
            return directionFactory.LEFT
        } else if ((fromColumn < goColumn)) {
            return directionFactory.RIGHT
        } else if ((fromRow > goRow)) {
            return directionFactory.UP
        } else if ((fromRow < goRow)) {
            return directionFactory.DOWN
        }
        var stringMaker = StringMaker.new()
        var string = stringMaker.append(CellPosition.toStringCellPosition(fromGeographicMapCellPosition)).append(" == ").append(CellPosition.toStringCellPosition(toGeographicMapCellPosition)).toString()
        stringMaker.delete(0, stringMaker.length())
        Fiber.abort(JR.exception("Exception", stringMaker.append("Error: ").append(string).toString()))
    }
    

    getEightDirectionFromCellPositionToCellPosition(fromGeographicMapCellPosition, toGeographicMapCellPosition) {
        var fromColumn = fromGeographicMapCellPosition.getColumn()
        var fromRow = fromGeographicMapCellPosition.getRow()
        var goColumn = toGeographicMapCellPosition.getColumn()
        var goRow = toGeographicMapCellPosition.getRow()
        var directionFactory = DirectionFactory.getInstance()
        if ((fromGeographicMapCellPosition == toGeographicMapCellPosition)) {
            return directionFactory.NO_DIRECTION
        } else if ((fromRow == goRow)) {
            if ((fromColumn > goColumn)) {
                return directionFactory.LEFT
            } else if ((fromColumn < goColumn)) {
                return directionFactory.RIGHT
            }
        } else if ((fromRow > goRow)) {
            if ((fromColumn > goColumn)) {
                return directionFactory.UP_LEFT
            } else if ((fromColumn < goColumn)) {
                return directionFactory.UP_RIGHT
            } else if ((fromColumn == goColumn)) {
                return directionFactory.UP
            }
        } else if ((fromRow < goRow)) {
            if ((fromColumn > goColumn)) {
                return directionFactory.DOWN_LEFT
            } else if ((fromColumn < goColumn)) {
                return directionFactory.DOWN_RIGHT
            } else if ((fromColumn == goColumn)) {
                return directionFactory.DOWN
            }
        }
        var stringBuffer = StringMaker.new()
        stringBuffer.append(_ERROR)
        stringBuffer.append(CellPosition.toStringCellPosition(fromGeographicMapCellPosition))
        stringBuffer.append(_EQUAL)
        stringBuffer.append(CellPosition.toStringCellPosition(toGeographicMapCellPosition))
        Fiber.abort(JR.exception("Exception", stringBuffer.toString()))
    }
}

import "../../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../../org/allbinary/direction/Direction" for Direction
import "../../../../../../org/allbinary/direction/DirectionFactory" for DirectionFactory
import "../../../../../../org/allbinary/graphics/CellPosition" for CellPosition
import "./GeographicMapCellPosition" for GeographicMapCellPosition

