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
// package org.allbinary.game.layer.geographic.map

import "../../../../../../allbinary_java" for JObject, JException, JR, Exception
import "./MiniMapLayer" for MiniMapLayer

class ImageMiniMapLayer is MiniMapLayer {
  image { _image }
  image=(value) { _image = value }
  anchor { _anchor }
  anchor=(value) { _anchor = value }

  initFields_ImageMiniMapLayer() {
    _image = null
    _anchor = 0
        _image = NullImage.NULL_IMAGE
        _anchor = Anchor.TOP_LEFT
  }
    

    construct new(geographicMapInterface, viewPosition) {
        super(geographicMapInterface, viewPosition)
        initFields_ImageMiniMapLayer()
    }
    

    init() {
        var aWidth = this.allBinaryTiledLayer.getWidth()
        var aHeight = this.allBinaryTiledLayer.getHeight()
        _image = PaintableToImageUtil.getImage(this.allBinaryTiledLayer, aWidth, aHeight)
    }
    

    paint(graphics) {
        graphics.drawImage(_image, this.x, this.y, _anchor)
        this.paintDots(graphics)
    }
}

import "../../../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../../../javax/microedition/lcdui/Image" for Image
import "../../../../../../javax/microedition/lcdui/NullImage" for NullImage
import "../../../../../../org/allbinary/graphics/Anchor" for Anchor
import "../../../../../../org/allbinary/image/PaintableToImageUtil" for PaintableToImageUtil
import "../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../../../org/allbinary/view/ViewPositionBase" for ViewPositionBase

