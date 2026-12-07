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
// package org.allbinary.logic.java.exception

import "../../../../../allbinary_java" for JObject, JException, JR, Throwable, Exception

//ActualPlatform
class ExceptionUtil is JObject {
  javaClassName { "org.allbinary.logic.java.exception.ExceptionUtil" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = ExceptionUtil.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
    static PRETEND_EXCEPTION {
    if (__PRETEND_EXCEPTION_set == null) {
      __PRETEND_EXCEPTION_set = true
      __PRETEND_EXCEPTION = JR.exception("Exception", "Not Really An Exception")
    }
    return __PRETEND_EXCEPTION
  }
  static PRETEND_EXCEPTION=(value) {
    __PRETEND_EXCEPTION_set = true
    __PRETEND_EXCEPTION = value
  }
  NONE { _NONE }
  NONE=(value) { _NONE = value }

  initZeroes_ExceptionUtil() {
    _NONE = null
  }
  initFields_ExceptionUtil() {
        _NONE = "No Stack Trace"
  }
    

    static getInstance() {
        return ExceptionUtil.instance
    }
    
    construct new() {
    initZeroes_ExceptionUtil()
        super()
        initFields_ExceptionUtil()
    }
    

    getStackTrace(e) {
        if ((e != null)) {
            var byteArrayOutputStream = ByteArrayOutputStream.new()
            var printStream = PrintStream.new(byteArrayOutputStream)
            e.printStackTrace(printStream)
            var output = JR.objectString(byteArrayOutputStream)
            return output
        }
        return _NONE
    }
}

import "../../../../../java/io/ByteArrayOutputStream" for ByteArrayOutputStream
import "../../../../../java/io/PrintStream" for PrintStream

