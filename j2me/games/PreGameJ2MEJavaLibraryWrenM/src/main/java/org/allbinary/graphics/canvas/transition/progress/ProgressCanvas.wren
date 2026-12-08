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
// package org.allbinary.graphics.canvas.transition.progress

import "../../../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../../../org/allbinary/canvas/RunnableCanvas" for RunnableCanvas

class ProgressCanvas is RunnableCanvas {
  javaClassName { "org.allbinary.graphics.canvas.transition.progress.ProgressCanvas" }

  static UP { RunnableCanvas.UP }
  static UP=(v) { RunnableCanvas.UP = v }
  static DOWN { RunnableCanvas.DOWN }
  static DOWN=(v) { RunnableCanvas.DOWN = v }
  static LEFT { RunnableCanvas.LEFT }
  static LEFT=(v) { RunnableCanvas.LEFT = v }
  static RIGHT { RunnableCanvas.RIGHT }
  static RIGHT=(v) { RunnableCanvas.RIGHT = v }
  static FIRE { RunnableCanvas.FIRE }
  static FIRE=(v) { RunnableCanvas.FIRE = v }
  static GAME_A { RunnableCanvas.GAME_A }
  static GAME_A=(v) { RunnableCanvas.GAME_A = v }
  static GAME_B { RunnableCanvas.GAME_B }
  static GAME_B=(v) { RunnableCanvas.GAME_B = v }
  static GAME_C { RunnableCanvas.GAME_C }
  static GAME_C=(v) { RunnableCanvas.GAME_C = v }
  static GAME_D { RunnableCanvas.GAME_D }
  static GAME_D=(v) { RunnableCanvas.GAME_D = v }
  static KEY_NUM0 { RunnableCanvas.KEY_NUM0 }
  static KEY_NUM0=(v) { RunnableCanvas.KEY_NUM0 = v }
  static KEY_NUM1 { RunnableCanvas.KEY_NUM1 }
  static KEY_NUM1=(v) { RunnableCanvas.KEY_NUM1 = v }
  static KEY_NUM2 { RunnableCanvas.KEY_NUM2 }
  static KEY_NUM2=(v) { RunnableCanvas.KEY_NUM2 = v }
  static KEY_NUM3 { RunnableCanvas.KEY_NUM3 }
  static KEY_NUM3=(v) { RunnableCanvas.KEY_NUM3 = v }
  static KEY_NUM4 { RunnableCanvas.KEY_NUM4 }
  static KEY_NUM4=(v) { RunnableCanvas.KEY_NUM4 = v }
  static KEY_NUM5 { RunnableCanvas.KEY_NUM5 }
  static KEY_NUM5=(v) { RunnableCanvas.KEY_NUM5 = v }
  static KEY_NUM6 { RunnableCanvas.KEY_NUM6 }
  static KEY_NUM6=(v) { RunnableCanvas.KEY_NUM6 = v }
  static KEY_NUM7 { RunnableCanvas.KEY_NUM7 }
  static KEY_NUM7=(v) { RunnableCanvas.KEY_NUM7 = v }
  static KEY_NUM8 { RunnableCanvas.KEY_NUM8 }
  static KEY_NUM8=(v) { RunnableCanvas.KEY_NUM8 = v }
  static KEY_NUM9 { RunnableCanvas.KEY_NUM9 }
  static KEY_NUM9=(v) { RunnableCanvas.KEY_NUM9 = v }
  static KEY_STAR { RunnableCanvas.KEY_STAR }
  static KEY_STAR=(v) { RunnableCanvas.KEY_STAR = v }
  static KEY_POUND { RunnableCanvas.KEY_POUND }
  static KEY_POUND=(v) { RunnableCanvas.KEY_POUND = v }
  static TYPE { RunnableCanvas.TYPE }
  static TYPE=(v) { RunnableCanvas.TYPE = v }
  static TOOLTIP_LIMIT { RunnableCanvas.TOOLTIP_LIMIT }
  static TOOLTIP_LIMIT=(v) { RunnableCanvas.TOOLTIP_LIMIT = v }
  static DISPOSED { RunnableCanvas.DISPOSED }
  static DISPOSED=(v) { RunnableCanvas.DISPOSED = v }
  static CANVAS { RunnableCanvas.CANVAS }
  static CANVAS=(v) { RunnableCanvas.CANVAS = v }
  static KEYED_DATA { RunnableCanvas.KEYED_DATA }
  static KEYED_DATA=(v) { RunnableCanvas.KEYED_DATA = v }
  static DISABLED { RunnableCanvas.DISABLED }
  static DISABLED=(v) { RunnableCanvas.DISABLED = v }
  static HIDDEN { RunnableCanvas.HIDDEN }
  static HIDDEN=(v) { RunnableCanvas.HIDDEN = v }
  static LAYOUT_NEEDED { RunnableCanvas.LAYOUT_NEEDED }
  static LAYOUT_NEEDED=(v) { RunnableCanvas.LAYOUT_NEEDED = v }
  static LAYOUT_CHANGED { RunnableCanvas.LAYOUT_CHANGED }
  static LAYOUT_CHANGED=(v) { RunnableCanvas.LAYOUT_CHANGED = v }
  static LAYOUT_CHILD { RunnableCanvas.LAYOUT_CHILD }
  static LAYOUT_CHILD=(v) { RunnableCanvas.LAYOUT_CHILD = v }
  static THEME_BACKGROUND { RunnableCanvas.THEME_BACKGROUND }
  static THEME_BACKGROUND=(v) { RunnableCanvas.THEME_BACKGROUND = v }
  static DRAW_BACKGROUND { RunnableCanvas.DRAW_BACKGROUND }
  static DRAW_BACKGROUND=(v) { RunnableCanvas.DRAW_BACKGROUND = v }
  static PARENT_BACKGROUND { RunnableCanvas.PARENT_BACKGROUND }
  static PARENT_BACKGROUND=(v) { RunnableCanvas.PARENT_BACKGROUND = v }
  static RELEASED { RunnableCanvas.RELEASED }
  static RELEASED=(v) { RunnableCanvas.RELEASED = v }
  static DISPOSE_SENT { RunnableCanvas.DISPOSE_SENT }
  static DISPOSE_SENT=(v) { RunnableCanvas.DISPOSE_SENT = v }
  static TRACK_MOUSE { RunnableCanvas.TRACK_MOUSE }
  static TRACK_MOUSE=(v) { RunnableCanvas.TRACK_MOUSE = v }
  static FOREIGN_HANDLE { RunnableCanvas.FOREIGN_HANDLE }
  static FOREIGN_HANDLE=(v) { RunnableCanvas.FOREIGN_HANDLE = v }
  static DRAG_DETECT { RunnableCanvas.DRAG_DETECT }
  static DRAG_DETECT=(v) { RunnableCanvas.DRAG_DETECT = v }
  static MOVE_OCCURRED { RunnableCanvas.MOVE_OCCURRED }
  static MOVE_OCCURRED=(v) { RunnableCanvas.MOVE_OCCURRED = v }
  static MOVE_DEFERRED { RunnableCanvas.MOVE_DEFERRED }
  static MOVE_DEFERRED=(v) { RunnableCanvas.MOVE_DEFERRED = v }
  static RESIZE_OCCURRED { RunnableCanvas.RESIZE_OCCURRED }
  static RESIZE_OCCURRED=(v) { RunnableCanvas.RESIZE_OCCURRED = v }
  static RESIZE_DEFERRED { RunnableCanvas.RESIZE_DEFERRED }
  static RESIZE_DEFERRED=(v) { RunnableCanvas.RESIZE_DEFERRED = v }
  static IGNORE_WM_CHANGEUISTATE { RunnableCanvas.IGNORE_WM_CHANGEUISTATE }
  static IGNORE_WM_CHANGEUISTATE=(v) { RunnableCanvas.IGNORE_WM_CHANGEUISTATE = v }
  static SKIN_NEEDED { RunnableCanvas.SKIN_NEEDED }
  static SKIN_NEEDED=(v) { RunnableCanvas.SKIN_NEEDED = v }
  static DEFAULT_WIDTH { RunnableCanvas.DEFAULT_WIDTH }
  static DEFAULT_WIDTH=(v) { RunnableCanvas.DEFAULT_WIDTH = v }
  static DEFAULT_HEIGHT { RunnableCanvas.DEFAULT_HEIGHT }
  static DEFAULT_HEIGHT=(v) { RunnableCanvas.DEFAULT_HEIGHT = v }
  static LRE { RunnableCanvas.LRE }
  static LRE=(v) { RunnableCanvas.LRE = v }
  static RLE { RunnableCanvas.RLE }
  static RLE=(v) { RunnableCanvas.RLE = v }
  static MAJOR { RunnableCanvas.MAJOR }
  static MAJOR=(v) { RunnableCanvas.MAJOR = v }
  static MINOR { RunnableCanvas.MINOR }
  static MINOR=(v) { RunnableCanvas.MINOR = v }
  static isMouseButtonDown { RunnableCanvas.isMouseButtonDown }
  static isMouseButtonDown=(v) { RunnableCanvas.isMouseButtonDown = v }
  hasPainted { _hasPainted }
  hasPainted=(value) { _hasPainted = value }
  backgroundBasicColor { _backgroundBasicColor }
  backgroundBasicColor=(value) { _backgroundBasicColor = value }
  GAUGE_PAINTABLE { _GAUGE_PAINTABLE }
  GAUGE_PAINTABLE=(value) { _GAUGE_PAINTABLE = value }
  maxValue { _maxValue }
  maxValue=(value) { _maxValue = value }
  gauge { _gauge }
  gauge=(value) { _gauge = value }
  TEXT { _TEXT }
  TEXT=(value) { _TEXT = value }
  updateMyFontProcessor { _updateMyFontProcessor }
  updateMyFontProcessor=(value) { _updateMyFontProcessor = value }
  myFontProcessor { _myFontProcessor }
  myFontProcessor=(value) { _myFontProcessor = value }
  allbinaryMidlet { _allbinaryMidlet }
  allbinaryMidlet=(value) { _allbinaryMidlet = value }
  value { _value }
  value=(value) { _value = value }
  text { _text }
  text=(value) { _text = value }
  background { _background }
  background=(value) { _background = value }
  paintable { _paintable }
  paintable=(value) { _paintable = value }
  inProgress { _inProgress }
  inProgress=(value) { _inProgress = value }
  IN_GAME_PROCESSOR { _IN_GAME_PROCESSOR }
  IN_GAME_PROCESSOR=(value) { _IN_GAME_PROCESSOR = value }
  inGameProcessor { _inGameProcessor }
  inGameProcessor=(value) { _inGameProcessor = value }
  progressEndListener { _progressEndListener }
  progressEndListener=(value) { _progressEndListener = value }
  backgroundLabel { _backgroundLabel }
  backgroundLabel=(value) { _backgroundLabel = value }
  START_BACKGROUND { _START_BACKGROUND }
  START_BACKGROUND=(value) { _START_BACKGROUND = value }
  ADD_PORTION { _ADD_PORTION }
  ADD_PORTION=(value) { _ADD_PORTION = value }
  ADD_EARLY_PORTION { _ADD_EARLY_PORTION }
  ADD_EARLY_PORTION=(value) { _ADD_EARLY_PORTION = value }

  initZeroes_ProgressCanvas() {
    _hasPainted = false
    _backgroundBasicColor = null
    _GAUGE_PAINTABLE = null
    _maxValue = 0.0
    _gauge = null
    _TEXT = null
    _updateMyFontProcessor = null
    _myFontProcessor = null
    _allbinaryMidlet = null
    _value = 0.0
    _text = null
    _background = false
    _paintable = null
    _inProgress = false
    _IN_GAME_PROCESSOR = null
    _inGameProcessor = null
    _progressEndListener = null
    _backgroundLabel = null
    _START_BACKGROUND = null
    _ADD_PORTION = null
    _ADD_EARLY_PORTION = null
  }
  initFields_ProgressCanvas() {
        
        
        _GAUGE_PAINTABLE = ProgressPaintable.new(this)
        _maxValue = 100.0
        
        _TEXT = this.commonStrings.LOADING
        _updateMyFontProcessor = UpdateMyFontProcessor.new(this)
        _myFontProcessor = _updateMyFontProcessor
        _allbinaryMidlet = AllBinaryMidlet.getNullInstance()
        
        _text = _TEXT
        _background = true
        _paintable = _GAUGE_PAINTABLE
        _inProgress = false
        _IN_GAME_PROCESSOR = ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1.new()
        _inGameProcessor = Processor.getInstance()
        _progressEndListener = ProgressEndListener.instance
        _backgroundLabel = "Background AI Game Loading..."
        _START_BACKGROUND = "startBackground"
        _ADD_PORTION = "addPortion"
        _ADD_EARLY_PORTION = "addEarlyPortion"
  }
    
    construct new(title, backgroundBasicColor, foregroundBasicColor) {
    initZeroes_ProgressCanvas()
        super(NullCommandListener.NULL_COMMAND_LISTENER, CanvasStrings.getInstance().EMPTY_CHILD_NAME_LIST, false)
        initFields_ProgressCanvas()
        _backgroundBasicColor = backgroundBasicColor
        _gauge = ABCustomGaugeItem.new(StringUtil.getInstance().EMPTY_STRING, JR.i32(JR.d2i(_maxValue)), 0, backgroundBasicColor, foregroundBasicColor)
    }
    

    updateMeasurement(graphics) {
        var font = graphics.getFont()
        _gauge.setHeight(JR.i32(font.getHeight() + 2))
        _myFontProcessor = MyFontProcessor.getInstance()
    }
    

    init(gameMidlet) {
        _allbinaryMidlet = gameMidlet
    }
    

    update(graphics) {
        if (graphics != null && !JR.matchesType(graphics, "Graphics")) return super(graphics)
    }
    

    initCommands(cmdListener) {
    }
    

    getMaxValue() {
        return _maxValue
    }
    

    start() {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.START_METHOD_NAME)
        this.setBackground(true)
        _gauge.setHeight(30)
        _gauge.setLabel(this.commonStrings.PLEASE_WAIT)
        this.setText(_TEXT)
        this.setValue(0)
        _inGameProcessor = Processor.getInstance()
        _paintable = _GAUGE_PAINTABLE
        _inProgress = true
    }
    

    startBackground(background) {
        this.logUtil.putF(this.commonStrings.START, this, _START_BACKGROUND)
        this.setBackground(background)
        _myFontProcessor = _updateMyFontProcessor
        _gauge.setLabel(_backgroundLabel)
        this.setText(_TEXT)
        this.setValue(0)
        _inGameProcessor = Processor.getInstance()
        _paintable = _GAUGE_PAINTABLE
    }
    

    endActual() {
        _allbinaryMidlet.commandAction(GameCommandsFactory.getInstance().SHOW_GAME_CANVAS, NullCanvas.NULL_CANVAS)
        _inProgress = false
        this.inGame()
    }
    

    inGame() {
        _progressEndListener.onEndEvent()
        _inGameProcessor = _IN_GAME_PROCESSOR
    }
    

    end() {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.END_METHOD_NAME)
        _gauge.setValue(this.getMaxValue())
        this.endActual()
        _paintable = NullPaintable.getInstance()
    }
    

    endFromInitialLazyLoadingComplete() {
        _progressEndListener.onEndEvent()
        _gauge.setValue(this.getMaxValue())
        _inGameProcessor = _IN_GAME_PROCESSOR
    }
    

    isInGame() {
        if ((_inGameProcessor == _IN_GAME_PROCESSOR)) {
            return true
        }
        return false
    }
    

    endIfPaintedSinceStart() {
    }
    

    addEarlyPortion(value, text, index) {
        this.setText(JR.objectString(StringMaker.new().append(text).append(JR.objectString(SmallIntegerSingletonFactory.getInstance().getAt(index)))))
        _gauge.setValue((_gauge.getValue() + (this.getMaxValue() / value)))
    }
    

    addPortion(value, text, index) {
        this.setText(JR.objectString(StringMaker.new().append(text).append(JR.objectString(SmallIntegerSingletonFactory.getInstance().getAt(index)))))
        PreLogUtil.put(_text, this, _ADD_PORTION)
        _gauge.setValue((_gauge.getValue() + (this.getMaxValue() / value)))
    }
    

    addNormalPortion(value, text) {
        if ((_text != text)) {
            PreLogUtil.put(text, this, _ADD_PORTION)
        }
        this.setText(text)
        _gauge.setValue((_gauge.getValue() + (this.getMaxValue() / value)))
    }
    

    setValue(value) {
        _value = value
        _gauge.setValue(value)
    }
    

    paint(graphics) {
        _paintable.paint(graphics)
    }
    

    paint2(graphics) {
        _myFontProcessor.process(graphics)
        graphics.setColor(JR.intValue(_backgroundBasicColor))
        graphics.fillRect(0, 0, this.displayInfo.getLastWidth(), this.displayInfo.getLastHeight())
        _gauge.paintXY(graphics, 0, 0)
        _hasPainted = true
    }
    

    paintThreed(graphics) {
    }
    

    getValue() {
        return _value
    }
    

    setText(text) {
        _text = text
    }
    

    getText() {
        return _text
    }
    

    setBackground(background) {
        _background = background
    }
    

    isBackground() {
        return _background
    }
}

import "../../../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../../../javax/microedition/lcdui/NullCanvas" for NullCanvas
import "../../../../../../javax/microedition/lcdui/NullCommandListener" for NullCommandListener
import "../../../../../../org/allbinary/canvas/Processor" for Processor
import "../../../../../../org/allbinary/game/commands/GameCommandsFactory" for GameCommandsFactory
import "../../../../../../org/allbinary/graphics/displayable/CanvasStrings" for CanvasStrings
import "../../../../../../org/allbinary/graphics/font/MyFontProcessor" for MyFontProcessor
import "../../../../../../org/allbinary/graphics/font/UpdateMyFontProcessor" for UpdateMyFontProcessor
import "../../../../../../org/allbinary/graphics/form/item/ABCustomGaugeItem" for ABCustomGaugeItem
import "../../../../../../org/allbinary/graphics/paint/NullPaintable" for NullPaintable
import "../../../../../../org/allbinary/logic/communication/log/PreLogUtil" for PreLogUtil
import "../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../../../org/allbinary/midlet/AllBinaryMidlet" for AllBinaryMidlet
import "../../../../../../org/allbinary/thread/PathFindingThreadPool" for PathFindingThreadPool
import "./ProgressPaintable" for ProgressPaintable
import "./ProgressEndListener" for ProgressEndListener

class ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1 is Processor {
  javaClassName { "org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1" }

  static SINGLETON { Processor.SINGLETON }
  static SINGLETON=(v) { Processor.SINGLETON = v }
  pathFindingThreadPool { _pathFindingThreadPool }
  pathFindingThreadPool=(value) { _pathFindingThreadPool = value }

  initZeroes_ProgressCanvas_ProgressCanvas_Anon_IN_GA54ROCESSOR_1() {
    _pathFindingThreadPool = null
  }
  initFields_ProgressCanvas_ProgressCanvas_Anon_IN_GA54ROCESSOR_1() {
            
  }
        
        construct new() {
    initZeroes_ProgressCanvas_ProgressCanvas_Anon_IN_GA54ROCESSOR_1()
            super()
            initFields_ProgressCanvas_ProgressCanvas_Anon_IN_GA54ROCESSOR_1()
            _pathFindingThreadPool = PathFindingThreadPool.getInstance()
        }
        

        process() {
            _pathFindingThreadPool.runAPriorityTask()
        }
}

