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
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR

class PlayerOwnedRTSLayers is JObject {
  rtsLayerList { _rtsLayerList }
  rtsLayerList=(value) { _rtsLayerList = value }

  initFields_PlayerOwnedRTSLayers() {
    _rtsLayerList = null
        _rtsLayerList = BasicArrayListD.new()
  }

  construct new() {
    super()
    initFields_PlayerOwnedRTSLayers()
  }
    

    toString() {
        var stringBuffer = StringMaker.new()
        stringBuffer.append("All: ")
        stringBuffer.appendint(_rtsLayerList.size())
        return stringBuffer.toString()
    }
}

import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD

