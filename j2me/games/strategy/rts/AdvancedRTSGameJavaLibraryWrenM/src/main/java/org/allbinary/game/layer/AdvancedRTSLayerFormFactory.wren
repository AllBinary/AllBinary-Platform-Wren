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
import "../../../../org/allbinary/game/input/RTSLayerFormFactory" for RTSLayerFormFactory

class AdvancedRTSLayerFormFactory is RTSLayerFormFactory {
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  scrollSelectionForm { _scrollSelectionForm }
  scrollSelectionForm=(value) { _scrollSelectionForm = value }

  initFields_AdvancedRTSLayerFormFactory() {
    _logUtil = null
    _scrollSelectionForm = null
        _logUtil = LogUtil.getInstance()
        
  }
    

    construct new(label, itemArrayFactoryInterface) {
    super()
    initFields_AdvancedRTSLayerFormFactory()
        var scrollSelectionForm = ScrollSelectionForm.getNullScrollSelectionForm()
        var jerror0 = Fiber.new {
            var items = itemArrayFactoryInterface.getItems()
            scrollSelectionForm = RTSScrollSelectionFormFactory.getInstance(label, items)
        }.try()
        if (jerror0 != null) {
            var e = jerror0
            var commonStrings = CommonStrings.getInstance()
            _logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e)
        }
        _scrollSelectionForm = scrollSelectionForm
    }
    

    getInstance(rtsLayer) {
        return _scrollSelectionForm
    }
}

import "../../../../org/allbinary/graphics/form/item/ABCustomItem" for ABCustomItem
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/graphics/form/ScrollSelectionForm" for ScrollSelectionForm
import "../../../../org/allbinary/graphics/form/item/ItemArraySingletonFactoryInterface" for ItemArraySingletonFactoryInterface
import "./RTSScrollSelectionFormFactory" for RTSScrollSelectionFormFactory
import "./RTSLayer" for RTSLayer

