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
// package org.allbinary.game.input.motion.action

import "../../../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../../../org/allbinary/game/input/CompleteMotionGestureInputEventListener" for CompleteMotionGestureInputEventListener

class SingleKeyPressGameKeyFromMotionGestureEventListener is CompleteMotionGestureInputEventListener {
  javaClassName { "org.allbinary.game.input.motion.action.SingleKeyPressGameKeyFromMotionGestureEventListener" }

  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }

  initZeroes_SingleKeyPressGameKeyFromMotionGestureEventListener() {
    _logUtil = null
  }
  initFields_SingleKeyPressGameKeyFromMotionGestureEventListener() {
        _logUtil = LogUtil.getInstance()
  }

  construct new() {
    initZeroes_SingleKeyPressGameKeyFromMotionGestureEventListener()
    super()
    initFields_SingleKeyPressGameKeyFromMotionGestureEventListener()
  }
    

    onEvent(eventObject) {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this)
    }
    

    onCompleteMotionGestureInputEvent(completeMotionGestureInputEvent) {
        var jerror0 = Fiber.new {
            var gameKeyCompleteMotionGestureInputEvent = completeMotionGestureInputEvent
            var gameKeyEvent = gameKeyCompleteMotionGestureInputEvent.getGameKeyEvent()
            PressGameKeyEventHandler.getInstance().fireEvent(gameKeyEvent)
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            var commonStrings = CommonStrings.getInstance()
            _logUtil.put(commonStrings.EXCEPTION, this, "onCompleteMotionGestureInputEvent", e)
        }
    }
}

import "../../../../../../org/allbinary/game/input/event/PressGameKeyEventHandler" for PressGameKeyEventHandler
import "../../../../../../org/allbinary/logic/communication/log/ForcedLogUtil" for ForcedLogUtil
import "../../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../../../org/allbinary/logic/util/event/EventStrings" for EventStrings
import "../../../../../../org/allbinary/string/CommonStrings" for CommonStrings

