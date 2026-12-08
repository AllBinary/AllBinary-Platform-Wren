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
// package org.allbinary.game.displayable.canvas

import "../../../../../allbinary_java" for JObject, JException, JR, Exception, RuntimeException
import "./AllBinaryGameCanvas" for AllBinaryGameCanvas

class NullGameCanvas is AllBinaryGameCanvas {
  javaClassName { "org.allbinary.game.displayable.canvas.NullGameCanvas" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = NullUtil.getInstance().NULL_OBJECT
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
    static NO_GAME { "No Background Game" }
    static TYPE { 1 }
  static id { AllBinaryGameCanvas.id }
  static id=(v) { AllBinaryGameCanvas.id = v }
  static UP { AllBinaryGameCanvas.UP }
  static UP=(v) { AllBinaryGameCanvas.UP = v }
  static DOWN { AllBinaryGameCanvas.DOWN }
  static DOWN=(v) { AllBinaryGameCanvas.DOWN = v }
  static LEFT { AllBinaryGameCanvas.LEFT }
  static LEFT=(v) { AllBinaryGameCanvas.LEFT = v }
  static RIGHT { AllBinaryGameCanvas.RIGHT }
  static RIGHT=(v) { AllBinaryGameCanvas.RIGHT = v }
  static FIRE { AllBinaryGameCanvas.FIRE }
  static FIRE=(v) { AllBinaryGameCanvas.FIRE = v }
  static GAME_A { AllBinaryGameCanvas.GAME_A }
  static GAME_A=(v) { AllBinaryGameCanvas.GAME_A = v }
  static GAME_B { AllBinaryGameCanvas.GAME_B }
  static GAME_B=(v) { AllBinaryGameCanvas.GAME_B = v }
  static GAME_C { AllBinaryGameCanvas.GAME_C }
  static GAME_C=(v) { AllBinaryGameCanvas.GAME_C = v }
  static GAME_D { AllBinaryGameCanvas.GAME_D }
  static GAME_D=(v) { AllBinaryGameCanvas.GAME_D = v }
  static KEY_NUM0 { AllBinaryGameCanvas.KEY_NUM0 }
  static KEY_NUM0=(v) { AllBinaryGameCanvas.KEY_NUM0 = v }
  static KEY_NUM1 { AllBinaryGameCanvas.KEY_NUM1 }
  static KEY_NUM1=(v) { AllBinaryGameCanvas.KEY_NUM1 = v }
  static KEY_NUM2 { AllBinaryGameCanvas.KEY_NUM2 }
  static KEY_NUM2=(v) { AllBinaryGameCanvas.KEY_NUM2 = v }
  static KEY_NUM3 { AllBinaryGameCanvas.KEY_NUM3 }
  static KEY_NUM3=(v) { AllBinaryGameCanvas.KEY_NUM3 = v }
  static KEY_NUM4 { AllBinaryGameCanvas.KEY_NUM4 }
  static KEY_NUM4=(v) { AllBinaryGameCanvas.KEY_NUM4 = v }
  static KEY_NUM5 { AllBinaryGameCanvas.KEY_NUM5 }
  static KEY_NUM5=(v) { AllBinaryGameCanvas.KEY_NUM5 = v }
  static KEY_NUM6 { AllBinaryGameCanvas.KEY_NUM6 }
  static KEY_NUM6=(v) { AllBinaryGameCanvas.KEY_NUM6 = v }
  static KEY_NUM7 { AllBinaryGameCanvas.KEY_NUM7 }
  static KEY_NUM7=(v) { AllBinaryGameCanvas.KEY_NUM7 = v }
  static KEY_NUM8 { AllBinaryGameCanvas.KEY_NUM8 }
  static KEY_NUM8=(v) { AllBinaryGameCanvas.KEY_NUM8 = v }
  static KEY_NUM9 { AllBinaryGameCanvas.KEY_NUM9 }
  static KEY_NUM9=(v) { AllBinaryGameCanvas.KEY_NUM9 = v }
  static KEY_STAR { AllBinaryGameCanvas.KEY_STAR }
  static KEY_STAR=(v) { AllBinaryGameCanvas.KEY_STAR = v }
  static KEY_POUND { AllBinaryGameCanvas.KEY_POUND }
  static KEY_POUND=(v) { AllBinaryGameCanvas.KEY_POUND = v }
  static TOOLTIP_LIMIT { AllBinaryGameCanvas.TOOLTIP_LIMIT }
  static TOOLTIP_LIMIT=(v) { AllBinaryGameCanvas.TOOLTIP_LIMIT = v }
  static DISPOSED { AllBinaryGameCanvas.DISPOSED }
  static DISPOSED=(v) { AllBinaryGameCanvas.DISPOSED = v }
  static CANVAS { AllBinaryGameCanvas.CANVAS }
  static CANVAS=(v) { AllBinaryGameCanvas.CANVAS = v }
  static KEYED_DATA { AllBinaryGameCanvas.KEYED_DATA }
  static KEYED_DATA=(v) { AllBinaryGameCanvas.KEYED_DATA = v }
  static DISABLED { AllBinaryGameCanvas.DISABLED }
  static DISABLED=(v) { AllBinaryGameCanvas.DISABLED = v }
  static HIDDEN { AllBinaryGameCanvas.HIDDEN }
  static HIDDEN=(v) { AllBinaryGameCanvas.HIDDEN = v }
  static LAYOUT_NEEDED { AllBinaryGameCanvas.LAYOUT_NEEDED }
  static LAYOUT_NEEDED=(v) { AllBinaryGameCanvas.LAYOUT_NEEDED = v }
  static LAYOUT_CHANGED { AllBinaryGameCanvas.LAYOUT_CHANGED }
  static LAYOUT_CHANGED=(v) { AllBinaryGameCanvas.LAYOUT_CHANGED = v }
  static LAYOUT_CHILD { AllBinaryGameCanvas.LAYOUT_CHILD }
  static LAYOUT_CHILD=(v) { AllBinaryGameCanvas.LAYOUT_CHILD = v }
  static THEME_BACKGROUND { AllBinaryGameCanvas.THEME_BACKGROUND }
  static THEME_BACKGROUND=(v) { AllBinaryGameCanvas.THEME_BACKGROUND = v }
  static DRAW_BACKGROUND { AllBinaryGameCanvas.DRAW_BACKGROUND }
  static DRAW_BACKGROUND=(v) { AllBinaryGameCanvas.DRAW_BACKGROUND = v }
  static PARENT_BACKGROUND { AllBinaryGameCanvas.PARENT_BACKGROUND }
  static PARENT_BACKGROUND=(v) { AllBinaryGameCanvas.PARENT_BACKGROUND = v }
  static RELEASED { AllBinaryGameCanvas.RELEASED }
  static RELEASED=(v) { AllBinaryGameCanvas.RELEASED = v }
  static DISPOSE_SENT { AllBinaryGameCanvas.DISPOSE_SENT }
  static DISPOSE_SENT=(v) { AllBinaryGameCanvas.DISPOSE_SENT = v }
  static TRACK_MOUSE { AllBinaryGameCanvas.TRACK_MOUSE }
  static TRACK_MOUSE=(v) { AllBinaryGameCanvas.TRACK_MOUSE = v }
  static FOREIGN_HANDLE { AllBinaryGameCanvas.FOREIGN_HANDLE }
  static FOREIGN_HANDLE=(v) { AllBinaryGameCanvas.FOREIGN_HANDLE = v }
  static DRAG_DETECT { AllBinaryGameCanvas.DRAG_DETECT }
  static DRAG_DETECT=(v) { AllBinaryGameCanvas.DRAG_DETECT = v }
  static MOVE_OCCURRED { AllBinaryGameCanvas.MOVE_OCCURRED }
  static MOVE_OCCURRED=(v) { AllBinaryGameCanvas.MOVE_OCCURRED = v }
  static MOVE_DEFERRED { AllBinaryGameCanvas.MOVE_DEFERRED }
  static MOVE_DEFERRED=(v) { AllBinaryGameCanvas.MOVE_DEFERRED = v }
  static RESIZE_OCCURRED { AllBinaryGameCanvas.RESIZE_OCCURRED }
  static RESIZE_OCCURRED=(v) { AllBinaryGameCanvas.RESIZE_OCCURRED = v }
  static RESIZE_DEFERRED { AllBinaryGameCanvas.RESIZE_DEFERRED }
  static RESIZE_DEFERRED=(v) { AllBinaryGameCanvas.RESIZE_DEFERRED = v }
  static IGNORE_WM_CHANGEUISTATE { AllBinaryGameCanvas.IGNORE_WM_CHANGEUISTATE }
  static IGNORE_WM_CHANGEUISTATE=(v) { AllBinaryGameCanvas.IGNORE_WM_CHANGEUISTATE = v }
  static SKIN_NEEDED { AllBinaryGameCanvas.SKIN_NEEDED }
  static SKIN_NEEDED=(v) { AllBinaryGameCanvas.SKIN_NEEDED = v }
  static DEFAULT_WIDTH { AllBinaryGameCanvas.DEFAULT_WIDTH }
  static DEFAULT_WIDTH=(v) { AllBinaryGameCanvas.DEFAULT_WIDTH = v }
  static DEFAULT_HEIGHT { AllBinaryGameCanvas.DEFAULT_HEIGHT }
  static DEFAULT_HEIGHT=(v) { AllBinaryGameCanvas.DEFAULT_HEIGHT = v }
  static LRE { AllBinaryGameCanvas.LRE }
  static LRE=(v) { AllBinaryGameCanvas.LRE = v }
  static RLE { AllBinaryGameCanvas.RLE }
  static RLE=(v) { AllBinaryGameCanvas.RLE = v }
  static MAJOR { AllBinaryGameCanvas.MAJOR }
  static MAJOR=(v) { AllBinaryGameCanvas.MAJOR = v }
  static MINOR { AllBinaryGameCanvas.MINOR }
  static MINOR=(v) { AllBinaryGameCanvas.MINOR = v }
  static isMouseButtonDown { AllBinaryGameCanvas.isMouseButtonDown }
  static isMouseButtonDown=(v) { AllBinaryGameCanvas.isMouseButtonDown = v }
  runningNull { _runningNull }
  runningNull=(value) { _runningNull = value }

  initZeroes_NullGameCanvas() {
    _runningNull = false
  }
  initFields_NullGameCanvas() {
        _runningNull = true
  }
    

    static createNull() {
        var jerror0 = Fiber.new {
            return JR.methodReturn(NullGameCanvas.new(AllBinaryGameLayerManager.getNullInstance()))
        }.try()
        if (jerror0 != null && !JR.isMethodReturn(jerror0)) {
            var e = JR.caught(jerror0)
            LogUtil.getInstance().put(CommonStrings.getInstance().EXCEPTION, "NullGameCanvas", CommonStrings.getInstance().GET_INSTANCE, e)
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
        if (JR.isMethodReturn(jerror0)) return jerror0.value
    }
    

    static getInstance() {
        if ((NullGameCanvas.instance == NullUtil.getInstance().NULL_OBJECT)) {
            NullGameCanvas.instance = NullGameCanvas.createNull()
        }
        return NullGameCanvas.instance
    }
    

    static createCanvas(gameLayerManager) {
        var nullGameCanvas = NullGameCanvas.new(gameLayerManager)
        nullGameCanvas.setInitialized(true)
        nullGameCanvas.setTitle(NullGameCanvas.NO_GAME)
        return nullGameCanvas
    }
    
    construct new(gameLayerManager) {
    initZeroes_NullGameCanvas()
        super(NullCommandListener.NULL_COMMAND_LISTENER, gameLayerManager, NoHighScoresFactory.getInstance(), BasicBuildGameInitializerFactory.NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY, false)
        initFields_NullGameCanvas()
        super.setWait(1200)
    }
    

    isGameOver() {
        return false
    }
    

    setRunning(running) {
        _runningNull = running
    }
    

    isRunning() {
        return _runningNull
    }
    

    pause() {
        this.setPaused(true)
    }
    

    unPause() {
        this.setPaused(false)
    }
    

    initCommands(cmdListener) {
        this.removeAllCommands()
        this.setCommandListener(cmdListener)
    }
    

    buildGameInit(isProgress) {
    }
    

    draw(graphics) {
    }
    

    run() {
        var jerror1 = Fiber.new {
            this.logUtil.putF(this.commonStrings.START_RUNNABLE, this, this.commonStrings.RUN)
            this.logUtil.putF(this.commonStrings.END_RUNNABLE, this, this.commonStrings.RUN)
        }.try()
        if (jerror1 != null) {
            var e = JR.caught(jerror1)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e)
        }
    }
    

    getType() {
        return NullGameCanvas.TYPE
    }
}

import "../../../../../javax/microedition/lcdui/NullCommandListener" for NullCommandListener
import "../../../../../org/allbinary/game/init/BasicBuildGameInitializerFactory" for BasicBuildGameInitializerFactory
import "../../../../../org/allbinary/game/layer/AllBinaryGameLayerManager" for AllBinaryGameLayerManager
import "../../../../../org/allbinary/game/score/NoHighScoresFactory" for NoHighScoresFactory
import "../../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../../org/allbinary/string/CommonStrings" for CommonStrings

