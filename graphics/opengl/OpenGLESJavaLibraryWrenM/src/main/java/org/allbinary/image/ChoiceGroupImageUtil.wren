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
// package org.allbinary.image

import "../../../allbinary_java" for JObject, JException, JR

class ChoiceGroupImageUtil is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = ChoiceGroupImageUtil.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initFields_ChoiceGroupImageUtil() {
  }

  construct new() {
    super()
    initFields_ChoiceGroupImageUtil()
  }
    

    static getInstance() {
        return ChoiceGroupImageUtil.instance
    }
    

    init() {
        var features = Features.getInstance()
        var choiceGroupFactory = ChoiceGroupImageFactory.getInstance()
        var imageArray = choiceGroupFactory.getImageArray()
        if (features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) {
            var preResourceImageUtil = PreResourceImageUtil.getInstance()
            var size = imageArray.count
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index < size))) break
                imageArray[index] = preResourceImageUtil.encapsulate(imageArray[index])
                }
            }
            choiceGroupFactory.init(imageArray)
        }
    }
    

    update(jp1) {
        if ((true)) return this.update_jo1(jp1)
        return this.update_jo2(jp1)
    }

    update_jo1(gl) {
        var features = Features.getInstance()
        var choiceGroupFactory = ChoiceGroupImageFactory.getInstance()
        var imageArray = choiceGroupFactory.getImageArray()
        if (features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) {
            var preResourceImageUtil = PreResourceImageUtil.getInstance()
            var size = imageArray.count
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index < size))) break
                preResourceImageUtil.updateGL(gl, imageArray[index])
                }
            }
        }
        choiceGroupFactory.init(imageArray)
    }
    

    update_jo2(graphics) {
        var features = Features.getInstance()
        var choiceGroupFactory = ChoiceGroupImageFactory.getInstance()
        var imageArray = choiceGroupFactory.getImageArray()
        if (features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) {
            var preResourceImageUtil = PreResourceImageUtil.getInstance()
            var size = imageArray.count
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index < size))) break
                preResourceImageUtil.update(graphics, imageArray[index])
                }
            }
        }
        choiceGroupFactory.init(imageArray)
    }
}

import "../../../javax/microedition/khronos/opengles/GL" for GL
import "../../../javax/microedition/lcdui/ChoiceGroupImageFactory" for ChoiceGroupImageFactory
import "../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../javax/microedition/lcdui/Image" for Image
import "../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" for OpenGLFeatureFactory
import "../../../org/allbinary/game/configuration/feature/Features" for Features
import "./PreResourceImageUtil" for PreResourceImageUtil

