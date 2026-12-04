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
import "./ShaderComposite" for ShaderComposite

class NullShaderComposite is ShaderComposite {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = NullShaderComposite_NullShaderComposite_Anon_instance_1.new(OpenGLCapabilities.getInstance().VERSION_2_0, [Shader.new(), Shader.new()], CompositeShaderUpdater.getInstance(), ShaderInitializer.getInstance(), ModelViewProjection.getInstance(), NullOpenGLProcessorFactory.getInstance(), NullOpenGLProcessorFactory.getInstance(), NullOpenGLProcessorFactory.getInstance())
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initFields_NullShaderComposite() {
  }
    

    static getInstance() {
        return NullShaderComposite.instance
    }
    

    construct new(requiresOpenGLVersion, shaderArray, compositeShaderUpdater, shaderInitializer, modelViewProjection, colorOpenGLProcessor, vertexOpenGLProcessor, disableProgramShaderOpenGLProcessor) {
        super(requiresOpenGLVersion, shaderArray, compositeShaderUpdater, shaderInitializer, modelViewProjection, colorOpenGLProcessor, vertexOpenGLProcessor, disableProgramShaderOpenGLProcessor)
        this.useProgramShaderOpenGLProcessor = NullOpenGLProcessorFactory.getInstance()
    }
}

import "../../../../../javax/microedition/khronos/opengles/GL10" for GL10
import "../../../../../org/allbinary/graphics/opengles/NullOpenGLProcessorFactory" for NullOpenGLProcessorFactory
import "../../../../../org/allbinary/graphics/opengles/OpenGLCapabilities" for OpenGLCapabilities
import "../../../../../org/allbinary/graphics/opengles/OpenGLProcessor" for OpenGLProcessor
import "./Shader" for Shader
import "./CompositeShaderUpdater" for CompositeShaderUpdater
import "./ShaderInitializer" for ShaderInitializer
import "./ModelViewProjection" for ModelViewProjection

class NullShaderComposite_NullShaderComposite_Anon_instance_1 is NullShaderComposite {

  initFields_NullShaderComposite_NullShaderComposite_55instance_1() {
  }
        

        construct new(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7) {
            super(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7)
        }
        

        init(gl) {
        }
}

