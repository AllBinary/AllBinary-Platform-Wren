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
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, Exception

class RTSScrollSelectionFormFactory is JObject {

  initFields_RTSScrollSelectionFormFactory() {
  }

  construct new() {
    super()
    initFields_RTSScrollSelectionFormFactory()
  }
    

    static getInstance(formLabel, items) {
        var basicColorFactory = BasicColorFactory.getInstance()
        var touchButtonLocationHelper = TouchButtonLocationHelper.new()
        var displayInfo = DisplayInfoSingleton.getInstance()
        var menuX = (CommonButtons.getInstance().STANDARD_BUTTON_SIZE + touchButtonLocationHelper.getColumnsRemainderHalf())
        var width = (displayInfo.getLastWidth() - (JR.i32(menuX * 2)))
        var menuRectangle = Rectangle.new(PointFactory.getInstance().createXY(menuX, 16), width, CommonButtons.getInstance().STANDARD_BUTTON_SIZE)
        return MultipleScrollSelectionHorizontalForm.createForm(formLabel, items, menuRectangle, FormTypeFactory.getInstance().HORIZONTAL_FORM, 0, basicColorFactory.BLACK, basicColorFactory.WHITE)
    }
}

import "../../../../org/allbinary/graphics/form/item/ABCustomItem" for ABCustomItem
import "../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../org/allbinary/graphics/Rectangle" for Rectangle
import "../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" for DisplayInfoSingleton
import "../../../../org/allbinary/graphics/form/FormTypeFactory" for FormTypeFactory
import "../../../../org/allbinary/graphics/form/MultipleScrollSelectionHorizontalForm" for MultipleScrollSelectionHorizontalForm
import "../../../../org/allbinary/graphics/form/ScrollSelectionForm" for ScrollSelectionForm
import "../../../../org/allbinary/input/motion/button/CommonButtons" for CommonButtons
import "../../../../org/allbinary/input/motion/button/TouchButtonLocationHelper" for TouchButtonLocationHelper

