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
// package org.allbinary.opengles

import "../../../allbinary_java" for JObject, JException, JR

class GLUtil is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GLUtil.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  BYTES_PER_FLOAT { _BYTES_PER_FLOAT }
  BYTES_PER_FLOAT=(value) { _BYTES_PER_FLOAT = value }
  NULL_FLOAT_BUFFER { _NULL_FLOAT_BUFFER }
  NULL_FLOAT_BUFFER=(value) { _NULL_FLOAT_BUFFER = value }

  initFields_GLUtil() {
    _BYTES_PER_FLOAT = 0
    _NULL_FLOAT_BUFFER = null
        _BYTES_PER_FLOAT = 4
        _NULL_FLOAT_BUFFER = ByteBuffer.allocateDirect(0).asFloatBuffer()
  }

  construct new() {
    super()
    initFields_GLUtil()
  }
    

    static getInstance() {
        return GLUtil.instance
    }
    

    makeFloatBuffer3(p_a, p_b, p_c) {
        var b = ByteBuffer.allocateDirect(JR.i32(3 * _BYTES_PER_FLOAT))
        b.order(ByteOrder.nativeOrder())
        var buffer = b.asFloatBuffer()
        buffer.put(p_a)
        buffer.put(p_b)
        buffer.put(p_c)
        this.position(buffer, 0)
        return buffer
    }
    

    makeFloatBuffer4(p_a, p_b, p_c, p_d) {
        var b = ByteBuffer.allocateDirect(JR.i32(4 * _BYTES_PER_FLOAT))
        b.order(ByteOrder.nativeOrder())
        var buffer = b.asFloatBuffer()
        buffer.put(p_a)
        buffer.put(p_b)
        buffer.put(p_c)
        buffer.put(p_d)
        this.position(buffer, 0)
        return buffer
    }
    

    makeFloatBuffer(byteBuffer) {
        var b = ByteBuffer.allocateDirect((byteBuffer.limit() * _BYTES_PER_FLOAT))
        b.order(ByteOrder.nativeOrder())
        var buffer = b.asFloatBuffer()
        var unsigned = 0
        var v = 0.0
        while (byteBuffer.hasRemaining()) {
            unsigned = JR.and((JR.i32(byteBuffer.get())), 0xFF)
            v = ((unsigned) / 255)
            buffer.put(v)
        }
        this.position(buffer, 0)
        return buffer
    }
    

    position(buffer, newPosition) {
        return buffer.position(newPosition)
    }
    

    rotateUVs(uvs, angleDegrees, pivotU, pivotV) {
        var angleRad = (angleDegrees).toRadians
        var cosA = (angleRad).cos
        var sinA = (angleRad).sin
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 2)
                }
                jfirst = false
                if (!((i < uvs.count))) break
            var u = uvs[i]
            var v = uvs[JR.i32(i + 1)]
            var du = (u - pivotU)
            var dv = (v - pivotV)
            var ru = ((((du * cosA) - (dv * sinA))) + pivotU)
            var rv = ((((du * sinA) + (dv * cosA))) + pivotV)
            uvs[i] = ru
            uvs[JR.i32(i + 1)] = rv
            }
        }
    }
}

import "../../../java/nio/Buffer" for Buffer
import "../../../java/nio/ByteBuffer" for ByteBuffer
import "../../../java/nio/ByteOrder" for ByteOrder
import "../../../java/nio/FloatBuffer" for FloatBuffer
import "../../../java/lang/Math" for Math

