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
// package org.allbinary.midlet

import "../../../allbinary_java" for JObject, JException, JR, Exception
import "./AllBinaryMidlet" for AllBinaryMidlet

//J2SEForJ2ME
class ProgressMidlet is AllBinaryMidlet {
  javaClassName { "org.allbinary.midlet.ProgressMidlet" }

  static NULL_ALLBINARY_MIDLET { AllBinaryMidlet.NULL_ALLBINARY_MIDLET }
  static NULL_ALLBINARY_MIDLET=(v) { AllBinaryMidlet.NULL_ALLBINARY_MIDLET = v }
  abeClientInformation { _abeClientInformation }
  abeClientInformation=(value) { _abeClientInformation = value }

  initZeroes_ProgressMidlet() {
    _abeClientInformation = null
  }
  initFields_ProgressMidlet() {
        
  }
    
    construct new(clientInformationFactory) {
    initZeroes_ProgressMidlet()
        super()
        initFields_ProgressMidlet()
        this.preInit()
        _abeClientInformation = clientInformationFactory.getInstance()
    }
    

    preInit() {
    }
    

    exitProgress(isProgress) {
        var processor = MidletExitProcessorFactory.getInstance().getExitInstance(this)
        var jerror0 = Fiber.new {
            var primaryThreadPool = PrimaryThreadPool.getInstance()
            var runnable = ExitRunnable.new(this, processor, isProgress)
            primaryThreadPool.runTask(runnable)
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "exit", e)
            var jerror1 = Fiber.new {
                processor.process()
            }.try()
            if (jerror1 != null) {
                var e2 = JR.caught(jerror1)
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "exit", e)
            }
        }
    }
}

import "../../../org/allbinary/thread/PrimaryThreadPool" for PrimaryThreadPool
import "./MidletExitProcessorFactory" for MidletExitProcessorFactory
import "./ExitRunnable" for ExitRunnable

