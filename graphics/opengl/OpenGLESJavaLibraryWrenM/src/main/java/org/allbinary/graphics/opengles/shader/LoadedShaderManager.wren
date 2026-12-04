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

class LoadedShaderManager is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = ShaderManager.new(-1, -1)
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initFields_LoadedShaderManager() {
  }

  construct new() {
    super()
    initFields_LoadedShaderManager()
  }
    

    static getInstance() {
        return LoadedShaderManager.instance
    }
}

import "./ShaderManager" for ShaderManager

