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
// package org.allbinary.canvas

import "../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../org/allbinary/graphics/displayable/MyCanvas" for MyCanvas

class RunnableCanvas is MyCanvas {
  javaClassName { "org.allbinary.canvas.RunnableCanvas" }

  static UP { MyCanvas.UP }
  static UP=(v) { MyCanvas.UP = v }
  static DOWN { MyCanvas.DOWN }
  static DOWN=(v) { MyCanvas.DOWN = v }
  static LEFT { MyCanvas.LEFT }
  static LEFT=(v) { MyCanvas.LEFT = v }
  static RIGHT { MyCanvas.RIGHT }
  static RIGHT=(v) { MyCanvas.RIGHT = v }
  static FIRE { MyCanvas.FIRE }
  static FIRE=(v) { MyCanvas.FIRE = v }
  static GAME_A { MyCanvas.GAME_A }
  static GAME_A=(v) { MyCanvas.GAME_A = v }
  static GAME_B { MyCanvas.GAME_B }
  static GAME_B=(v) { MyCanvas.GAME_B = v }
  static GAME_C { MyCanvas.GAME_C }
  static GAME_C=(v) { MyCanvas.GAME_C = v }
  static GAME_D { MyCanvas.GAME_D }
  static GAME_D=(v) { MyCanvas.GAME_D = v }
  static KEY_NUM0 { MyCanvas.KEY_NUM0 }
  static KEY_NUM0=(v) { MyCanvas.KEY_NUM0 = v }
  static KEY_NUM1 { MyCanvas.KEY_NUM1 }
  static KEY_NUM1=(v) { MyCanvas.KEY_NUM1 = v }
  static KEY_NUM2 { MyCanvas.KEY_NUM2 }
  static KEY_NUM2=(v) { MyCanvas.KEY_NUM2 = v }
  static KEY_NUM3 { MyCanvas.KEY_NUM3 }
  static KEY_NUM3=(v) { MyCanvas.KEY_NUM3 = v }
  static KEY_NUM4 { MyCanvas.KEY_NUM4 }
  static KEY_NUM4=(v) { MyCanvas.KEY_NUM4 = v }
  static KEY_NUM5 { MyCanvas.KEY_NUM5 }
  static KEY_NUM5=(v) { MyCanvas.KEY_NUM5 = v }
  static KEY_NUM6 { MyCanvas.KEY_NUM6 }
  static KEY_NUM6=(v) { MyCanvas.KEY_NUM6 = v }
  static KEY_NUM7 { MyCanvas.KEY_NUM7 }
  static KEY_NUM7=(v) { MyCanvas.KEY_NUM7 = v }
  static KEY_NUM8 { MyCanvas.KEY_NUM8 }
  static KEY_NUM8=(v) { MyCanvas.KEY_NUM8 = v }
  static KEY_NUM9 { MyCanvas.KEY_NUM9 }
  static KEY_NUM9=(v) { MyCanvas.KEY_NUM9 = v }
  static KEY_STAR { MyCanvas.KEY_STAR }
  static KEY_STAR=(v) { MyCanvas.KEY_STAR = v }
  static KEY_POUND { MyCanvas.KEY_POUND }
  static KEY_POUND=(v) { MyCanvas.KEY_POUND = v }
  static TYPE { MyCanvas.TYPE }
  static TYPE=(v) { MyCanvas.TYPE = v }
  static TOOLTIP_LIMIT { MyCanvas.TOOLTIP_LIMIT }
  static TOOLTIP_LIMIT=(v) { MyCanvas.TOOLTIP_LIMIT = v }
  static DISPOSED { MyCanvas.DISPOSED }
  static DISPOSED=(v) { MyCanvas.DISPOSED = v }
  static CANVAS { MyCanvas.CANVAS }
  static CANVAS=(v) { MyCanvas.CANVAS = v }
  static KEYED_DATA { MyCanvas.KEYED_DATA }
  static KEYED_DATA=(v) { MyCanvas.KEYED_DATA = v }
  static DISABLED { MyCanvas.DISABLED }
  static DISABLED=(v) { MyCanvas.DISABLED = v }
  static HIDDEN { MyCanvas.HIDDEN }
  static HIDDEN=(v) { MyCanvas.HIDDEN = v }
  static LAYOUT_NEEDED { MyCanvas.LAYOUT_NEEDED }
  static LAYOUT_NEEDED=(v) { MyCanvas.LAYOUT_NEEDED = v }
  static LAYOUT_CHANGED { MyCanvas.LAYOUT_CHANGED }
  static LAYOUT_CHANGED=(v) { MyCanvas.LAYOUT_CHANGED = v }
  static LAYOUT_CHILD { MyCanvas.LAYOUT_CHILD }
  static LAYOUT_CHILD=(v) { MyCanvas.LAYOUT_CHILD = v }
  static THEME_BACKGROUND { MyCanvas.THEME_BACKGROUND }
  static THEME_BACKGROUND=(v) { MyCanvas.THEME_BACKGROUND = v }
  static DRAW_BACKGROUND { MyCanvas.DRAW_BACKGROUND }
  static DRAW_BACKGROUND=(v) { MyCanvas.DRAW_BACKGROUND = v }
  static PARENT_BACKGROUND { MyCanvas.PARENT_BACKGROUND }
  static PARENT_BACKGROUND=(v) { MyCanvas.PARENT_BACKGROUND = v }
  static RELEASED { MyCanvas.RELEASED }
  static RELEASED=(v) { MyCanvas.RELEASED = v }
  static DISPOSE_SENT { MyCanvas.DISPOSE_SENT }
  static DISPOSE_SENT=(v) { MyCanvas.DISPOSE_SENT = v }
  static TRACK_MOUSE { MyCanvas.TRACK_MOUSE }
  static TRACK_MOUSE=(v) { MyCanvas.TRACK_MOUSE = v }
  static FOREIGN_HANDLE { MyCanvas.FOREIGN_HANDLE }
  static FOREIGN_HANDLE=(v) { MyCanvas.FOREIGN_HANDLE = v }
  static DRAG_DETECT { MyCanvas.DRAG_DETECT }
  static DRAG_DETECT=(v) { MyCanvas.DRAG_DETECT = v }
  static MOVE_OCCURRED { MyCanvas.MOVE_OCCURRED }
  static MOVE_OCCURRED=(v) { MyCanvas.MOVE_OCCURRED = v }
  static MOVE_DEFERRED { MyCanvas.MOVE_DEFERRED }
  static MOVE_DEFERRED=(v) { MyCanvas.MOVE_DEFERRED = v }
  static RESIZE_OCCURRED { MyCanvas.RESIZE_OCCURRED }
  static RESIZE_OCCURRED=(v) { MyCanvas.RESIZE_OCCURRED = v }
  static RESIZE_DEFERRED { MyCanvas.RESIZE_DEFERRED }
  static RESIZE_DEFERRED=(v) { MyCanvas.RESIZE_DEFERRED = v }
  static IGNORE_WM_CHANGEUISTATE { MyCanvas.IGNORE_WM_CHANGEUISTATE }
  static IGNORE_WM_CHANGEUISTATE=(v) { MyCanvas.IGNORE_WM_CHANGEUISTATE = v }
  static SKIN_NEEDED { MyCanvas.SKIN_NEEDED }
  static SKIN_NEEDED=(v) { MyCanvas.SKIN_NEEDED = v }
  static DEFAULT_WIDTH { MyCanvas.DEFAULT_WIDTH }
  static DEFAULT_WIDTH=(v) { MyCanvas.DEFAULT_WIDTH = v }
  static DEFAULT_HEIGHT { MyCanvas.DEFAULT_HEIGHT }
  static DEFAULT_HEIGHT=(v) { MyCanvas.DEFAULT_HEIGHT = v }
  static LRE { MyCanvas.LRE }
  static LRE=(v) { MyCanvas.LRE = v }
  static RLE { MyCanvas.RLE }
  static RLE=(v) { MyCanvas.RLE = v }
  static MAJOR { MyCanvas.MAJOR }
  static MAJOR=(v) { MyCanvas.MAJOR = v }
  static MINOR { MyCanvas.MINOR }
  static MINOR=(v) { MyCanvas.MINOR = v }
  static isMouseButtonDown { MyCanvas.isMouseButtonDown }
  static isMouseButtonDown=(v) { MyCanvas.isMouseButtonDown = v }
  nullUtil { _nullUtil }
  nullUtil=(value) { _nullUtil = value }
  stdUtil { _stdUtil }
  stdUtil=(value) { _stdUtil = value }
  systemWrapper { _systemWrapper }
  systemWrapper=(value) { _systemWrapper = value }
  tsUtil { _tsUtil }
  tsUtil=(value) { _tsUtil = value }
  thread { _thread }
  thread=(value) { _thread = value }
  currentThread { _currentThread }
  currentThread=(value) { _currentThread = value }
  running { _running }
  running=(value) { _running = value }
  loopTimeHelper { _loopTimeHelper }
  loopTimeHelper=(value) { _loopTimeHelper = value }
  runnableCanvasRefreshHelper { _runnableCanvasRefreshHelper }
  runnableCanvasRefreshHelper=(value) { _runnableCanvasRefreshHelper = value }
  commonLabels { _commonLabels }
  commonLabels=(value) { _commonLabels = value }
  threadObjectUtil { _threadObjectUtil }
  threadObjectUtil=(value) { _threadObjectUtil = value }
  SET_RUNNING { _SET_RUNNING }
  SET_RUNNING=(value) { _SET_RUNNING = value }
  IS_RUNNING { _IS_RUNNING }
  IS_RUNNING=(value) { _IS_RUNNING = value }
  THREAD { _THREAD }
  THREAD=(value) { _THREAD = value }
  NOT_EQUAL { _NOT_EQUAL }
  NOT_EQUAL=(value) { _NOT_EQUAL = value }
  PAUSE_SLEEP { _PAUSE_SLEEP }
  PAUSE_SLEEP=(value) { _PAUSE_SLEEP = value }
  START_PAUSE { _START_PAUSE }
  START_PAUSE=(value) { _START_PAUSE = value }
  END_PAUSE { _END_PAUSE }
  END_PAUSE=(value) { _END_PAUSE = value }
  PROCESS_LOOP_SLEEP { _PROCESS_LOOP_SLEEP }
  PROCESS_LOOP_SLEEP=(value) { _PROCESS_LOOP_SLEEP = value }
  pauseWait { _pauseWait }
  pauseWait=(value) { _pauseWait = value }
  notified { _notified }
  notified=(value) { _notified = value }

  initZeroes_RunnableCanvas() {
    _nullUtil = null
    _stdUtil = null
    _systemWrapper = null
    _tsUtil = null
    _thread = null
    _currentThread = null
    _running = false
    _loopTimeHelper = null
    _runnableCanvasRefreshHelper = null
    _commonLabels = null
    _threadObjectUtil = null
    _SET_RUNNING = null
    _IS_RUNNING = null
    _THREAD = null
    _NOT_EQUAL = null
    _PAUSE_SLEEP = null
    _START_PAUSE = null
    _END_PAUSE = null
    _PROCESS_LOOP_SLEEP = null
    _pauseWait = 0
    _notified = false
  }
  initFields_RunnableCanvas() {
        _nullUtil = NullUtil.getInstance()
        _stdUtil = StdUtil.getInstance()
        _systemWrapper = ABSystemWrapper.getInstance()
        _tsUtil = TsUtil.getInstance()
        _thread = NullThread.NULL_THREAD
        _currentThread = NullThread.NULL_THREAD
        
        _loopTimeHelper = TimeDelayHelper.new(NullWaitGameRunnable.getInstance().WAIT)
        _runnableCanvasRefreshHelper = Processor.getInstance()
        _commonLabels = CommonLabels.getInstance()
        _threadObjectUtil = ThreadObjectUtil.getInstance()
        _SET_RUNNING = "setRunning"
        _IS_RUNNING = "isRunning"
        _THREAD = "Thread: "
        _NOT_EQUAL = " != "
        _PAUSE_SLEEP = "pause sleep"
        _START_PAUSE = "start pause - game thread sleep at: "
        _END_PAUSE = "end pause - game thread sleep at: "
        _PROCESS_LOOP_SLEEP = "processLoopSleep"
        _pauseWait = 0
        _notified = false
  }
    
    construct new(commandListener, childNameList, hasParam) {
    initZeroes_RunnableCanvas()
        super(CommonStrings.getInstance().UNKNOWN, childNameList)
        initFields_RunnableCanvas()
        this.logUtil.putF(JR.objectString(StringMaker.new().append("RunnableCanvas delay: ").appendint(_loopTimeHelper.delay)), this, this.commonStrings.CONSTRUCTOR)
        _runnableCanvasRefreshHelper = RunnableCanvasRefreshHelper.new(this)
        if ((commandListener != null)) {
            this.initCommands(commandListener)
        } else if (hasParam) {
            this.logUtil.putF("commandListener was null", this, "initCommands")
        }
    }
    

    initCommands(cmdListener) {
        this.logUtil.putF(this.commonStrings.NOT_IMPLEMENTED, this, "initCommands")
    }
    

    isMainCanvas() {
        if ((this.getCustomCommandListener() != null)) {
            return true
        } else {
            return false
        }
    }
    

    setThread(thread) {
        _thread = thread
    }
    

    setRunning(running) {
        _running = running
        if (!_running) {
            _thread = NullThread.NULL_THREAD
            if (true) {
                _threadObjectUtil.notifyObject(this)
            }
        }
        this.logUtil.putF(JR.objectString(StringMaker.new().append(_IS_RUNNING).appendboolean(_running)), this, _SET_RUNNING)
    }
    

    isRunning() {
        if ((_thread == _currentThread)) {
            return _running
        } else {
            var stringBuffer = StringMaker.new()
            stringBuffer.append(_THREAD)
            if ((_thread != null)) {
                stringBuffer.append(JR.objectString(_thread))
            }
            stringBuffer.append(_NOT_EQUAL)
            if ((_currentThread != null)) {
                stringBuffer.append(StringUtil.getInstance().toString(_currentThread))
            }
            this.logUtil.putF(JR.objectString(stringBuffer), this, _IS_RUNNING)
            return false
        }
    }
    

    getLoopTimeHelperP() {
        return _loopTimeHelper
    }
    

    setWait(wait) {
        _loopTimeHelper.delay = wait
        _pauseWait = JR.i32(wait * 3)
        this.logUtil.putF(JR.objectString(StringMaker.new().append("setWait - delay: ").appendint(_loopTimeHelper.delay)), this, this.commonStrings.CONSTRUCTOR)
    }
    

    getWait() {
        return _loopTimeHelper.delay
    }
    

    setCurrentThread() {
        _currentThread = Thread.currentThread()
    }
    

    setCurrentThreadFake() {
        _currentThread = _thread
    }
    

    showNotify() {
        var jerror0 = Fiber.new {
            this.stopWaiting()
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "showNotify", e)
        }
    }
    

    stopWaiting() {
        _notified = true
        if (true) {
            _threadObjectUtil.notifyObject(this)
        }
        this.repaint()
    }
    

    waitOnNotify(wait) {
        if (!_notified) {
            if ((wait > 0)) {
                _threadObjectUtil.waitObjectFor(this, wait)
            } else {
                _threadObjectUtil.waitObject(this)
            }
        }
    }
    

    processSleep() {
        Thread.sleep(_pauseWait)
    }
    

    isPausable() {
        return false
    }
    

    processGameSleep(sleep) {
        Thread.sleep(sleep)
    }
    

    processLoopSleep() {
        _runnableCanvasRefreshHelper.process()
        if (this.isPaused()) {
            var stringMaker = StringMaker.new()
            if ((this.isRunning() && !this.isSingleThread())) {
                stringMaker.delete(0, JR.length(stringMaker))
                var currentTimeMillis = _systemWrapper.currentTimeMillis()
                this.logUtil.putF(JR.objectString(stringMaker.append(_START_PAUSE).appendlong(currentTimeMillis).append(_PAUSE_SLEEP).appendlong(_pauseWait)), this, _PROCESS_LOOP_SLEEP)
                while (((this.isPaused() && this.isRunning()) && !this.isSingleThread())) {
                    this.processSleep()
                    if (!this.isPausable()) {
                        stringMaker.delete(0, JR.length(stringMaker))
                        this.logUtil.putF(JR.objectString(stringMaker.append(_END_PAUSE).appendlong(currentTimeMillis)), this, _PROCESS_LOOP_SLEEP)
                        return
                    }
                }
            }
        }
        var elapsedTime = _loopTimeHelper.getElapsedTNT()
        var wait = _loopTimeHelper.delay
        if ((elapsedTime > wait)) {
            elapsedTime = wait
        } else {
            this.processGameSleep(JR.i32(wait - elapsedTime))
        }
    }
    

    isSingleThread() {
        return false
    }
    

    run() {
        this.setCurrentThread()
    }
    

    end2() {
    }
    

    getType() {
        return -1
    }
}

import "../../../org/allbinary/TsUtil" for TsUtil
import "../../../org/allbinary/game/displayable/canvas/NullWaitGameRunnable" for NullWaitGameRunnable
import "../../../org/allbinary/logic/ABSystemWrapper" for ABSystemWrapper
import "../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../org/allbinary/logic/StdUtil" for StdUtil
import "../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../org/allbinary/string/CommonLabels" for CommonLabels
import "../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../org/allbinary/thread/NullThread" for NullThread
import "../../../org/allbinary/thread/ThreadObjectUtil" for ThreadObjectUtil
import "../../../org/allbinary/time/TimeDelayHelper" for TimeDelayHelper
import "../../../java/lang/Thread" for Thread
import "./Processor" for Processor
import "./RunnableCanvasRefreshHelper" for RunnableCanvasRefreshHelper

