/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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

import "../../../../allbinary_java" for JObject, JException, JR

class NullClip is JObject {
    static NULL_CONTROL {
    if (__NULL_CONTROL_set == null) {
      __NULL_CONTROL_set = true
      __NULL_CONTROL = NullJ2SEControl.new(BooleanControl.Type.MUTE)
    }
    return __NULL_CONTROL
  }
  static NULL_CONTROL=(value) {
    __NULL_CONTROL_set = true
    __NULL_CONTROL = value
  }

  initFields_NullClip() {
  }

  construct new() {
    super()
    initFields_NullClip()
  }
    

    open(format, data, offset, bufferSize) {
    }
    

    open(stream) {
    }
    

    getFrameLength() {
        return 0
    }
    

    getMicrosecondLength() {
        return 0
    }
    

    setFramePosition(frames) {
    }
    

    setMicrosecondPosition(microseconds) {
    }
    

    setLoopPoints(start, end) {
    }
    

    loop(count) {
    }
    

    drain() {
    }
    

    flush() {
    }
    

    start() {
    }
    

    stop() {
    }
    

    isRunning() {
        return false
    }
    

    isActive() {
        return false
    }
    

    getFormat() {
        return NullAudioFormat.NULL_AUDIO_FORMAT
    }
    

    getBufferSize() {
        return 0
    }
    

    available() {
        return 0
    }
    

    getFramePosition() {
        return 0
    }
    

    getLongFramePosition() {
        return 0
    }
    

    getMicrosecondPosition() {
        return 0
    }
    

    getLevel() {
        return 0.0
    }
    

    getLineInfo() {
        return Info.new(JR.className(this), NullAudioFormat.NULL_AUDIO_FORMAT)
    }
    

    open() {
    }
    

    close() {
    }
    

    isOpen() {
        return false
    }
    

    getControls() {
        return List.filled(0, null)
    }
    

    isControlSupported(control) {
        return false
    }
    

    getControl(control) {
        return NullClip.NULL_CONTROL
    }
    

    addLineListener(listener) {
    }
    

    removeLineListener(listener) {
    }
}

import "../../../../java/io/IOException" for IOException
import "../../../../javax/sound/sampled/AudioFormat" for AudioFormat
import "../../../../javax/sound/sampled/AudioInputStream" for AudioInputStream
import "../../../../javax/sound/sampled/BooleanControl" for BooleanControl
import "../../../../javax/sound/sampled/Clip" for Clip
import "../../../../javax/sound/sampled/Control" for Control
import "../../../../javax/sound/sampled/Control/Type" for Type
import "../../../../javax/sound/sampled/DataLine/Info" for Info
import "../../../../javax/sound/sampled/LineListener" for LineListener
import "../../../../javax/sound/sampled/LineUnavailableException" for LineUnavailableException
import "./NullJ2SEControl" for NullJ2SEControl
import "./NullAudioFormat" for NullAudioFormat

