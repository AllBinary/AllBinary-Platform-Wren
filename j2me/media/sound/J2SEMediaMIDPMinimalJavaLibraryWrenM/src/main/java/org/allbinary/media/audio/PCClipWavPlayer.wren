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

import "../../../../allbinary_java" for JObject, JException, JR, Exception, RuntimeException, IllegalArgumentException
import "./BasicPlayer" for BasicPlayer

class PCClipWavPlayer is BasicPlayer {
  javaClassName { "org.allbinary.media.audio.PCClipWavPlayer" }

  static CONTROL_TYPE { BasicPlayer.CONTROL_TYPE }
  static CONTROL_TYPE=(v) { BasicPlayer.CONTROL_TYPE = v }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  audioInputStream { _audioInputStream }
  audioInputStream=(value) { _audioInputStream = value }
  clip { _clip }
  clip=(value) { _clip = value }

  initZeroes_PCClipWavPlayer() {
    _logUtil = null
    _audioInputStream = null
    _clip = null
  }
  initFields_PCClipWavPlayer() {
        _logUtil = LogUtil.getInstance()
        
        
  }
    
    construct new(inputStream) {
    initZeroes_PCClipWavPlayer()
        super()
        initFields_PCClipWavPlayer()
        var audioInputStream = AudioInputStream.new(ByteArrayInputStream.new(NullUtil.getInstance().NULL_BYTE_ARRAY), NullAudioFormat.NULL_AUDIO_FORMAT, 0)
        var clip = NullClip.new()
        var jerror0 = Fiber.new {
            audioInputStream = AudioSystem.getAudioInputStream(inputStream)
            clip = this.create(audioInputStream)
            if ((clip == null)) {
                _logUtil.put("Clip was null", this, this.commonStrings.CONSTRUCTOR, JR.exception("Exception", ""))
                Fiber.abort(JR.exception("RuntimeException", ""))
            }
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            _logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
        }
        _audioInputStream = audioInputStream
        _clip = clip
    }
    

    close() {
        MusicThreadPool.getInstance().runTask(PCClipWavPlayer_PCClipWavPlayer_Anon_close_1.new(this))
    }
    

    close2() {
        _clip.drain()
        _clip.flush()
        _clip.close()
    }
    

    getContentType() {
        return StringUtil.getInstance().EMPTY_STRING
    }
    

    start() {
        MusicThreadPool.getInstance().runTask(PCClipWavPlayer_PCClipWavPlayer_Anon_start_1.new(this))
    }
    

    start2() {
        _clip.setFramePosition(0)
        _clip.loop(this.getLoopCount())
        _clip.start()
        super.start()
    }
    

    create(audioInputStream) {
        var clip = AudioSystem.getClip()
        clip.addLineListener(this)
        clip.open(audioInputStream)
        return clip
    }
    

    stop() {
        MusicThreadPool.getInstance().runTask(PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1.new(this))
    }
    

    stop2() {
        _clip.stop()
        super.stop()
    }
    

    getControl(controlType) {
        return NullControl.new()
    }
    

    getControls() {
        return List.filled(0, null)
    }
    

    setVolume(leftVolume, rightVolume) {
        this.setVolumeF(((leftVolume) / 100.0))
    }
    

    getVolume() {
        var masterGainFloatControl = _clip.getControl(FloatControl.Type.MASTER_GAIN)
        return (10).pow
    }
    

    setVolumeF(volume) {
        if (((volume < 0) || (volume > 1))) {
            Fiber.abort(JR.exception("IllegalArgumentException", "Volume: " + JR.float(volume)))
        }
        var masterGainFloatControl = _clip.getControl(FloatControl.Type.MASTER_GAIN)
        masterGainFloatControl.setValue((20 * (volume).log10))
    }
    

    getDuration() {
        return JR.idiv(_clip.getMicrosecondLength(), 1000)
    }
    

    update(event) {
        if (JR.objectEquals(event.getType(), LineEvent.Type.STOP)) {
            var size = this.listenersList.size()
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index < size))) break
                var listener = this.listenersList.get(size)
                listener.playerUpdate(this, PlayerListener.END_OF_MEDIA, null)
                }
            }
        }
    }
}

import "../../../../org/allbinary/thread/ARunnable" for ARunnable
import "../../../../java/io/ByteArrayInputStream" for ByteArrayInputStream
import "../../../../javax/microedition/media/PlayerListener" for PlayerListener
import "../../../../javax/sound/sampled/AudioInputStream" for AudioInputStream
import "../../../../javax/sound/sampled/AudioSystem" for AudioSystem
import "../../../../javax/sound/sampled/Clip" for Clip
import "../../../../javax/sound/sampled/FloatControl" for FloatControl
import "../../../../javax/sound/sampled/LineEvent" for LineEvent
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/logic/communication/log/PreLogUtil" for PreLogUtil
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/thread/MusicThreadPool" for MusicThreadPool
import "./NullAudioFormat" for NullAudioFormat
import "./NullClip" for NullClip
import "./NullControl" for NullControl

class PCClipWavPlayer_PCClipWavPlayer_Anon_close_1 is ARunnable {
  javaClassName { "org.allbinary.media.audio.PCClipWavPlayer_PCClipWavPlayer_Anon_close_1" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }

  initZeroes_PCClipWavPlayer_PCClipWavPlayer_Anon_close_1() {
    _jouter = null
  }
  initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_close_1() {
            
  }
        
        construct new(jouter) {
    initZeroes_PCClipWavPlayer_PCClipWavPlayer_Anon_close_1()
            super()
            initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_close_1()
            _jouter = jouter
        }
        

        run() {
            var jerror1 = Fiber.new {
                _jouter.close2()
            }.try()
            if (jerror1 != null) {
                var e = JR.caught(jerror1)
                PreLogUtil.putOE(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e)
            }
        }
}

class PCClipWavPlayer_PCClipWavPlayer_Anon_start_1 is ARunnable {
  javaClassName { "org.allbinary.media.audio.PCClipWavPlayer_PCClipWavPlayer_Anon_start_1" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }

  initZeroes_PCClipWavPlayer_PCClipWavPlayer_Anon_start_1() {
    _jouter = null
  }
  initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_start_1() {
            
  }
        
        construct new(jouter) {
    initZeroes_PCClipWavPlayer_PCClipWavPlayer_Anon_start_1()
            super()
            initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_start_1()
            _jouter = jouter
        }
        

        run() {
            var jerror2 = Fiber.new {
                _jouter.start2()
            }.try()
            if (jerror2 != null) {
                var e = JR.caught(jerror2)
                PreLogUtil.putOE(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e)
            }
        }
}

class PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1 is ARunnable {
  javaClassName { "org.allbinary.media.audio.PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }

  initZeroes_PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1() {
    _jouter = null
  }
  initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1() {
            
  }
        
        construct new(jouter) {
    initZeroes_PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1()
            super()
            initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1()
            _jouter = jouter
        }
        

        run() {
            var jerror3 = Fiber.new {
                _jouter.stop2()
            }.try()
            if (jerror3 != null) {
                var e = JR.caught(jerror3)
                PreLogUtil.putOE(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e)
            }
        }
}

