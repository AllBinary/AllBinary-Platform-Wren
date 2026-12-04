/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR
import "../../../../org/allbinary/logic/util/event/AllBinaryEventObject" for AllBinaryEventObject

class RTSLayerEvent is AllBinaryEventObject {
  rtsLayer { _rtsLayer }
  rtsLayer=(value) { _rtsLayer = value }

  initFields_RTSLayerEvent() {
    _rtsLayer = null
        _rtsLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYER
  }
    

    construct new(rtsLayer) {
        super(rtsLayer)
        initFields_RTSLayerEvent()
    }
    

    toString() {
        var stringBuffer = StringMaker.new()
        stringBuffer.append("RTSLayerEvent: \n")
        stringBuffer.append("RTSLayer: ")
        stringBuffer.append(this.getRtsLayer().toString())
        return stringBuffer.toString()
    }
    

    getRtsLayer() {
        return _rtsLayer
    }
    

    setRtsLayer(rtsLayer) {
        _rtsLayer = rtsLayer
    }
}

import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "./NullPathFindingLayer" for NullPathFindingLayer
import "./PathFindingLayerInterface" for PathFindingLayerInterface

