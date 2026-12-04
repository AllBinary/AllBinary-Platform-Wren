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
// package org.allbinary.game.layer.capital.event

import "../../../../../../allbinary_java" for JObject, JException, JR

class CapitalEventHandlerFactory is JObject {
    static capitalEventHandlerArray {
    jclinit()
    if (__capitalEventHandlerArray_set == null) {
      __capitalEventHandlerArray_set = true
      __capitalEventHandlerArray = List.filled(10, null)
    }
    return __capitalEventHandlerArray
  }
  static capitalEventHandlerArray=(value) {
    jclinit()
    __capitalEventHandlerArray_set = true
    __capitalEventHandlerArray = value
  }

  initFields_CapitalEventHandlerFactory() {
  }

  construct new() {
    super()
    initFields_CapitalEventHandlerFactory()
  }
    

    static jclinit() {
    if (__jclinit != null) return
    __jclinit = true
    staticInitializer()
  }

    static staticInitializer() {
        if (true) {
            var index = JR.i32(CapitalEventHandlerFactory.capitalEventHandlerArray.count - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            CapitalEventHandlerFactory.capitalEventHandlerArray[index] = CapitalEventHandler.new()
            }
        }
    }
    

    static getInstance(groupInterface) {
        var groupId = JR.i32(groupInterface.getGroupId())
        return CapitalEventHandlerFactory.capitalEventHandlerArray[groupId]
    }
    

    static removeAll() {
        if (true) {
            var index = JR.i32(CapitalEventHandlerFactory.capitalEventHandlerArray.count - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            CapitalEventHandlerFactory.capitalEventHandlerArray[index].removeAllListeners()
            }
        }
    }
}

import "../../../../../../org/allbinary/game/identification/Group" for Group
import "./CapitalEventHandler" for CapitalEventHandler

