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
// package org.allbinary.game.score.displayable

import "../../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../../org/allbinary/game/displayable/canvas/GameCommandCanvas" for GameCommandCanvas

class HighScoresCanvas is GameCommandCanvas {
  javaClassName { "org.allbinary.game.score.displayable.HighScoresCanvas" }

    static NAME { "HighScoresCanvas" }
  static id { GameCommandCanvas.id }
  static id=(v) { GameCommandCanvas.id = v }
  static UP { GameCommandCanvas.UP }
  static UP=(v) { GameCommandCanvas.UP = v }
  static DOWN { GameCommandCanvas.DOWN }
  static DOWN=(v) { GameCommandCanvas.DOWN = v }
  static LEFT { GameCommandCanvas.LEFT }
  static LEFT=(v) { GameCommandCanvas.LEFT = v }
  static RIGHT { GameCommandCanvas.RIGHT }
  static RIGHT=(v) { GameCommandCanvas.RIGHT = v }
  static FIRE { GameCommandCanvas.FIRE }
  static FIRE=(v) { GameCommandCanvas.FIRE = v }
  static GAME_A { GameCommandCanvas.GAME_A }
  static GAME_A=(v) { GameCommandCanvas.GAME_A = v }
  static GAME_B { GameCommandCanvas.GAME_B }
  static GAME_B=(v) { GameCommandCanvas.GAME_B = v }
  static GAME_C { GameCommandCanvas.GAME_C }
  static GAME_C=(v) { GameCommandCanvas.GAME_C = v }
  static GAME_D { GameCommandCanvas.GAME_D }
  static GAME_D=(v) { GameCommandCanvas.GAME_D = v }
  static KEY_NUM0 { GameCommandCanvas.KEY_NUM0 }
  static KEY_NUM0=(v) { GameCommandCanvas.KEY_NUM0 = v }
  static KEY_NUM1 { GameCommandCanvas.KEY_NUM1 }
  static KEY_NUM1=(v) { GameCommandCanvas.KEY_NUM1 = v }
  static KEY_NUM2 { GameCommandCanvas.KEY_NUM2 }
  static KEY_NUM2=(v) { GameCommandCanvas.KEY_NUM2 = v }
  static KEY_NUM3 { GameCommandCanvas.KEY_NUM3 }
  static KEY_NUM3=(v) { GameCommandCanvas.KEY_NUM3 = v }
  static KEY_NUM4 { GameCommandCanvas.KEY_NUM4 }
  static KEY_NUM4=(v) { GameCommandCanvas.KEY_NUM4 = v }
  static KEY_NUM5 { GameCommandCanvas.KEY_NUM5 }
  static KEY_NUM5=(v) { GameCommandCanvas.KEY_NUM5 = v }
  static KEY_NUM6 { GameCommandCanvas.KEY_NUM6 }
  static KEY_NUM6=(v) { GameCommandCanvas.KEY_NUM6 = v }
  static KEY_NUM7 { GameCommandCanvas.KEY_NUM7 }
  static KEY_NUM7=(v) { GameCommandCanvas.KEY_NUM7 = v }
  static KEY_NUM8 { GameCommandCanvas.KEY_NUM8 }
  static KEY_NUM8=(v) { GameCommandCanvas.KEY_NUM8 = v }
  static KEY_NUM9 { GameCommandCanvas.KEY_NUM9 }
  static KEY_NUM9=(v) { GameCommandCanvas.KEY_NUM9 = v }
  static KEY_STAR { GameCommandCanvas.KEY_STAR }
  static KEY_STAR=(v) { GameCommandCanvas.KEY_STAR = v }
  static KEY_POUND { GameCommandCanvas.KEY_POUND }
  static KEY_POUND=(v) { GameCommandCanvas.KEY_POUND = v }
  static TYPE { GameCommandCanvas.TYPE }
  static TYPE=(v) { GameCommandCanvas.TYPE = v }
  static TOOLTIP_LIMIT { GameCommandCanvas.TOOLTIP_LIMIT }
  static TOOLTIP_LIMIT=(v) { GameCommandCanvas.TOOLTIP_LIMIT = v }
  static DISPOSED { GameCommandCanvas.DISPOSED }
  static DISPOSED=(v) { GameCommandCanvas.DISPOSED = v }
  static CANVAS { GameCommandCanvas.CANVAS }
  static CANVAS=(v) { GameCommandCanvas.CANVAS = v }
  static KEYED_DATA { GameCommandCanvas.KEYED_DATA }
  static KEYED_DATA=(v) { GameCommandCanvas.KEYED_DATA = v }
  static DISABLED { GameCommandCanvas.DISABLED }
  static DISABLED=(v) { GameCommandCanvas.DISABLED = v }
  static HIDDEN { GameCommandCanvas.HIDDEN }
  static HIDDEN=(v) { GameCommandCanvas.HIDDEN = v }
  static LAYOUT_NEEDED { GameCommandCanvas.LAYOUT_NEEDED }
  static LAYOUT_NEEDED=(v) { GameCommandCanvas.LAYOUT_NEEDED = v }
  static LAYOUT_CHANGED { GameCommandCanvas.LAYOUT_CHANGED }
  static LAYOUT_CHANGED=(v) { GameCommandCanvas.LAYOUT_CHANGED = v }
  static LAYOUT_CHILD { GameCommandCanvas.LAYOUT_CHILD }
  static LAYOUT_CHILD=(v) { GameCommandCanvas.LAYOUT_CHILD = v }
  static THEME_BACKGROUND { GameCommandCanvas.THEME_BACKGROUND }
  static THEME_BACKGROUND=(v) { GameCommandCanvas.THEME_BACKGROUND = v }
  static DRAW_BACKGROUND { GameCommandCanvas.DRAW_BACKGROUND }
  static DRAW_BACKGROUND=(v) { GameCommandCanvas.DRAW_BACKGROUND = v }
  static PARENT_BACKGROUND { GameCommandCanvas.PARENT_BACKGROUND }
  static PARENT_BACKGROUND=(v) { GameCommandCanvas.PARENT_BACKGROUND = v }
  static RELEASED { GameCommandCanvas.RELEASED }
  static RELEASED=(v) { GameCommandCanvas.RELEASED = v }
  static DISPOSE_SENT { GameCommandCanvas.DISPOSE_SENT }
  static DISPOSE_SENT=(v) { GameCommandCanvas.DISPOSE_SENT = v }
  static TRACK_MOUSE { GameCommandCanvas.TRACK_MOUSE }
  static TRACK_MOUSE=(v) { GameCommandCanvas.TRACK_MOUSE = v }
  static FOREIGN_HANDLE { GameCommandCanvas.FOREIGN_HANDLE }
  static FOREIGN_HANDLE=(v) { GameCommandCanvas.FOREIGN_HANDLE = v }
  static DRAG_DETECT { GameCommandCanvas.DRAG_DETECT }
  static DRAG_DETECT=(v) { GameCommandCanvas.DRAG_DETECT = v }
  static MOVE_OCCURRED { GameCommandCanvas.MOVE_OCCURRED }
  static MOVE_OCCURRED=(v) { GameCommandCanvas.MOVE_OCCURRED = v }
  static MOVE_DEFERRED { GameCommandCanvas.MOVE_DEFERRED }
  static MOVE_DEFERRED=(v) { GameCommandCanvas.MOVE_DEFERRED = v }
  static RESIZE_OCCURRED { GameCommandCanvas.RESIZE_OCCURRED }
  static RESIZE_OCCURRED=(v) { GameCommandCanvas.RESIZE_OCCURRED = v }
  static RESIZE_DEFERRED { GameCommandCanvas.RESIZE_DEFERRED }
  static RESIZE_DEFERRED=(v) { GameCommandCanvas.RESIZE_DEFERRED = v }
  static IGNORE_WM_CHANGEUISTATE { GameCommandCanvas.IGNORE_WM_CHANGEUISTATE }
  static IGNORE_WM_CHANGEUISTATE=(v) { GameCommandCanvas.IGNORE_WM_CHANGEUISTATE = v }
  static SKIN_NEEDED { GameCommandCanvas.SKIN_NEEDED }
  static SKIN_NEEDED=(v) { GameCommandCanvas.SKIN_NEEDED = v }
  static DEFAULT_WIDTH { GameCommandCanvas.DEFAULT_WIDTH }
  static DEFAULT_WIDTH=(v) { GameCommandCanvas.DEFAULT_WIDTH = v }
  static DEFAULT_HEIGHT { GameCommandCanvas.DEFAULT_HEIGHT }
  static DEFAULT_HEIGHT=(v) { GameCommandCanvas.DEFAULT_HEIGHT = v }
  static LRE { GameCommandCanvas.LRE }
  static LRE=(v) { GameCommandCanvas.LRE = v }
  static RLE { GameCommandCanvas.RLE }
  static RLE=(v) { GameCommandCanvas.RLE = v }
  static MAJOR { GameCommandCanvas.MAJOR }
  static MAJOR=(v) { GameCommandCanvas.MAJOR = v }
  static MINOR { GameCommandCanvas.MINOR }
  static MINOR=(v) { GameCommandCanvas.MINOR = v }
  static isMouseButtonDown { GameCommandCanvas.isMouseButtonDown }
  static isMouseButtonDown=(v) { GameCommandCanvas.isMouseButtonDown = v }
  paintable { _paintable }
  paintable=(value) { _paintable = value }
  highScoreCommandsFactory { _highScoreCommandsFactory }
  highScoreCommandsFactory=(value) { _highScoreCommandsFactory = value }
  waitPaintable { _waitPaintable }
  waitPaintable=(value) { _waitPaintable = value }
  highScoresPaintable { _highScoresPaintable }
  highScoresPaintable=(value) { _highScoresPaintable = value }
  highScoresFactoryInterface { _highScoresFactoryInterface }
  highScoresFactoryInterface=(value) { _highScoresFactoryInterface = value }
  colorFillPaintable { _colorFillPaintable }
  colorFillPaintable=(value) { _colorFillPaintable = value }
  highScoresHelper { _highScoresHelper }
  highScoresHelper=(value) { _highScoresHelper = value }
  gameInfo { _gameInfo }
  gameInfo=(value) { _gameInfo = value }
  highScoresCanvasInputProcessor { _highScoresCanvasInputProcessor }
  highScoresCanvasInputProcessor=(value) { _highScoresCanvasInputProcessor = value }
  currentCommand { _currentCommand }
  currentCommand=(value) { _currentCommand = value }
  hasPainted { _hasPainted }
  hasPainted=(value) { _hasPainted = value }

  initZeroes_HighScoresCanvas() {
    _paintable = null
    _highScoreCommandsFactory = null
    _waitPaintable = null
    _highScoresPaintable = null
    _highScoresFactoryInterface = null
    _colorFillPaintable = null
    _highScoresHelper = null
    _gameInfo = null
    _highScoresCanvasInputProcessor = null
    _currentCommand = null
    _hasPainted = false
  }
  initFields_HighScoresCanvas() {
        _paintable = NullPaintable.getInstance()
        _highScoreCommandsFactory = HighScoreCommandsFactory.getInstance()
        _waitPaintable = SimpleTextPaintable.new(this.commonStrings.PLEASE_WAIT_FOR_SERVER, BasicColorFactory.getInstance().WHITE)
        
        
        
        _highScoresHelper = HighScoresHelperBase.new()
        
        
        _currentCommand = _highScoreCommandsFactory.HIGH_SCORE_COMMANDS[0]
        _hasPainted = false
  }
    
    construct new(commandListener, allBinaryGameLayerManager, gameInfo, paintable, highScoresFactoryInterface, highScoresCanvasInputProcessorFactoryInterface) {
    initZeroes_HighScoresCanvas()
        super(commandListener, HighScoresCanvas.NAME, allBinaryGameLayerManager.getBackgroundBasicColor(), allBinaryGameLayerManager.getForegroundBasicColor())
        initFields_HighScoresCanvas()
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        _highScoresPaintable = paintable
        _highScoresFactoryInterface = highScoresFactoryInterface
        _highScoresCanvasInputProcessor = highScoresCanvasInputProcessorFactoryInterface.getInstance(this)
        _gameInfo = gameInfo
        _waitPaintable.setBasicColorP(allBinaryGameLayerManager.getForegroundBasicColor())
        this.getHighScoresPaintable().setBasicColorP(allBinaryGameLayerManager.getForegroundBasicColor())
        _colorFillPaintable = ColorFillPaintableFactory.getInstance().getInstance(allBinaryGameLayerManager.getBackgroundBasicColor(), false)
        if ((_highScoresHelper.getHighScoresArray().count == NoHighScoresFactory.getInstance().NO_HIGH_SCORES.count)) {
            this.setPaintable(_waitPaintable)
        } else {
            this.logUtil.putF("Show HighScores that are already loaded", this, this.commonStrings.CONSTRUCTOR)
            this.updateCommand(_currentCommand)
            this.setPaintable(this.getHighScoresPaintable())
        }
        SecondaryThreadPool.getInstance().runTask(HighScoreRunnable.new(this))
    }
    

    initCommands(cmdListener) {
        this.removeAllCommands()
        this.addCommand(GameCommandsFactory.getInstance().CLOSE_AND_SHOW_GAME_CANVAS)
        this.setCommandListener(cmdListener)
    }
    

    open() {
        super.open()
        _highScoresCanvasInputProcessor.open()
    }
    

    close() {
        super.close()
        _highScoresCanvasInputProcessor.close()
    }
    

    paint(graphics) {
        _colorFillPaintable.paint(graphics)
        _paintable.paint(graphics)
        if ((_waitPaintable != _paintable)) {
            _highScoresCanvasInputProcessor.paint(graphics)
        }
        super.paint(graphics)
        _hasPainted = true
    }
    

    executeUpdate() {
        var jerror0 = Fiber.new {
            _highScoresFactoryInterface.fetchHighScores(this.getGameInfo(), this)
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.UPDATE, e)
        }
    }
    

    getHighScoresPaintable() {
        return _highScoresPaintable
    }
    

    setHighScoresArray(highScoresArray) {
        var jerror1 = Fiber.new {
            if ((highScoresArray != null)) {
                this.logUtil.putF(JR.objectString(StringMaker.new().append(this.commonStrings.START).appendint(highScoresArray.count)), this, "setHighScoresArray")
            } else {
                this.logUtil.putF(this.commonStrings.START, this, "setHighScoresArray")
            }
            _highScoresHelper.setHighScoresArray(highScoresArray)
            this.updateCommand(_currentCommand)
            this.setPaintable(this.getHighScoresPaintable())
        }.try()
        if (jerror1 != null) {
            var e = JR.caught(jerror1)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.UPDATE, e)
        }
    }
    

    updateCommand(command) {
        this.logUtil.putF(JR.objectString(StringMaker.new().append(this.commonStrings.START).append(this.stringUtil.toString(command))), this, this.commonStrings.UPDATE)
        var gameCommandsFactory = GameCommandsFactory.getInstance()
        if (_highScoreCommandsFactory.isHighScoreCommand(command)) {
            var index = _highScoreCommandsFactory.getIndex(command)
            var nextIndex = JR.i32(index + 1)
            var highScoresArray = _highScoresHelper.getHighScoresArray()
            if ((nextIndex >= highScoresArray.count)) {
                nextIndex = 0
            }
            if ((highScoresArray.count > 0)) {
                this.getHighScoresPaintable().setHighScores(highScoresArray[index])
            } else {
                this.getHighScoresPaintable().setHighScores(NullHighScoresSingletonFactory.getInstance())
            }
            if ((index != nextIndex)) {
                this.removeAllCommands()
                this.addCommand(gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS)
                this.addCommand(_highScoreCommandsFactory.HIGH_SCORE_COMMANDS[nextIndex])
            }
        }
        _currentCommand = command
        this.close()
        super.initMenu()
        this.open()
        this.repaintBehavior.onChangeRepaint(this)
    }
    

    getGameInfo() {
        return _gameInfo
    }
    

    setPaintable(paintable) {
        _paintable = paintable
        this.repaintBehavior.onChangeRepaint(this)
    }
}

import "../../../../../org/allbinary/game/commands/GameCommandsFactory" for GameCommandsFactory
import "../../../../../org/allbinary/game/paint/ColorFillPaintableFactory" for ColorFillPaintableFactory
import "../../../../../org/allbinary/game/score/HighScoreCommandsFactory" for HighScoreCommandsFactory
import "../../../../../org/allbinary/game/score/HighScores" for HighScores
import "../../../../../org/allbinary/game/score/HighScoresHelperBase" for HighScoresHelperBase
import "../../../../../org/allbinary/game/score/NoHighScoresFactory" for NoHighScoresFactory
import "../../../../../org/allbinary/game/score/NullHighScoresSingletonFactory" for NullHighScoresSingletonFactory
import "../../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../../org/allbinary/graphics/paint/NullPaintable" for NullPaintable
import "../../../../../org/allbinary/graphics/paint/SimpleTextPaintable" for SimpleTextPaintable
import "../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../org/allbinary/thread/SecondaryThreadPool" for SecondaryThreadPool
import "./HighScoreRunnable" for HighScoreRunnable

