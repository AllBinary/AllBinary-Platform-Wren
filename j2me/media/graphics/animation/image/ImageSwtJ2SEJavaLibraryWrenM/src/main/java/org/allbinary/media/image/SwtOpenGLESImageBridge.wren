// Generated Code Do Not Modify
// package org.allbinary.media.image

import "../../../../allbinary_java" for JObject, JException, JR

// Shares image operations between the SWT and OpenGL implementations. 
class SwtOpenGLESImageBridge is JObject {

  initFields_SwtOpenGLESImageBridge() {
  }
    

    construct new() {
    super()
    initFields_SwtOpenGLESImageBridge()
    }
    

    static addImage(util, image) {
        return util.addImage(image)
    }
    

    static isCustomScaling(util, image) {
        return util.isCustomScaling(image)
    }
    

    static getOpenGLESImage(image) {
        return image
    }
    

    static getBitmapImage(image) {
        return image.openGLBitmap.getImage()
    }
    

    static asImage(image) {
        return image
    }
}

import "../../../../javax/microedition/lcdui/Image" for Image
import "../../../../org/allbinary/graphics/opengles/OpenGLUtil" for OpenGLUtil
import "../../../../org/allbinary/image/opengles/OpenGLESImage" for OpenGLESImage
import "../../../../org/allbinary/image/opengles/OpenGLESImageExclusionUtil" for OpenGLESImageExclusionUtil

