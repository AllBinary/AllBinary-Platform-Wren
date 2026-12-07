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
// package org.allbinary.layer.event

import "../../../../allbinary_java" for JObject, JException, JR
import "../../../../org/allbinary/logic/util/event/AllBinaryEventObject" for AllBinaryEventObject

class LayerManagerEvent is AllBinaryEventObject {
  javaClassName { "org.allbinary.layer.event.LayerManagerEvent" }

  static NULL_EVENT { AllBinaryEventObject.NULL_EVENT }
  static NULL_EVENT=(v) { AllBinaryEventObject.NULL_EVENT = v }
  layerInterface { _layerInterface }
  layerInterface=(value) { _layerInterface = value }
  crud { _crud }
  crud=(value) { _crud = value }

  initZeroes_LayerManagerEvent() {
    _layerInterface = null
    _crud = null
  }
  initFields_LayerManagerEvent() {
        _layerInterface = AllBinaryLayer.NULL_ALLBINARY_LAYER
        
  }
    
    construct new(layerManager, crud) {
    initZeroes_LayerManagerEvent()
        super(layerManager)
        initFields_LayerManagerEvent()
        _crud = crud
    }
    

    getLayerInterface() {
        return _layerInterface
    }
    

    setLayerInterface(layerInterface) {
        _layerInterface = layerInterface
    }
    

    toString() {
        var stringBuffer = StringMaker.new()
        stringBuffer.append("LayerManagerEvent: \n")
        stringBuffer.append("LayerInterface: ")
        stringBuffer.append(JR.objectString(this.getLayerInterface()))
        stringBuffer.append("\nCRUD: ")
        stringBuffer.append(_crud)
        return JR.objectString(stringBuffer)
    }
}

import "../../../../org/allbinary/layer/AllBinaryLayer" for AllBinaryLayer
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker

