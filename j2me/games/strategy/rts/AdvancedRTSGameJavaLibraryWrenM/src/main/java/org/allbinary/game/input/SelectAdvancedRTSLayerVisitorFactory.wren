/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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

class SelectAdvancedRTSLayerVisitorFactory is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = SelectAdvancedRTSLayerVisitorFactory.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initFields_SelectAdvancedRTSLayerVisitorFactory() {
  }
    

    static getInstance() {
        return SelectAdvancedRTSLayerVisitorFactory.instance
    }
    

    construct new() {
    super()
    initFields_SelectAdvancedRTSLayerVisitorFactory()
    }
    

    create(selectedRTSLayersPlayerGameInput) {
        return SelectAdvancedRTSLayerVisitor.new(selectedRTSLayersPlayerGameInput)
    }
}

import "../../../../org/allbinary/logic/util/visitor/Visitor" for Visitor
import "./SelectRTSLayerVisitorFactoryInterface" for SelectRTSLayerVisitorFactoryInterface
import "./SelectAdvancedRTSLayerVisitor" for SelectAdvancedRTSLayerVisitor
import "./SelectedRTSLayersPlayerGameInput" for SelectedRTSLayersPlayerGameInput

