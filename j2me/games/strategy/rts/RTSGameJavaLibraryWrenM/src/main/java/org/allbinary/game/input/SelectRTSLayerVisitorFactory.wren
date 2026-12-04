/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.input

import "../../../../allbinary_java" for JObject, JException, JR

class SelectRTSLayerVisitorFactory is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = SelectRTSLayerVisitorFactory.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initFields_SelectRTSLayerVisitorFactory() {
  }
    

    static getInstance() {
        return SelectRTSLayerVisitorFactory.instance
    }
    

    construct new() {
    super()
    initFields_SelectRTSLayerVisitorFactory()
    }
    

    create(selectedRTSLayersPlayerGameInput) {
        return SelectRTSLayerVisitor.new()
    }
}

import "../../../../org/allbinary/logic/util/visitor/Visitor" for Visitor
import "./SelectRTSLayerVisitorFactoryInterface" for SelectRTSLayerVisitorFactoryInterface
import "./SelectRTSLayerVisitor" for SelectRTSLayerVisitor
import "./SelectedRTSLayersPlayerGameInput" for SelectedRTSLayersPlayerGameInput

