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
// package org.allbinary.game.layer.geological.resources

import "../../../../../../allbinary_java" for JObject, JException, JR

class GeologicalResource is JObject {
  total { _total }
  total=(value) { _total = value }
  initTotal { _initTotal }
  initTotal=(value) { _initTotal = value }

  initFields_GeologicalResource() {
    _total = 0
    _initTotal = 0
        _total = 0
        
  }
    

    construct new(initTotal) {
    super()
    initFields_GeologicalResource()
        _initTotal = initTotal
        this.init()
    }
    

    init() {
        this.setTotal(_initTotal)
    }
    

    add(value) {
        var max = Integer.MAX_VALUE
        if ((JR.i32(this.getTotal() + value) > max)) {
            this.setTotal(max)
        } else {
            this.setTotal(JR.i32(this.getTotal() + value))
        }
    }
    

    remove(value) {
        if ((JR.i32(this.getTotal() - value) < 0)) {
            this.setTotal(0)
        } else {
            this.setTotal(JR.i32(this.getTotal() - value))
        }
    }
    

    getTotal() {
        return _total
    }
    

    setTotal(total) {
        _total = total
    }
}

import "../../../../../../java/lang/Integer" for Integer

