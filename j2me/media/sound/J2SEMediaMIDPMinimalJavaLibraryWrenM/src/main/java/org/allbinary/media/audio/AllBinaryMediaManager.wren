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

import "../../../../allbinary_java" for JObject, JException, JR, Exception

//J2SEMediaMIDPMinimalJavaLibrary
class AllBinaryMediaManager is JObject {
  javaClassName { "org.allbinary.media.audio.AllBinaryMediaManager" }

    static THIS { "AllBinaryMediaManagerPC" }
    static CREATE_PLAYER { "createPlayer" }

  initZeroes_AllBinaryMediaManager() {
  }
  initFields_AllBinaryMediaManager() {
  }
    
    construct new() {
    initZeroes_AllBinaryMediaManager()
        super()
        initFields_AllBinaryMediaManager()
    }
    

    static isMuted() {
        return false
    }
    

    static setMuted(aMuted) {
    }
    

    static update() {
        return true
    }
    

    static init(soundsFactoryInterface) {
        var logUtil = LogUtil.getInstance()
        var commonString = CommonStrings.getInstance()
        logUtil.putF(commonString.START, AllBinaryMediaManager.THIS, commonString.INIT)
        ProgressCanvasFactory.getInstance().addNormalPortion(50, "Media Manager")
        Sounds.new(soundsFactoryInterface).init()
    }
    

    static shutdown(soundsFactoryInterface) {
        Sounds.new(soundsFactoryInterface).stopAll()
        Sounds.new(soundsFactoryInterface).closeAll()
        TsUtil.getInstance().gc()
    }
    

    static createPlayer(resource) {
        if (resource.startsWith(Manager.TONE_DEVICE_LOCATOR)) {
            return AllBinaryMediaManager.createPlayerFromInputStream(ByteArrayInputStream.new(NullUtil.getInstance().NULL_BYTE_ARRAY), AudioContentTypeDataFactory.getInstance().MIME_AUDIO_TONE.getName())
        } else if (Features.getInstance().isFeature(GameFeatureFactory.getInstance().SOUND)) {
            var jerror0 = Fiber.new {
                var inputStream = ResourceUtil.getInstance().getResourceAsStream(resource)
                var bufferedInputStream = BufferedInputStream.new(inputStream)
                return JR.methodReturn(PCClipWavPlayer.new(bufferedInputStream))
            }.try()
            if (jerror0 != null && !JR.isMethodReturn(jerror0)) {
                var e = JR.caught(jerror0)
                var logUtil = LogUtil.getInstance()
                var commonString = CommonStrings.getInstance()
                logUtil.put(commonString.EXCEPTION, AllBinaryMediaManager.THIS, AllBinaryMediaManager.CREATE_PLAYER, e)
                return NoPlayer.NO_PLAYER
            }
            if (JR.isMethodReturn(jerror0)) return jerror0.value
        } else {
            return NoPlayer.NO_PLAYER
        }
    }
    

    static createPlayerFromInputStream(stream, type) {
        Fiber.abort(MediaException.new("No Impl"))
    }
    

    static playTone(frequency, time, volume) {
        Fiber.abort(MediaException.new("No Impl"))
    }
    

    static isInitialized() {
        return true
    }
}

import "../../../../java/io/BufferedInputStream" for BufferedInputStream
import "../../../../java/io/ByteArrayInputStream" for ByteArrayInputStream
import "../../../../javax/microedition/media/Manager" for Manager
import "../../../../javax/microedition/media/MediaException" for MediaException
import "../../../../org/allbinary/TsUtil" for TsUtil
import "../../../../org/allbinary/audio/AudioContentTypeDataFactory" for AudioContentTypeDataFactory
import "../../../../org/allbinary/data/resource/ResourceUtil" for ResourceUtil
import "../../../../org/allbinary/game/configuration/feature/Features" for Features
import "../../../../org/allbinary/game/configuration/feature/GameFeatureFactory" for GameFeatureFactory
import "../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" for ProgressCanvasFactory
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "./Sounds" for Sounds
import "./NoPlayer" for NoPlayer
import "./PCClipWavPlayer" for PCClipWavPlayer

