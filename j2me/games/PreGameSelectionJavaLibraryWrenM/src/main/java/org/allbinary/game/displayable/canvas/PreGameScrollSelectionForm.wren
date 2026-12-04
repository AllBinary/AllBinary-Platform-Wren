/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.game.displayable.canvas

import "../../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../../org/allbinary/graphics/form/ScrollCurrentSelectionForm" for ScrollCurrentSelectionForm

class PreGameScrollSelectionForm is ScrollCurrentSelectionForm {

  initFields_PreGameScrollSelectionForm() {
  }
    

    construct new(title, items, formPaintableFactory, backgroundBasicColor, foregroundBasicColor) {
        super(title, items, formPaintableFactory, 0, 3, false, backgroundBasicColor, foregroundBasicColor)
    }
    

    init(rectangle) {
        super.init(rectangle, FormTypeFactory.getInstance().TEMP_HORIZONTAL_FORM)
    }
}

import "../../../../../org/allbinary/graphics/form/item/ABCustomItem" for ABCustomItem
import "../../../../../org/allbinary/graphics/Rectangle" for Rectangle
import "../../../../../org/allbinary/graphics/color/BasicColor" for BasicColor
import "../../../../../org/allbinary/graphics/form/FormTypeFactory" for FormTypeFactory
import "../../../../../org/allbinary/graphics/form/ItemPaintableFactory" for ItemPaintableFactory

