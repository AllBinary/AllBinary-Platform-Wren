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
// package org.allbinary.media.graphics.geography.map.platform

import "../../../../../../../allbinary_java" for JObject, JException, JR

class BasicPlatormGeographicMapCellType is JObject {
  types { _types }
  types=(value) { _types = value }

  initFields_BasicPlatormGeographicMapCellType() {
    _types = null
        
  }
    

    static createType(type) {
        var types = BasicArrayListS.new(1)
        types.add(SmallIntegerSingletonFactory.getInstance().getAt(type))
        var basicPlatormGeographicMapCellType = BasicPlatormGeographicMapCellType.new(types)
        return basicPlatormGeographicMapCellType
    }
    

    construct new(types) {
    super()
    initFields_BasicPlatormGeographicMapCellType()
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
            GeographicMapCellType.new(type, 0)
            typeArray[index] = type
            }
        }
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
}

import "../../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellType" for GeographicMapCellType
import "../../../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../../../org/allbinary/util/BasicArrayListS" for BasicArrayListS
import "../../../../../../../java/lang/Integer" for Integer

