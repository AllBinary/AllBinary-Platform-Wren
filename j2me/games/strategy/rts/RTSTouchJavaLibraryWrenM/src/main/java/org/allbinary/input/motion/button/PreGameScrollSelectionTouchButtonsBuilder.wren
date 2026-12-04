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
import "./BaseTouchInput" for BaseTouchInput

class PreGameScrollSelectionTouchButtonsBuilder is BaseTouchInput {
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }

  initFields_PreGameScrollSelectionTouchButtonsBuilder() {
    _logUtil = null
        _logUtil = LogUtil.getInstance()
  }

  construct new() {
    super()
    initFields_PreGameScrollSelectionTouchButtonsBuilder()
  }
    

    getList() {
        var jerror0 = Fiber.new {
            _logUtil.putF(this.commonStrings.START, this, this.commonStrings.GET_LIST)
            var list = BasicArrayListD.new()
            var touchButtonLocationHelper = TouchButtonLocationHelper.new()
            var commonButtons = CommonButtons.getInstance()
            var basicTouchButtonCellPositionFactory = BasicTouchButtonCellPositionFactory.new()
            var LEFT = TouchButton.createButton(BasicTouchInputFactory.getInstance().LEFT, TouchButtonStrafeLeftResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf())
            var RIGHT = TouchButton.createButton(BasicTouchInputFactory.getInstance().RIGHT, TouchButtonStrafeRightResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf())
            var START = TouchButton.createButton(BasicTouchInputFactory.getInstance().SPECIAL_BUTTON_FIVE, TouchButtonStartResource.getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf())
            list.add(LEFT)
            list.add(RIGHT)
            list.add(START)
            return list
        }.try()
        if (jerror0 != null) {
            var e = jerror0
            _logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_LIST, e)
            return BasicArrayListUtil.getInstance().getImmutableInstance()
        }
    }
}

import "../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../../org/allbinary/util/BasicArrayListUtil" for BasicArrayListUtil
import "../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "./TouchButtonLocationHelper" for TouchButtonLocationHelper
import "./CommonButtons" for CommonButtons
import "./BasicTouchButtonCellPositionFactory" for BasicTouchButtonCellPositionFactory
import "./TouchButton" for TouchButton
import "./BasicTouchInputFactory" for BasicTouchInputFactory
import "./TouchButtonStrafeLeftResource" for TouchButtonStrafeLeftResource
import "./TouchButtonStrafeRightResource" for TouchButtonStrafeRightResource
import "./TouchButtonStartResource" for TouchButtonStartResource

