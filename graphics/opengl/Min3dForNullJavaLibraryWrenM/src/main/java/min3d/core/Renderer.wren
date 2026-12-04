/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package min3d.core

import "../../allbinary_java" for JObject, JException, JR

class Renderer is JObject {
    

    onSurfaceCreated(gl, config) {
        Fiber.abort(JR.exception("AbstractMethodError", "onSurfaceCreated"))
    }
    

    onSurfaceChanged(gl, width, height) {
        Fiber.abort(JR.exception("AbstractMethodError", "onSurfaceChanged"))
    }
    

    onDrawFrame(gl) {
        Fiber.abort(JR.exception("AbstractMethodError", "onDrawFrame"))
    }
}

import "../../javax/microedition/khronos/egl/EGLConfig" for EGLConfig
import "../../javax/microedition/khronos/opengles/GL10" for GL10

