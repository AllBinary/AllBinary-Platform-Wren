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

class PrimaryThreadPool is ThreadPool {
  javaClassName { "org.allbinary.thread.PrimaryThreadPool" }

    static THREAD_POOL {
    if (__THREAD_POOL_set == null) {
      __THREAD_POOL_set = true
      __THREAD_POOL = ThreadPool.new("Primary", 1, ThreadPool.NORMAL_PRIORITY)
    }
    return __THREAD_POOL
  }
  static THREAD_POOL=(value) {
    __THREAD_POOL_set = true
    __THREAD_POOL = value
  }
  static ROOT_NAME { ThreadPool.ROOT_NAME }
  static ROOT_NAME=(v) { ThreadPool.ROOT_NAME = v }
  static NORMAL_PRIORITY { ThreadPool.NORMAL_PRIORITY }
  static NORMAL_PRIORITY=(v) { ThreadPool.NORMAL_PRIORITY = v }

  initZeroes_PrimaryThreadPool() {
  }
  initFields_PrimaryThreadPool() {
  }
    

    static getInstance() {
        return PrimaryThreadPool.THREAD_POOL
    }
    
    construct new(poolName, numThreads, priority) {
    initZeroes_PrimaryThreadPool()
        super(poolName, numThreads, priority)
    }
    

    runTask(task) {
        this.logUtil.putF(JR.objectString(StringMaker.new().append(StringUtil.getInstance().toString(task)).appendlong(JR.currentTimeMillis())), this, this.threadPoolStrings.ADD_TASK)
        super.runTask(task)
    }
    

    startTask(task) {
        this.logUtil.putF(JR.objectString(StringMaker.new().append(this.threadPoolStrings.START_TASK).append(StringUtil.getInstance().toString(task))), this, this.commonStrings.RUN)
    }
    

    completedTask(task) {
        this.logUtil.putF(JR.objectString(StringMaker.new().append(this.threadPoolStrings.COMPLETE_TASK).append(StringUtil.getInstance().toString(task))), this, this.commonStrings.RUN)
    }
}

import "../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../org/allbinary/logic/string/StringUtil" for StringUtil

