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
// package org.allbinary.thread

import "../../../allbinary_java" for JObject, JException, JR
import "./ThreadPool" for ThreadPool

//This is mainly for network communications.
class ImageThreadPool is ThreadPool {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = ImageThreadPool.new("ImageLoader", 1, ThreadPool.NORMAL_PRIORITY)
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }

  initFields_ImageThreadPool() {
    _logUtil = null
        _logUtil = LogUtil.getInstance()
  }
    

    static getInstance() {
        return ImageThreadPool.instance
    }
    

    construct new(poolName, numThreads, priority) {
        super(poolName, numThreads, priority)
        initFields_ImageThreadPool()
    }
    

    runTask(task) {
        super.runTask(task)
    }
    

    startTask(task) {
    }
    

    completedTask(task) {
    }
}

import "../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../java/lang/Runnable" for Runnable

