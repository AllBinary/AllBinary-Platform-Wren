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
import "../../../../org/allbinary/logic/util/visitor/Visitor" for Visitor

class SteeringVisitor is Visitor {
  list { _list }
  list=(value) { _list = value }

  initFields_SteeringVisitor() {
    _list = null
        _list = BasicArrayListD.new()
  }

  construct new() {
    super()
    initFields_SteeringVisitor()
  }
    

    getList() {
        return _list
    }
}

import "../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD

