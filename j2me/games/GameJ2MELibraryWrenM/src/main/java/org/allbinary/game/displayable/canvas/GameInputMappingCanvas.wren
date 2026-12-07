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

import "../../../../../allbinary_java" for JObject, JException, JR, Exception
import "./GameCommandCanvas" for GameCommandCanvas

class GameInputMappingCanvas is GameCommandCanvas {
  javaClassName { "org.allbinary.game.displayable.canvas.GameInputMappingCanvas" }

    static NAME { "GameInputMappingCanvas" }
    static DISPLAY {
    if (__DISPLAY_set == null) {
      __DISPLAY_set = true
      __DISPLAY = Command.new("Controls", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 2)
    }
    return __DISPLAY
  }
  static DISPLAY=(value) {
    __DISPLAY_set = true
    __DISPLAY = value
  }
    static DEFAULT {
    if (__DEFAULT_set == null) {
      __DEFAULT_set = true
      __DEFAULT = Command.new("Default", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 2)
    }
    return __DEFAULT
  }
  static DEFAULT=(value) {
    __DEFAULT_set = true
    __DEFAULT = value
  }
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
  helpPaintable { _helpPaintable }
  helpPaintable=(value) { _helpPaintable = value }
  colorFillPaintable { _colorFillPaintable }
  colorFillPaintable=(value) { _colorFillPaintable = value }
  inputMapping { _inputMapping }
  inputMapping=(value) { _inputMapping = value }
  NONE { _NONE }
  NONE=(value) { _NONE = value }
  abeClientInformation { _abeClientInformation }
  abeClientInformation=(value) { _abeClientInformation = value }
  selectedGameKey { _selectedGameKey }
  selectedGameKey=(value) { _selectedGameKey = value }
  selectedInput { _selectedInput }
  selectedInput=(value) { _selectedInput = value }
  inputFactory { _inputFactory }
  inputFactory=(value) { _inputFactory = value }

  initZeroes_GameInputMappingCanvas() {
    _paintable = null
    _helpPaintable = null
    _colorFillPaintable = null
    _inputMapping = null
    _NONE = null
    _abeClientInformation = null
    _selectedGameKey = null
    _selectedInput = null
    _inputFactory = null
  }
  initFields_GameInputMappingCanvas() {
        
        
        
        
        _NONE = GameKeyFactory.getInstance().NONE
        
        _selectedGameKey = _NONE
        _selectedInput = _NONE
        _inputFactory = InputFactory.getInstance()
  }
    
    construct new(abeClientInformation, commandListener, allBinaryGameLayerManager, helpPaintable) {
    initZeroes_GameInputMappingCanvas()
        super(commandListener, GameInputMappingCanvas.NAME, allBinaryGameLayerManager.getBackgroundBasicColor(), allBinaryGameLayerManager.getForegroundBasicColor())
        initFields_GameInputMappingCanvas()
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        if ((helpPaintable == null)) {
            Fiber.abort(JR.exception("Exception", "Help Paintable Exception"))
        }
        _abeClientInformation = abeClientInformation
        _helpPaintable = helpPaintable
        _inputMapping = PlatformInputMappingFactory.getInstance().getPersistentInputMappingInstance()
        _paintable = ProcessPaintable.new()
        _colorFillPaintable = ColorFillPaintableFactory.getInstance().getInstance(allBinaryGameLayerManager.getBackgroundBasicColor(), false)
    }
    

    close() {
        super.close()
        _paintable.process()
        _selectedGameKey = _NONE
        _selectedInput = _NONE
        this.update()
    }
    

    initCommands(cmdListener) {
        this.removeAllCommands()
        this.addCommand(GameCommandsFactory.getInstance().CLOSE_AND_SHOW_GAME_CANVAS)
        this.addCommand(GameInputMappingCanvas.DEFAULT)
        this.addCommand(GameInputMappingInstructionsCanvas.DISPLAY)
        this.setCommandListener(cmdListener)
    }
    

    keyPressed(keyCode) {
        this.keyPressedByDevice(keyCode, 0)
    }
    

    keyReleased(keyCode) {
        this.keyReleasedByDevice(keyCode, 0)
    }
    

    keyRepeated(keyCode) {
        this.keyRepeatedByDevice(keyCode, 0)
    }
    

    keyPressedByDevice(keyCode, deviceId) {
        this.addGameKey(keyCode, false)
        super.keyPressedByDevice(keyCode, 0)
    }
    

    addGameKey(keyCode, repeated) {
        var jerror0 = Fiber.new {
            this.logUtil.putF(JR.objectString(StringMaker.new().append("Raw Device Key Code: ").append(Integer.toHexString(keyCode))), this, this.gameInputStrings.ADD_KEY_EVENT)
            var gameKey = this.inputToGameKeyMapping.getInstanceForCanvas(this, keyCode)
            var input = _inputFactory.getInstanceById(keyCode)
            this.processInputMapping(gameKey, input)
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            this.logUtil.put("Key Event Error", this, this.gameInputStrings.ADD_KEY_EVENT, e)
        }
    }
    

    processInputMapping(gameKey, input) {
        var stringBuffer = StringMaker.new()
        stringBuffer.append("Start Passed GameKey: ")
        stringBuffer.append(this.stringUtil.toString(gameKey))
        stringBuffer.append(" Input: ")
        stringBuffer.append(this.stringUtil.toString(input))
        this.logUtil.putF(JR.objectString(stringBuffer), this, this.commonStrings.PROCESS)
        if ((_selectedGameKey != _NONE)) {
            this.gameActionCrud(gameKey, input)
        } else {
            this.setSelectedAction(gameKey)
        }
    }
    

    setSelectedAction(gameKey) {
        this.logUtil.putF(JR.objectString(StringMaker.new().append("Selected GameKey: ").append(this.stringUtil.toString(gameKey))), this, "setSelectedAction")
        _selectedGameKey = gameKey
        _selectedInput = _NONE
        _helpPaintable.update(_selectedGameKey, _selectedInput)
        this.repaintBehavior.onChangeRepaint(this)
    }
    

    gameActionCrud(gameKey, input) {
        var stringBuffer = StringMaker.new()
        stringBuffer.append("Start GameKey: ")
        stringBuffer.append(this.stringUtil.toString(_selectedGameKey))
        stringBuffer.append(" Input: ")
        stringBuffer.append(this.stringUtil.toString(_selectedInput))
        this.logUtil.putF(JR.objectString(stringBuffer), this, "gameActionCrud")
        if ((_selectedInput == _NONE)) {
            var list = _inputMapping.getInputMapping().getMappedInput(_selectedGameKey)
            var isInputAlreadyMappedToSelectedAction = list.contains(input)
            if (isInputAlreadyMappedToSelectedAction) {
                this.logUtil.putF(JR.objectString(StringMaker.new().append("Already Mapped Input: ").append(this.stringUtil.toString(input))), this, "gameActionCrud")
                _selectedInput = input
                _helpPaintable.update(_selectedGameKey, _selectedInput)
                this.repaintBehavior.onChangeRepaint(this)
            } else {
                this.addNewMapping(gameKey, input)
            }
        } else if (_inputMapping.isDelete(input)) {
            this.deleteCurrentMapping()
        } else {
            this.setSelectedAction(gameKey)
        }
    }
    

    addNewMapping(gameKey, input) {
        var METHOD_NAME = "addNewMapping"
        this.logUtil.putF(this.commonStrings.START, this, METHOD_NAME)
        var isInputAlreadyMapped = _inputMapping.getInputMapping().isMapped(input)
        if ((!isInputAlreadyMapped && !_inputMapping.isSystemInput(input))) {
            var stringBuffer = StringMaker.new()
            stringBuffer.append("Add Key Mapping : GameKey: ")
            stringBuffer.append(this.stringUtil.toString(_selectedGameKey))
            stringBuffer.append(" Input: ")
            stringBuffer.append(this.stringUtil.toString(_selectedInput))
            this.logUtil.putF(JR.objectString(stringBuffer), this, METHOD_NAME)
            _inputMapping.getInputMapping().add(_selectedGameKey, input)
            _selectedInput = input
            this.update()
        } else {
            this.logUtil.putF("Unable to add Mapping since one already exists or is MENU, HOME, or BACK key and setting selected action to what it is already mapped to", this, METHOD_NAME)
            this.setSelectedAction(gameKey)
        }
    }
    

    deleteCurrentMapping() {
        var METHOD_NAME = "deleteCurrentMapping"
        var list = _inputMapping.getInputMapping().getMappedInput(_selectedGameKey)
        if ((list.size() > 1)) {
            var stringBuffer = StringMaker.new()
            stringBuffer.append("Start GameKey: ")
            stringBuffer.append("Remove Key Mapping: GameKey: ")
            stringBuffer.append(this.stringUtil.toString(_selectedGameKey))
            stringBuffer.append(" Input: ")
            stringBuffer.append(this.stringUtil.toString(_selectedInput))
            this.logUtil.putF(JR.objectString(stringBuffer), this, METHOD_NAME)
            _inputMapping.getInputMapping().remove(_selectedGameKey, _selectedInput)
            _selectedInput = _NONE
            this.update()
        } else {
            this.logUtil.putF("Can't Remove Last Key Mapping", this, METHOD_NAME)
        }
    }
    

    setDefault() {
        _inputMapping.setDefault(_abeClientInformation)
        _helpPaintable.update(_NONE, _NONE)
        this.repaintBehavior.onChangeRepaint(this)
    }
    

    update() {
        _inputMapping.update(_abeClientInformation)
        _helpPaintable.update(_selectedGameKey, _selectedInput)
        this.repaintBehavior.onChangeRepaint(this)
    }
    

    paint(graphics) {
        _colorFillPaintable.paint(graphics)
        _helpPaintable.paint(graphics)
        _paintable.paint(graphics)
        super.paint(graphics)
    }
}

import "../../../../../javax/microedition/lcdui/Command" for Command
import "../../../../../org/allbinary/game/commands/GameCommandsFactory" for GameCommandsFactory
import "../../../../../org/allbinary/game/input/GameKey" for GameKey
import "../../../../../org/allbinary/game/input/GameKeyFactory" for GameKeyFactory
import "../../../../../org/allbinary/game/input/Input" for Input
import "../../../../../org/allbinary/game/input/InputFactory" for InputFactory
import "../../../../../org/allbinary/game/input/PlatformInputMappingFactory" for PlatformInputMappingFactory
import "../../../../../org/allbinary/game/paint/ColorFillPaintableFactory" for ColorFillPaintableFactory
import "../../../../../org/allbinary/graphics/paint/ProcessPaintable" for ProcessPaintable
import "../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../../java/lang/Integer" for Integer
import "./GameInputMappingInstructionsCanvas" for GameInputMappingInstructionsCanvas

