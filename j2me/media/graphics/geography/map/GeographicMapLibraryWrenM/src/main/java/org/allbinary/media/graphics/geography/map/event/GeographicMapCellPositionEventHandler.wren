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

import "../../../../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler" for BasicEventHandler

class GeographicMapCellPositionEventHandler is BasicEventHandler {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GeographicMapCellPositionEventHandler.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  list { _list }
  list=(value) { _list = value }

  initFields_GeographicMapCellPositionEventHandler() {
    _list = null
        _list = BasicArrayListD.new()
  }
    

    static getInstance() {
        return GeographicMapCellPositionEventHandler.instance
    }
    

    construct new() {
    super()
    initFields_GeographicMapCellPositionEventHandler()
    }
    

    addListener(miniMapLayer) {
        if (!_list.contains(miniMapLayer)) {
            _list.add(miniMapLayer)
        }
    }
    

    removeAllListeners() {
        _list.clear()
        super.removeAllListeners()
    }
    

    removeListener(eventListenerInterface) {
        _list.remove(eventListenerInterface)
        super.removeListener(eventListenerInterface)
    }
    

    fireEvent(eventObject) {
        if (true) {
            var index = _list.size()
            var jfirst = true
            while (true) {
                jfirst = false
                if (!((Fn.new {
index = JR.i32(index - 1)
return index
}.call() >= 0))) break
            var jerror0 = Fiber.new {
                var miniMapLayer = _list.get(index)
                miniMapLayer.onGeographicMapCellPositionEvent(eventObject)
            }.try()
            if (jerror0 != null) {
                var e = jerror0
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e)
            }
            }
        }
        super.fireEvent(eventObject)
    }
    

    fireRemoveEvent(eventObject) {
        var list = this.eventListenerInterfaceList
        if (true) {
            var index = _list.size()
            var jfirst = true
            while (true) {
                jfirst = false
                if (!((Fn.new {
index = JR.i32(index - 1)
return index
}.call() >= 0))) break
            var jerror1 = Fiber.new {
                var miniMapLayer = _list.get(index)
                miniMapLayer.onRemoveGeographicMapCellPositionEvent(eventObject)
            }.try()
            if (jerror1 != null) {
                var e = jerror1
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e)
            }
            }
        }
        var eventListenerInterface = null
        var geographicMapCellPositionEventListenerInterface = null
        var size = list.size()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            var jerror2 = Fiber.new {
                eventListenerInterface = list.get(index)
                geographicMapCellPositionEventListenerInterface = (eventListenerInterface)
                geographicMapCellPositionEventListenerInterface.onRemoveGeographicMapCellPositionEvent(eventObject)
            }.try()
            if (jerror2 != null) {
                var e = jerror2
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e)
            }
            }
        }
    }
    

    process(eventObject, eventListenerInterface) {
        var geographicMapCellPositionEventListenerInterface = (eventListenerInterface)
        geographicMapCellPositionEventListenerInterface.onGeographicMapCellPositionEvent(eventObject)
    }
}

import "../../../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../../../../org/allbinary/game/layer/geographic/map/MiniMapLayer" for MiniMapLayer
import "../../../../../../../org/allbinary/logic/util/event/AllBinaryEventObject" for AllBinaryEventObject
import "../../../../../../../org/allbinary/logic/util/event/EventListenerInterface" for EventListenerInterface
import "../../../../../../../org/allbinary/logic/util/event/EventStrings" for EventStrings
import "./GeographicMapCellPositionEvent" for GeographicMapCellPositionEvent
import "./GeographicMapCellPositionEventListenerInterface" for GeographicMapCellPositionEventListenerInterface

