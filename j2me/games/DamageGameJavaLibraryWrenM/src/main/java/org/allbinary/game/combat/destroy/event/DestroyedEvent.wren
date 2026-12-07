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
// package org.allbinary.game.combat.destroy.event

import "../../../../../../allbinary_java" for JObject, JException, JR
import "../../../../../../org/allbinary/logic/util/event/AllBinaryEventObject" for AllBinaryEventObject

class DestroyedEvent is AllBinaryEventObject {
  javaClassName { "org.allbinary.game.combat.destroy.event.DestroyedEvent" }

  static NULL_EVENT { AllBinaryEventObject.NULL_EVENT }
  static NULL_EVENT=(v) { AllBinaryEventObject.NULL_EVENT = v }
  allBinaryGameCanvas { _allBinaryGameCanvas }
  allBinaryGameCanvas=(value) { _allBinaryGameCanvas = value }
  allBinaryLayerInterface { _allBinaryLayerInterface }
  allBinaryLayerInterface=(value) { _allBinaryLayerInterface = value }

  initZeroes_DestroyedEvent() {
    _allBinaryGameCanvas = null
    _allBinaryLayerInterface = null
  }
  initFields_DestroyedEvent() {
        _allBinaryGameCanvas = NullGameCanvas.getInstance()
        _allBinaryLayerInterface = AllBinaryLayer.NULL_ALLBINARY_LAYER
  }
    
    construct new(combatGameCanvas) {
    initZeroes_DestroyedEvent()
        super(DestroyedEventHandler.getInstance())
        initFields_DestroyedEvent()
        this.setAllBinaryGameCanvas(combatGameCanvas)
    }
    

    getAllBinaryGameCanvas() {
        return _allBinaryGameCanvas
    }
    

    getLayerInterface() {
        return _allBinaryLayerInterface
    }
    

    setAllBinaryGameCanvas(allBinaryGameCanvas) {
        _allBinaryGameCanvas = allBinaryGameCanvas
    }
    

    setLayerInterfaceForCircularStaticPool(allBinaryLayerInterface) {
        _allBinaryLayerInterface = allBinaryLayerInterface
    }
    

    toString() {
        var stringBuffer = StringMaker.new()
        stringBuffer.append("DestroyedEvent: \n")
        stringBuffer.append("AllBinaryLayerInterface: ")
        stringBuffer.append(JR.objectString(_allBinaryLayerInterface))
        stringBuffer.append("\nAllBinaryGameCanvas: ")
        stringBuffer.append(StringUtil.getInstance().toString(this.getAllBinaryGameCanvas()))
        return JR.objectString(stringBuffer)
    }
}

import "../../../../../../org/allbinary/game/displayable/canvas/NullGameCanvas" for NullGameCanvas
import "../../../../../../org/allbinary/layer/AllBinaryLayer" for AllBinaryLayer
import "../../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "./DestroyedEventHandler" for DestroyedEventHandler

