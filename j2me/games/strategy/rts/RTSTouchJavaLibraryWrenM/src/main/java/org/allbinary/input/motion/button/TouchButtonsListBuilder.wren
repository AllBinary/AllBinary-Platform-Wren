/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2007 AllBinary 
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
// package org.allbinary.input.motion.button

import "../../../../../allbinary_java" for JObject, JException, JR
import "./BaseTouchInput" for BaseTouchInput

class TouchButtonsListBuilder is BaseTouchInput {
  baseTouchInputList { _baseTouchInputList }
  baseTouchInputList=(value) { _baseTouchInputList = value }

  initFields_TouchButtonsListBuilder() {
    _baseTouchInputList = null
        _baseTouchInputList = BasicArrayListD.new()
  }

  construct new() {
    super()
    initFields_TouchButtonsListBuilder()
  }
    

    addList(list) {
        var size = _baseTouchInputList.size()
        var baseTouchInput = null
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            baseTouchInput = _baseTouchInputList.get(index)
            list.addAllList(baseTouchInput.getList())
            }
        }
    }
    

    add(baseTouchInput) {
        _baseTouchInputList.add(baseTouchInput)
    }
}

import "../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD

