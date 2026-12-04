/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.graphics.opengles.shader

import "../../../../../allbinary_java" for JObject, JException, JR
import "./ShaderUpdater" for ShaderUpdater

class CompositeShaderUpdater is ShaderUpdater {
    static instanceC {
    if (__instanceC_set == null) {
      __instanceC_set = true
      __instanceC = CompositeShaderUpdater.new(StringUtil.getInstance().getArrayInstance(), StringUtil.getInstance().getArrayInstance(), StringUtil.getInstance().getArrayInstance(), NullUtil.getInstance().NULL_INT_ARRAY)
    }
    return __instanceC
  }
  static instanceC=(value) {
    __instanceC_set = true
    __instanceC = value
  }
  commonSeps { _commonSeps }
  commonSeps=(value) { _commonSeps = value }
  shaderStrings { _shaderStrings }
  shaderStrings=(value) { _shaderStrings = value }
  uniformBlockHandleArray { _uniformBlockHandleArray }
  uniformBlockHandleArray=(value) { _uniformBlockHandleArray = value }
  uniformBlockArray { _uniformBlockArray }
  uniformBlockArray=(value) { _uniformBlockArray = value }
  uniformHandleArray { _uniformHandleArray }
  uniformHandleArray=(value) { _uniformHandleArray = value }
  uniformArray { _uniformArray }
  uniformArray=(value) { _uniformArray = value }
  attributeHandleArray { _attributeHandleArray }
  attributeHandleArray=(value) { _attributeHandleArray = value }
  attributeArray { _attributeArray }
  attributeArray=(value) { _attributeArray = value }

  initFields_CompositeShaderUpdater() {
    _commonSeps = null
    _shaderStrings = null
    _uniformBlockHandleArray = null
    _uniformBlockArray = null
    _uniformHandleArray = null
    _uniformArray = null
    _attributeHandleArray = null
    _attributeArray = null
        _commonSeps = CommonSeps.getInstance()
        _shaderStrings = ShaderStrings.getInstance()
        
        
        
        
        
        
  }
    

    static getInstance() {
        return CompositeShaderUpdater.instanceC
    }
    

    construct new(uniformBlockArray, uniformArray, attributeArray, attributeHandleArray) {
    super()
    initFields_CompositeShaderUpdater()
        _uniformBlockArray = uniformBlockArray
        _uniformBlockHandleArray = List.filled(_uniformBlockArray.count, 0)
        _uniformArray = uniformArray
        _uniformHandleArray = List.filled(_uniformArray.count, 0)
        _attributeArray = attributeArray
        _attributeHandleArray = attributeHandleArray
    }
    

    onSurfaceCreated(gl, eglConfig, programHandle) {
    }
    

    onSurfaceDestroyed(gl) {
    }
}

import "../../../../../javax/microedition/khronos/egl/EGLConfig" for EGLConfig
import "../../../../../javax/microedition/khronos/opengles/GL10" for GL10
import "../../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "./ShaderStrings" for ShaderStrings

