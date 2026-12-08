// Generated Code Do Not Modify
// package org.allbinary.animation

import "../../../allbinary_java" for JObject, JException, JR
import "./IndexedAnimation" for IndexedAnimation

class FillAnimation is IndexedAnimation {
  javaClassName { "org.allbinary.animation.FillAnimation" }

  pixelBuffer { _pixelBuffer }
  pixelBuffer=(value) { _pixelBuffer = value }
  width { _width }
  width=(value) { _width = value }
  height { _height }
  height=(value) { _height = value }

  initZeroes_FillAnimation() {
    _pixelBuffer = null
    _width = 0
    _height = 0
  }
  initFields_FillAnimation() {
        
        
        
  }
    
    construct new(pixelBuffer, width, height, animationBehavior) {
    initZeroes_FillAnimation()
        super(animationBehavior)
        initFields_FillAnimation()
        _width = 100
        _height = 100
        _pixelBuffer = pixelBuffer
    }
    

    setBasicColorP(basicColor) {
        var changed = false
        if (((this.getBasicColorP() == null) || (JR.intValue(this.getBasicColorP()) != JR.intValue(basicColor)))) {
            changed = true
        }
        super.setBasicColorP(basicColor)
        if (changed) {
            this.updateModifiers()
        }
    }
    

    changeBasicColor(basicColor) {
        var changed = false
        if (((this.getChangeBasicColor() == null) || (JR.intValue(this.getChangeBasicColor()) != JR.intValue(basicColor)))) {
            changed = true
        }
        super.changeBasicColor(basicColor)
        if (changed) {
            this.updateModifiers()
        }
    }
    

    setAlpha(alpha) {
        var changed = false
        if ((this.alphaP != alpha)) {
            changed = true
        }
        super.setAlpha(alpha)
        if (changed) {
            this.updateModifiers()
        }
    }
    

    setScale(scaleX, scaleY) {
    }
    

    setMaxScale(maxScaleX, maxScaleY) {
    }
    

    updateModifiers() {
    }
    

    paint(g) {
        g.drawRGB(_pixelBuffer, 0, _width, 0, 0, _width, _height, true)
    }
}


