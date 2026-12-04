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

class NullAudioFormat is JObject {
    static NULL_AUDIO_FORMAT {
    if (__NULL_AUDIO_FORMAT_set == null) {
      __NULL_AUDIO_FORMAT_set = true
      __NULL_AUDIO_FORMAT = AudioFormat.new(AudioFormat.Encoding.PCM_UNSIGNED, 0.0, 0, 0, 0, 0.0, false)
    }
    return __NULL_AUDIO_FORMAT
  }
  static NULL_AUDIO_FORMAT=(value) {
    __NULL_AUDIO_FORMAT_set = true
    __NULL_AUDIO_FORMAT = value
  }

  initFields_NullAudioFormat() {
  }

  construct new() {
    super()
    initFields_NullAudioFormat()
  }
}

import "../../../../javax/sound/sampled/AudioFormat" for AudioFormat

