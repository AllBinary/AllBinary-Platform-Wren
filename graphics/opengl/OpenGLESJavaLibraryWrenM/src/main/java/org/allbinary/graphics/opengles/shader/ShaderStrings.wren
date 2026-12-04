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

class ShaderStrings is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = ShaderStrings.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  NO_PROGRAM_HANDLE { _NO_PROGRAM_HANDLE }
  NO_PROGRAM_HANDLE=(value) { _NO_PROGRAM_HANDLE = value }
  UNIFORM_BLOCK_HANDLE { _UNIFORM_BLOCK_HANDLE }
  UNIFORM_BLOCK_HANDLE=(value) { _UNIFORM_BLOCK_HANDLE = value }
  UNIFORM_HANDLE { _UNIFORM_HANDLE }
  UNIFORM_HANDLE=(value) { _UNIFORM_HANDLE = value }
  UNIFORM_ATTRIBUTE_HANDLE { _UNIFORM_ATTRIBUTE_HANDLE }
  UNIFORM_ATTRIBUTE_HANDLE=(value) { _UNIFORM_ATTRIBUTE_HANDLE = value }

  initFields_ShaderStrings() {
    _NO_PROGRAM_HANDLE = null
    _UNIFORM_BLOCK_HANDLE = null
    _UNIFORM_HANDLE = null
    _UNIFORM_ATTRIBUTE_HANDLE = null
        _NO_PROGRAM_HANDLE = "No program handle"
        _UNIFORM_BLOCK_HANDLE = "Uniform Block Handle: "
        _UNIFORM_HANDLE = "Uniform Handle: "
        _UNIFORM_ATTRIBUTE_HANDLE = "Uniform Attribute Handle: "
  }

  construct new() {
    super()
    initFields_ShaderStrings()
  }
    

    static getInstance() {
        return ShaderStrings.instance
    }
}


