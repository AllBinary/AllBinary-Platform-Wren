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
// package org.allbinary.graphics.opengles.renderer

import "../../../../../allbinary_java" for JObject, JException, JR, Exception

class EmulatorCustomRenderer is JObject {
  javaClassName { "org.allbinary.graphics.opengles.renderer.EmulatorCustomRenderer" }

  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  commonStrings { _commonStrings }
  commonStrings=(value) { _commonStrings = value }
  renderStrings { _renderStrings }
  renderStrings=(value) { _renderStrings = value }

  initZeroes_EmulatorCustomRenderer() {
    _logUtil = null
    _commonStrings = null
    _renderStrings = null
  }
  initFields_EmulatorCustomRenderer() {
        _logUtil = LogUtil.getInstance()
        _commonStrings = CommonStrings.getInstance()
        _renderStrings = RendererStrings.getInstance()
  }

  construct new() {
    initZeroes_EmulatorCustomRenderer()
    super()
    initFields_EmulatorCustomRenderer()
  }
    

    onSurfaceCreated(gl, eglConfig) {
        _logUtil.putF(_commonStrings.START, this, _renderStrings.ON_SURFACE_CREATED)
        var initEmulatorFactory = InitEmulatorFactory.getInstance()
        if (!initEmulatorFactory.isInitEmulator()) {
            var jerror0 = Fiber.new {
                var WAIT_FOR_EMULATOR = "Waiting on Emulator Initialization"
                while (!initEmulatorFactory.isInitEmulator()) {
                    PreLogUtil.put(WAIT_FOR_EMULATOR, this, _renderStrings.ON_SURFACE_CREATED)
                    Thread.sleep(180)
                }
            }.try()
            if (jerror0 != null) {
                var e = JR.caught(jerror0)
                _logUtil.put(_commonStrings.EXCEPTION, this, _renderStrings.ON_SURFACE_CREATED, e)
            }
        }
    }
}

import "../../../../../org/allbinary/emulator/InitEmulatorFactory" for InitEmulatorFactory
import "../../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../../org/allbinary/logic/communication/log/PreLogUtil" for PreLogUtil
import "../../../../../java/lang/Thread" for Thread
import "./RendererStrings" for RendererStrings

