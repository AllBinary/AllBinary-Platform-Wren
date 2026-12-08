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
import "../../../../../org/allbinary/graphics/displayable/MyCanvas" for MyCanvas

class GameCommandCanvas is MyCanvas {
  javaClassName { "org.allbinary.game.displayable.canvas.GameCommandCanvas" }

    static id { 0 }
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
  repaintProcessor { _repaintProcessor }
  repaintProcessor=(value) { _repaintProcessor = value }
  gameInputStrings { _gameInputStrings }
  gameInputStrings=(value) { _gameInputStrings = value }
  foregroundBasicColor { _foregroundBasicColor }
  foregroundBasicColor=(value) { _foregroundBasicColor = value }
  backgroundBasicColor { _backgroundBasicColor }
  backgroundBasicColor=(value) { _backgroundBasicColor = value }
  inputToGameKeyMapping { _inputToGameKeyMapping }
  inputToGameKeyMapping=(value) { _inputToGameKeyMapping = value }
  gameKeyFactory { _gameKeyFactory }
  gameKeyFactory=(value) { _gameKeyFactory = value }
  gameKeyEventFactory { _gameKeyEventFactory }
  gameKeyEventFactory=(value) { _gameKeyEventFactory = value }
  downGameKeyEventHandler { _downGameKeyEventHandler }
  downGameKeyEventHandler=(value) { _downGameKeyEventHandler = value }
  upGameKeyEventHandler { _upGameKeyEventHandler }
  upGameKeyEventHandler=(value) { _upGameKeyEventHandler = value }
  repaintBehavior { _repaintBehavior }
  repaintBehavior=(value) { _repaintBehavior = value }
  updateMyFontProcessor { _updateMyFontProcessor }
  updateMyFontProcessor=(value) { _updateMyFontProcessor = value }
  myFontProcessor { _myFontProcessor }
  myFontProcessor=(value) { _myFontProcessor = value }
  foregroundColor { _foregroundColor }
  foregroundColor=(value) { _foregroundColor = value }
  backgroundColor { _backgroundColor }
  backgroundColor=(value) { _backgroundColor = value }
  menuInputProcessor { _menuInputProcessor }
  menuInputProcessor=(value) { _menuInputProcessor = value }
  menuPaintable { _menuPaintable }
  menuPaintable=(value) { _menuPaintable = value }
  menuForm { _menuForm }
  menuForm=(value) { _menuForm = value }
  isSingleKeyRepeatableProcessing { _isSingleKeyRepeatableProcessing }
  isSingleKeyRepeatableProcessing=(value) { _isSingleKeyRepeatableProcessing = value }
  fontHeight { _fontHeight }
  fontHeight=(value) { _fontHeight = value }

  initZeroes_GameCommandCanvas() {
    _repaintProcessor = null
    _gameInputStrings = null
    _foregroundBasicColor = null
    _backgroundBasicColor = null
    _inputToGameKeyMapping = null
    _gameKeyFactory = null
    _gameKeyEventFactory = null
    _downGameKeyEventHandler = null
    _upGameKeyEventHandler = null
    _repaintBehavior = null
    _updateMyFontProcessor = null
    _myFontProcessor = null
    _foregroundColor = 0
    _backgroundColor = 0
    _menuInputProcessor = null
    _menuPaintable = null
    _menuForm = null
    _isSingleKeyRepeatableProcessing = false
    _fontHeight = 0
  }
  initFields_GameCommandCanvas() {
        _repaintProcessor = ScreenRepaintProcessorFactory.getInstance().create(this)
        _gameInputStrings = GameInputStrings.getInstance()
        
        
        _inputToGameKeyMapping = PlatformInputMappingFactory.getInstance().getPersistentInputMappingInstance().getInputMapping()
        _gameKeyFactory = GameKeyFactory.getInstance()
        _gameKeyEventFactory = GameKeyEventFactory.getInstance()
        _downGameKeyEventHandler = DownGameKeyEventHandler.getInstance()
        _upGameKeyEventHandler = UpGameKeyEventHandler.getInstance()
        
        _updateMyFontProcessor = UpdateMyFontProcessor.new(this)
        _myFontProcessor = _updateMyFontProcessor
        
        
        _menuInputProcessor = NoMenuInputProcessor.getInstance()
        _menuPaintable = NullPaintable.getInstance()
        _menuForm = PaintableForm.getNullPaintableForm()
        _isSingleKeyRepeatableProcessing = Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS)
        _fontHeight = 0
  }
    
    construct new(cmdListener, name, backgroundBasicColor, foregroundBasicColor) {
    initZeroes_GameCommandCanvas()
        super(name, CanvasStrings.getInstance().EMPTY_CHILD_NAME_LIST)
        initFields_GameCommandCanvas()
        _repaintBehavior = RepaintBehavior.getInstance()
        _foregroundBasicColor = foregroundBasicColor
        _backgroundBasicColor = backgroundBasicColor
        _foregroundColor = JR.intValue(_foregroundBasicColor)
        _backgroundColor = JR.intValue(_backgroundBasicColor)
        this.initCommands(cmdListener)
        if ((cmdListener != NullCommandListener.NULL_COMMAND_LISTENER)) {
            var jerror0 = Fiber.new {
                this.initMenu()
                _repaintProcessor.process()
            }.try()
            if (jerror0 != null) {
                var e = JR.caught(jerror0)
                Fiber.abort(JR.exception("RuntimeException", ""))
            }
        }
    }
    

    updateMeasurement(graphics) {
        var jerror1 = Fiber.new {
            var font = graphics.getFont()
            this.logUtil.putF(JR.objectString(StringMaker.new().append(this.commonStrings.START).append(this.canvasStrings.FD_WIDTH).appendint(MyFontProcessor.defaultCharWidth(font)).append(this.canvasStrings.FD_HEIGHT).appendint(font.getHeight())), this, this.canvasStrings.UPDATE_MEASUREMENT)
            _fontHeight = font.getHeight()
            var rectangle = this.createRectangle(_menuForm.size())
            _menuForm.init(rectangle, FormTypeFactory.getInstance().VERTICAL_CENTER_FORM)
            this.update()
        }.try()
        if (jerror1 != null) {
            var e = JR.caught(jerror1)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT, e)
        }
        _myFontProcessor = MyFontProcessor.getInstance()
    }
    

    onEvent(eventObject) {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this)
    }
    

    onDisplayChangeEvent(displayChangeEvent) {
        this.logUtil.putF(JR.objectString(StringMaker.new().append(this.commonStrings.START).append(JR.objectString(DisplayInfoSingleton.getInstance()))), this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT)
        _myFontProcessor = _updateMyFontProcessor
    }
    

    initCommands(cmdListener) {
        this.removeAllCommands()
        this.addCommand(GameCommandsFactory.getInstance().CLOSE_AND_SHOW_GAME_CANVAS)
        this.setCommandListener(cmdListener)
    }
    

    initMenu() {
        var form = this.createForm()
        _menuForm = form
        if ((form != ScrollSelectionFormNoneFactory.getInstance())) {
            this.setMenuInputProcessor(ImmediateCommandFormInputProcessor.new(BasicArrayListD.new(), -1, this, form))
            _menuPaintable = FormPaintable.new(form)
        }
        _repaintBehavior.onChangeRepaint(this)
    }
    

    createForm() {
        var items = CommandTextItemArrayFactory.new(AllCommandsVisitor.new()).getInstance(this.getCommandStack(), _backgroundBasicColor, _foregroundBasicColor)
        var rectangle = this.createRectangle(items.count)
        return CommandCurrentSelectionFormFactory.getInstance(StringUtil.getInstance().EMPTY_STRING, items, rectangle, FormTypeFactory.getInstance().VERTICAL_CENTER_FORM, 15, false, _backgroundBasicColor, _foregroundBasicColor)
    }
    

    createRectangle(size) {
        var height = JR.i32(size * _fontHeight)
        var startY = JR.i32((JR.idiv(JR.i32(this.displayInfo.getLastHeight() * 2), 3)) - height)
        var pointFactory = PointFactory.getInstance()
        var rectangle = Rectangle.new(pointFactory.createXY(30, startY), JR.i32(this.displayInfo.getLastWidth() - 30), startY)
        return rectangle
    }
    

    open() {
        this.logUtil.putF(this.commonStrings.START, this, "open")
        BasicMotionGesturesHandler.getInstance().addListenerInterface(this.getMenuInputProcessor())
        GameKeyEventHandler.getInstance().addListener(this.getMenuInputProcessor())
        DisplayChangeEventHandler.getInstance().addListenerInterface(this)
    }
    

    close() {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CLOSE)
        BasicMotionGesturesHandler.getInstance().removeListener(this.getMenuInputProcessor())
        GameKeyEventHandler.getInstance().removeListener(this.getMenuInputProcessor())
        DisplayChangeEventHandler.getInstance().removeListener(this)
    }
    

    update() {
        _repaintProcessor.process()
    }
    

    getSourceId() {
        return GameCommandCanvas.id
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
        this.logUtil.putF(JR.objectString(StringMaker.new().append(CommonSeps.getInstance().SPACE).appendint(keyCode)), this, _gameInputStrings.KEY_PRESSED)
        this.addGameKeyEvent(keyCode, 0, false)
    }
    

    keyReleasedByDevice(keyCode, deviceId) {
        this.removeGameKeyEvent(keyCode, deviceId, false)
    }
    

    keyRepeatedByDevice(keyCode, deviceId) {
        if (_isSingleKeyRepeatableProcessing) {
            this.addGameKeyEvent(keyCode, deviceId, true)
        }
    }
    

    addGameKeyEvent(keyCode, deviceId, repeated) {
        var jerror2 = Fiber.new {
            var gameKey = _inputToGameKeyMapping.getInstanceForCanvas(this, keyCode)
            if ((gameKey != _gameKeyFactory.NONE)) {
                var gameKeyEvent = _gameKeyEventFactory.getInstanceForInput(this, gameKey)
                _downGameKeyEventHandler.fireEvent(gameKeyEvent)
                _downGameKeyEventHandler.getInstanceForDevice(deviceId).fireEvent(gameKeyEvent)
            } else {
                this.logUtil.putF(JR.objectString(StringMaker.new().append(_gameInputStrings.NO_KEY).appendint(keyCode)), this, _gameInputStrings.ADD_KEY_EVENT)
            }
        }.try()
        if (jerror2 != null) {
            var e = JR.caught(jerror2)
            this.logUtil.put("Key Event Error", this, _gameInputStrings.ADD_KEY_EVENT, e)
        }
    }
    

    removeGameKeyEvent(keyCode, deviceId, repeated) {
        var jerror3 = Fiber.new {
            var gameKey = _inputToGameKeyMapping.getInstanceForCanvas(this, keyCode)
            if ((gameKey != _gameKeyFactory.NONE)) {
                var gameKeyEvent = _gameKeyEventFactory.getInstanceForInput(this, gameKey)
                _upGameKeyEventHandler.fireEvent(gameKeyEvent)
                _upGameKeyEventHandler.getInstanceForDevice(deviceId).fireEvent(gameKeyEvent)
            } else {
                this.logUtil.putF(JR.objectString(StringMaker.new().append(_gameInputStrings.NO_KEY).appendint(keyCode)), this, _gameInputStrings.REMOVE_KEY_EVENT)
            }
        }.try()
        if (jerror3 != null) {
            var e = JR.caught(jerror3)
            this.logUtil.put("Key Event Error", this, _gameInputStrings.REMOVE_KEY_EVENT, e)
        }
    }
    

    paint(graphics) {
        _myFontProcessor.process(graphics)
        _menuPaintable.paint(graphics)
        _repaintBehavior.repaint(this)
    }
    

    setMenuInputProcessor(menuInputProcessor) {
        _menuInputProcessor = menuInputProcessor
    }
    

    getMenuInputProcessor() {
        return _menuInputProcessor
    }
}

import "../../../../../javax/microedition/lcdui/NullCommandListener" for NullCommandListener
import "../../../../../org/allbinary/game/commands/GameCommandsFactory" for GameCommandsFactory
import "../../../../../org/allbinary/game/configuration/feature/Features" for Features
import "../../../../../org/allbinary/game/configuration/feature/InputFeatureFactory" for InputFeatureFactory
import "../../../../../org/allbinary/game/displayable/RepaintBehavior" for RepaintBehavior
import "../../../../../org/allbinary/game/input/GameInputStrings" for GameInputStrings
import "../../../../../org/allbinary/game/input/GameKeyFactory" for GameKeyFactory
import "../../../../../org/allbinary/game/input/PlatformInputMappingFactory" for PlatformInputMappingFactory
import "../../../../../org/allbinary/game/input/event/DownGameKeyEventHandler" for DownGameKeyEventHandler
import "../../../../../org/allbinary/game/input/event/GameKeyEventFactory" for GameKeyEventFactory
import "../../../../../org/allbinary/game/input/event/GameKeyEventHandler" for GameKeyEventHandler
import "../../../../../org/allbinary/game/input/event/UpGameKeyEventHandler" for UpGameKeyEventHandler
import "../../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../../org/allbinary/graphics/Rectangle" for Rectangle
import "../../../../../org/allbinary/graphics/displayable/CanvasStrings" for CanvasStrings
import "../../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" for DisplayInfoSingleton
import "../../../../../org/allbinary/graphics/displayable/event/DisplayChangeEventHandler" for DisplayChangeEventHandler
import "../../../../../org/allbinary/graphics/displayable/screen/ScreenRepaintProcessorFactory" for ScreenRepaintProcessorFactory
import "../../../../../org/allbinary/graphics/font/MyFontProcessor" for MyFontProcessor
import "../../../../../org/allbinary/graphics/font/UpdateMyFontProcessor" for UpdateMyFontProcessor
import "../../../../../org/allbinary/graphics/form/CommandCurrentSelectionFormFactory" for CommandCurrentSelectionFormFactory
import "../../../../../org/allbinary/graphics/form/FormPaintable" for FormPaintable
import "../../../../../org/allbinary/graphics/form/FormTypeFactory" for FormTypeFactory
import "../../../../../org/allbinary/graphics/form/PaintableForm" for PaintableForm
import "../../../../../org/allbinary/graphics/form/ScrollSelectionFormNoneFactory" for ScrollSelectionFormNoneFactory
import "../../../../../org/allbinary/graphics/form/item/CommandTextItemArrayFactory" for CommandTextItemArrayFactory
import "../../../../../org/allbinary/graphics/form/item/validation/AllCommandsVisitor" for AllCommandsVisitor
import "../../../../../org/allbinary/graphics/paint/NullPaintable" for NullPaintable
import "../../../../../org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler" for BasicMotionGesturesHandler
import "../../../../../org/allbinary/logic/communication/log/ForcedLogUtil" for ForcedLogUtil
import "../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../../org/allbinary/logic/util/event/EventStrings" for EventStrings
import "../../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "./NoMenuInputProcessor" for NoMenuInputProcessor
import "./ImmediateCommandFormInputProcessor" for ImmediateCommandFormInputProcessor

