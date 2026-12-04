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

import "../../../../../allbinary_java" for JObject, JException, JR, Exception
import "./TouchButtonsListBuilder" for TouchButtonsListBuilder

class EndLevelTouchButtonsBuilder is TouchButtonsListBuilder {
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }

  initFields_EndLevelTouchButtonsBuilder() {
    _logUtil = null
        _logUtil = LogUtil.getInstance()
  }

  construct new() {
    super()
    initFields_EndLevelTouchButtonsBuilder()
  }
    

    getList() {
        var jerror0 = Fiber.new {
            _logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
            var list = BasicArrayListD.new()
            list.addAllList(BasicTouchButtonsBuilder.new().getList())
            list.addAllList(BuildingScrollTouchButtonsBuilder.new().getList())
            list.addAllList(UpgradeDowngradeTouchButtonsBuilder.new().getList())
            this.addList(list)
            return list
        }.try()
        if (jerror0 != null) {
            var e = jerror0
            _logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
            return BasicArrayListUtil.getInstance().getImmutableInstance()
        }
    }
}

import "../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../../org/allbinary/util/BasicArrayListUtil" for BasicArrayListUtil
import "../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "./BasicTouchButtonsBuilder" for BasicTouchButtonsBuilder
import "./BuildingScrollTouchButtonsBuilder" for BuildingScrollTouchButtonsBuilder
import "./UpgradeDowngradeTouchButtonsBuilder" for UpgradeDowngradeTouchButtonsBuilder

