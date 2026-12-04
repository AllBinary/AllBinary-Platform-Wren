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
// package org.allbinary.media.graphics.geography.map.topview

import "../../../../../../../allbinary_java" for JObject, JException, JR

class BasicTopViewGeographicMapCellType is JObject {
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  name { _name }
  name=(value) { _name = value }
  cost { _cost }
  cost=(value) { _cost = value }
  types { _types }
  types=(value) { _types = value }

  initFields_BasicTopViewGeographicMapCellType() {
    _logUtil = null
    _name = null
    _cost = 0
    _types = null
        _logUtil = LogUtil.getInstance()
        
        
        
  }
    

    static createType(name, type, cost) {
        var types = BasicArrayListS.new(1)
        types.add(type)
        return BasicTopViewGeographicMapCellType.new(name, types, cost)
    }
    

    construct new(name, types, cost) {
    super()
    initFields_BasicTopViewGeographicMapCellType()
        var size = types.size()
        var typeArray = List.filled(size, 0)
        var typeAsInteger = null
        var type = 0
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            typeAsInteger = (types.get(index))
            type = typeAsInteger.intValue()
            if ((GeographicMapCellTypeFactory.getInstance().getGeographicMapCellTypeArray()[type] == null)) {
                RaceTrackGeographicMapCellType.new(name, type, cost, 0)
            } else {
            }
            typeArray[index] = type
            }
        }
        _name = name
        _cost = cost
        _types = typeArray
    }
    

    isType(type) {
        return this.hasType(type.getType())
    }
    

    hasType(type) {
        var size = _types.count
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            if ((_types[index] == type)) {
                return true
            }
            }
        }
        return false
    }
    

    getTypes() {
        return _types
    }
    

    toString() {
        var stringMaker = StringMaker.new()
        var size = _types.count
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            stringMaker.appendint(_types[index]).append(CommonSeps.getInstance().COMMA)
            }
        }
        return stringMaker.toString()
    }
}

import "../../../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellType" for GeographicMapCellType
import "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory" for GeographicMapCellTypeFactory
import "../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellType" for RaceTrackGeographicMapCellType
import "../../../../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../../../org/allbinary/util/BasicArrayListS" for BasicArrayListS
import "../../../../../../../java/lang/Integer" for Integer

