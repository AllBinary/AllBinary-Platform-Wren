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
// package org.allbinary.media.audio

import "../../../../allbinary_java" for JObject, JException, JR, Exception, RuntimeException

//BasicPlayer
class PlayerComposite is JObject {
  javaClassName { "org.allbinary.media.audio.PlayerComposite" }

  static UNREALIZED { Player.UNREALIZED }
  static REALIZED { Player.REALIZED }
  static PREFETCHED { Player.PREFETCHED }
  static STARTED { Player.STARTED }
  static CLOSED { Player.CLOSED }
  static TIME_UNKNOWN { Player.TIME_UNKNOWN }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  commonStrings { _commonStrings }
  commonStrings=(value) { _commonStrings = value }
  player { _player }
  player=(value) { _player = value }
  timeElapsedHelper { _timeElapsedHelper }
  timeElapsedHelper=(value) { _timeElapsedHelper = value }
  gameTickTimeDelayHelper { _gameTickTimeDelayHelper }
  gameTickTimeDelayHelper=(value) { _gameTickTimeDelayHelper = value }

  initZeroes_PlayerComposite() {
    _logUtil = null
    _commonStrings = null
    _player = null
    _timeElapsedHelper = null
    _gameTickTimeDelayHelper = null
  }
  initFields_PlayerComposite() {
        _logUtil = LogUtil.getInstance()
        _commonStrings = CommonStrings.getInstance()
        
        _timeElapsedHelper = TimeDelayHelper.new(0)
        _gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
  }
    
    construct new(player, repeatTime) {
    initZeroes_PlayerComposite()
        super()
        initFields_PlayerComposite()
        _player = player
        _timeElapsedHelper.delay = repeatTime
    }
    

    addPlayerListener(playerListener) {
        _player.addPlayerListener(playerListener)
    }
    

    removePlayerListener(playerListener) {
        _player.removePlayerListener(playerListener)
    }
    

    close() {
        _player.close()
    }
    

    deallocate() {
        _player.deallocate()
    }
    

    getContentType() {
        return _player.getContentType()
    }
    

    getDuration() {
        return _player.getDuration()
    }
    

    getMediaTime() {
        return _player.getMediaTime()
    }
    

    prefetch() {
        var jerror0 = Fiber.new {
            _player.prefetch()
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            _logUtil.put(_commonStrings.EXCEPTION, this, "prefetch", e)
        }
    }
    

    realize() {
        var jerror1 = Fiber.new {
            _player.realize()
        }.try()
        if (jerror1 != null) {
            var e = JR.caught(jerror1)
            _logUtil.put(_commonStrings.EXCEPTION, this, "realize", e)
        }
    }
    

    getState() {
        return _player.getState()
    }
    

    setLoopCount(count) {
        _player.setLoopCount(count)
    }
    

    setMediaTime(now) {
        var jerror2 = Fiber.new {
            return JR.methodReturn(_player.setMediaTime(now))
        }.try()
        if (jerror2 != null && !JR.isMethodReturn(jerror2)) {
            var e = JR.caught(jerror2)
            _logUtil.put(_commonStrings.EXCEPTION, this, "setMediaTime", e)
            return -1
        }
        if (JR.isMethodReturn(jerror2)) return jerror2.value
    }
    

    start() {
        var jerror3 = Fiber.new {
            if (_timeElapsedHelper.isTime(_gameTickTimeDelayHelper.startTime)) {
                _player.start()
            }
        }.try()
        if (jerror3 != null) {
            var e = JR.caught(jerror3)
            _logUtil.put(_commonStrings.EXCEPTION, this, _commonStrings.START_METHOD_NAME, e)
        }
    }
    

    stop() {
        var jerror4 = Fiber.new {
            _player.stop()
        }.try()
        if (jerror4 != null) {
            var e = JR.caught(jerror4)
            _logUtil.put(_commonStrings.EXCEPTION, this, "stop", e)
        }
    }
    

    getControl(controlType) {
        return _player.getControl(controlType)
    }
    

    getControls() {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    setVolume(leftVolume, rightVolume) {
        var controllable2 = (_player)
        controllable2.setVolume(leftVolume, rightVolume)
    }
    

    getPlayerP() {
        return _player
    }
}

import "../../../../javax/microedition/media/Player" for Player
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/time/GameTickTimeDelayHelperFactory" for GameTickTimeDelayHelperFactory
import "../../../../org/allbinary/time/TimeDelayHelper" for TimeDelayHelper

