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

import "../../../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition

class GeologicalGeographicMapCellPosition is GeographicMapCellPosition {
  geologicalResource { _geologicalResource }
  geologicalResource=(value) { _geologicalResource = value }

  initFields_GeologicalGeographicMapCellPosition() {
    _geologicalResource = null
        
  }
    

    construct new(column, row, columns, rows, width, height, geologicalResource) {
        super(column, row, columns, rows, width, height)
        initFields_GeologicalGeographicMapCellPosition()
        _geologicalResource = geologicalResource
    }
    

    getGeologicalResource() {
        return _geologicalResource
    }
}

import "./GeologicalResource" for GeologicalResource

