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
// package org.allbinary.game.paint

import "../../../../allbinary_java" for JObject, JException, JR
import "../../../../org/allbinary/graphics/paint/Paintable" for Paintable

class ColorFillBasePaintable is Paintable {
  javaClassName { "org.allbinary.game.paint.ColorFillBasePaintable" }

  basicColor { _basicColor }
  basicColor=(value) { _basicColor = value }
  colorP { _colorP }
  colorP=(value) { _colorP = value }

  initZeroes_ColorFillBasePaintable() {
    _basicColor = null
    _colorP = 0
  }
  initFields_ColorFillBasePaintable() {
        _basicColor = BasicColorFactory.getInstance().WHITE
        
  }
    
    construct new(basicColor) {
    initZeroes_ColorFillBasePaintable()
        super()
        initFields_ColorFillBasePaintable()
        this.setBasicColorP(basicColor)
    }
    

    setBasicColorP(basicColor) {
        _basicColor = basicColor
        this.setColor(JR.intValue(this.getBasicColorP()))
    }
    

    getBasicColorP() {
        return _basicColor
    }
    

    getColor() {
        return _colorP
    }
    

    setColor(color) {
        _colorP = color
    }
    

    paint(graphics) {
    }
}

import "../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory

