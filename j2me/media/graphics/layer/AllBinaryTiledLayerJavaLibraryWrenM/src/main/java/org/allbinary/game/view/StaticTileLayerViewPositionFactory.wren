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
// package org.allbinary.game.view

import "../../../../allbinary_java" for JObject, JException, JR, Exception

class StaticTileLayerViewPositionFactory is JObject {

  initFields_StaticTileLayerViewPositionFactory() {
  }

  construct new() {
    super()
    initFields_StaticTileLayerViewPositionFactory()
  }
    

    getInstance() {
        return StaticTileLayerIntoPositionViewPosition.new()
    }
}

import "../../../../org/allbinary/view/ViewPositionBase" for ViewPositionBase
import "../../../../org/allbinary/view/ViewPositionFactoryInterface" for ViewPositionFactoryInterface
import "./StaticTileLayerIntoPositionViewPosition" for StaticTileLayerIntoPositionViewPosition

