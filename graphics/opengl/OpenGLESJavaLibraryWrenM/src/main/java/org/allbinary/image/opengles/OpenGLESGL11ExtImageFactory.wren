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
// package org.allbinary.image.opengles

import "../../../../allbinary_java" for JObject, JException, JR
import "./OpenGLImageFactory" for OpenGLImageFactory

class OpenGLESGL11ExtImageFactory is OpenGLImageFactory {

  initFields_OpenGLESGL11ExtImageFactory() {
  }

  construct new() {
    super()
    initFields_OpenGLESGL11ExtImageFactory()
  }
    

    getInstance(image, bitmapFactory, textureFactory) {
        return OpenGLESGL11ExtImage.new(image, bitmapFactory, textureFactory)
    }
}

import "../../../../javax/microedition/lcdui/Image" for Image
import "../../../../org/allbinary/platform/graphics/PlatformBitmapBaseFactory" for PlatformBitmapBaseFactory
import "../../../../org/allbinary/platform/opengles/PlatformTextureBaseFactory" for PlatformTextureBaseFactory
import "./OpenGLESGL11ExtImage" for OpenGLESGL11ExtImage

