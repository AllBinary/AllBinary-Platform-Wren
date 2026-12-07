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
import "../../../../../org/allbinary/canvas/RunnableCanvas" for RunnableCanvas

class DemoCanvas is RunnableCanvas {
  javaClassName { "org.allbinary.game.displayable.canvas.DemoCanvas" }

    static id { 0 }
    static BOT_GAME_STATS { "Bot Game Statistics: " }
    static TYPE { 3 }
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
  basicColorFactory { _basicColorFactory }
  basicColorFactory=(value) { _basicColorFactory = value }
  myCommandsFactory { _myCommandsFactory }
  myCommandsFactory=(value) { _myCommandsFactory = value }
  gameAdStateFactory { _gameAdStateFactory }
  gameAdStateFactory=(value) { _gameAdStateFactory = value }
  gameInputStrings { _gameInputStrings }
  gameInputStrings=(value) { _gameInputStrings = value }
  gameStateFactory { _gameStateFactory }
  gameStateFactory=(value) { _gameStateFactory = value }
  threadFactoryUtil { _threadFactoryUtil }
  threadFactoryUtil=(value) { _threadFactoryUtil = value }
  formUtil { _formUtil }
  formUtil=(value) { _formUtil = value }
  fullscreenPaintable { _fullscreenPaintable }
  fullscreenPaintable=(value) { _fullscreenPaintable = value }
  basicGameDemoPaintable { _basicGameDemoPaintable }
  basicGameDemoPaintable=(value) { _basicGameDemoPaintable = value }
  specialAnimationInterface { _specialAnimationInterface }
  specialAnimationInterface=(value) { _specialAnimationInterface = value }
  paintedSpecialAnimationInterface { _paintedSpecialAnimationInterface }
  paintedSpecialAnimationInterface=(value) { _paintedSpecialAnimationInterface = value }
  fullScreenUtil { _fullScreenUtil }
  fullScreenUtil=(value) { _fullScreenUtil = value }
  gameCanvas { _gameCanvas }
  gameCanvas=(value) { _gameCanvas = value }
  highScoresHelper { _highScoresHelper }
  highScoresHelper=(value) { _highScoresHelper = value }
  realHighScoresPaintable { _realHighScoresPaintable }
  realHighScoresPaintable=(value) { _realHighScoresPaintable = value }
  highScoresPaintable { _highScoresPaintable }
  highScoresPaintable=(value) { _highScoresPaintable = value }
  state { _state }
  state=(value) { _state = value }
  canvasThread { _canvasThread }
  canvasThread=(value) { _canvasThread = value }
  timeDelayHelper { _timeDelayHelper }
  timeDelayHelper=(value) { _timeDelayHelper = value }
  basicColor { _basicColor }
  basicColor=(value) { _basicColor = value }
  abeClientInformation { _abeClientInformation }
  abeClientInformation=(value) { _abeClientInformation = value }
  highScoresFactoryInterface { _highScoresFactoryInterface }
  highScoresFactoryInterface=(value) { _highScoresFactoryInterface = value }
  menuInputProcessor { _menuInputProcessor }
  menuInputProcessor=(value) { _menuInputProcessor = value }
  menuForm { _menuForm }
  menuForm=(value) { _menuForm = value }
  gameInitializationInterfaceFactoryInterface { _gameInitializationInterfaceFactoryInterface }
  gameInitializationInterfaceFactoryInterface=(value) { _gameInitializationInterfaceFactoryInterface = value }
  initialized { _initialized }
  initialized=(value) { _initialized = value }
  demoGameRunnable { _demoGameRunnable }
  demoGameRunnable=(value) { _demoGameRunnable = value }
  defaultPaintableInterface { _defaultPaintableInterface }
  defaultPaintableInterface=(value) { _defaultPaintableInterface = value }
  paintableInterface { _paintableInterface }
  paintableInterface=(value) { _paintableInterface = value }
  overlayPaintable { _overlayPaintable }
  overlayPaintable=(value) { _overlayPaintable = value }
  progressPaintable { _progressPaintable }
  progressPaintable=(value) { _progressPaintable = value }
  tempWait { _tempWait }
  tempWait=(value) { _tempWait = value }
  inputToGameKeyMapping { _inputToGameKeyMapping }
  inputToGameKeyMapping=(value) { _inputToGameKeyMapping = value }
  gameRunnable { _gameRunnable }
  gameRunnable=(value) { _gameRunnable = value }
  isSingleKeyRepeatableProcessing { _isSingleKeyRepeatableProcessing }
  isSingleKeyRepeatableProcessing=(value) { _isSingleKeyRepeatableProcessing = value }
  NONE { _NONE }
  NONE=(value) { _NONE = value }
  gameKeyEventFactory { _gameKeyEventFactory }
  gameKeyEventFactory=(value) { _gameKeyEventFactory = value }
  lastKeyNotMapped { _lastKeyNotMapped }
  lastKeyNotMapped=(value) { _lastKeyNotMapped = value }
  SET_STATE { _SET_STATE }
  SET_STATE=(value) { _SET_STATE = value }
  baseGameStatistics { _baseGameStatistics }
  baseGameStatistics=(value) { _baseGameStatistics = value }

  initZeroes_DemoCanvas() {
    _basicColorFactory = null
    _myCommandsFactory = null
    _gameAdStateFactory = null
    _gameInputStrings = null
    _gameStateFactory = null
    _threadFactoryUtil = null
    _formUtil = null
    _fullscreenPaintable = null
    _basicGameDemoPaintable = null
    _specialAnimationInterface = null
    _paintedSpecialAnimationInterface = null
    _fullScreenUtil = null
    _gameCanvas = null
    _highScoresHelper = null
    _realHighScoresPaintable = null
    _highScoresPaintable = null
    _state = 0
    _canvasThread = null
    _timeDelayHelper = null
    _basicColor = null
    _abeClientInformation = null
    _highScoresFactoryInterface = null
    _menuInputProcessor = null
    _menuForm = null
    _gameInitializationInterfaceFactoryInterface = null
    _initialized = false
    _demoGameRunnable = null
    _defaultPaintableInterface = null
    _paintableInterface = null
    _overlayPaintable = null
    _progressPaintable = null
    _tempWait = 0
    _inputToGameKeyMapping = null
    _gameRunnable = null
    _isSingleKeyRepeatableProcessing = false
    _NONE = null
    _gameKeyEventFactory = null
    _lastKeyNotMapped = 0
    _SET_STATE = null
    _baseGameStatistics = null
  }
  initFields_DemoCanvas() {
        _basicColorFactory = BasicColorFactory.getInstance()
        _myCommandsFactory = MyCommandsFactory.getInstance()
        _gameAdStateFactory = GameAdStateFactory.getInstance()
        _gameInputStrings = GameInputStrings.getInstance()
        _gameStateFactory = GameStateFactory.getInstance()
        _threadFactoryUtil = ThreadFactoryUtil.getInstance()
        _formUtil = FormUtil.getInstance()
        _fullscreenPaintable = FullScreenPaintableFactory.getInstance().paintable
        _basicGameDemoPaintable = StatePaintableFactory.getInstance()
        _specialAnimationInterface = SpecialAnimation.getInstance()
        _paintedSpecialAnimationInterface = SpecialAnimation.getInstance()
        _fullScreenUtil = FullScreenUtil.getInstance()
        _gameCanvas = NullGameCanvas.getInstance()
        _highScoresHelper = HighScoresHelper.new()
        _realHighScoresPaintable = HighScoresPaintable.new()
        _highScoresPaintable = NullPaintable.getInstance()
        _state = 0
        _canvasThread = NullThread.NULL_THREAD
        _timeDelayHelper = TimeDelayHelper.new(6000)
        _basicColor = _basicColorFactory.RED
        
        
        _menuInputProcessor = NoMenuInputProcessor.getInstance()
        _menuForm = ScrollSelectionForm.getNullScrollSelectionForm()
        
        
        
        _defaultPaintableInterface = NullPaintable.getInstance()
        _paintableInterface = NullPaintable.getInstance()
        
        _progressPaintable = ProgressCanvasFactory.getLazyInstance()
        _tempWait = NullWaitGameRunnable.getInstance().WAIT
        _inputToGameKeyMapping = PlatformInputMappingFactory.getInstance().getPersistentInputMappingInstance().getInputMapping()
        _gameRunnable = NullWaitGameRunnable.getInstance()
        _isSingleKeyRepeatableProcessing = Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS)
        _NONE = GameKeyFactory.getInstance().NONE
        _gameKeyEventFactory = GameKeyEventFactory.getInstance()
        _lastKeyNotMapped = -1
        _SET_STATE = "setState"
        _baseGameStatistics = GameStatisticsFactory.getInstance()
  }
    
    construct new(abeClientInformation, commandListener, highScoresFactoryInterface, paintable, overlayPaintable, gameInitializationInterfaceFactoryInterface, isContinue) {
    initZeroes_DemoCanvas()
        super(commandListener, CurrentDisplayableFactory.getInstance().DEFAULT_CHILD_NAME_LIST, true)
        initFields_DemoCanvas()
        _abeClientInformation = abeClientInformation
        this.setWait(NullWaitGameRunnable.getInstance().WAIT)
        _gameInitializationInterfaceFactoryInterface = gameInitializationInterfaceFactoryInterface
        GameInitializationUtil.getInstance().initDemo(abeClientInformation, this, gameInitializationInterfaceFactoryInterface)
        ResizableListenerHandler.getInstance().fireEvent(false)
        _overlayPaintable = overlayPaintable
        _highScoresFactoryInterface = highScoresFactoryInterface
        this.setDefaultPaintableInterface(paintable)
        this.setPaintableInterface(this.getDefaultPaintableInterface())
        if (isContinue) {
            this.addCommand(GameCommandsFactory.getInstance().CONTINUE_COMMAND)
        }
        if (ChangedGameFeatureListener.getInstance().isChangedFeature(GameFeatureFactory.getInstance().SOUND)) {
            this.mediaInit()
        }
        _demoGameRunnable = DemoGameStartupRunnable.new(this)
        DisplayChangeEventHandler.getInstance().addListenerInterface(this)
    }
    

    onEvent(eventObject) {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this)
    }
    

    onDisplayChangeEvent(displayChangeEvent) {
        var jerror0 = Fiber.new {
            this.logUtil.putF(JR.objectString(StringMaker.new().append(this.commonLabels.START_LABEL).append(JR.objectString(this.displayInfo))), this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT)
            var scrollSelectionForm = this.getMenuForm()
            if ((scrollSelectionForm != null)) {
                var formType = FormTypeFactory.getInstance().getFormType()
                var rectangle = _formUtil.createFormRectangle()
                scrollSelectionForm.init(rectangle, formType)
            }
            _overlayPaintable.init()
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT, e)
        }
    }
    

    getCustomCommands() {
        var gameCommandsFactory = GameCommandsFactory.getInstance()
        if (J2MEUtil.isHTML()) {
            var commandArray = [gameCommandsFactory.START_COMMAND, HighScoreCommands.getInstance().DISPLAY, GameInputMappingCanvas.DISPLAY, gameCommandsFactory.DISPLAY_ABOUT]
            return commandArray
        } else {
            var commandList = BasicArrayListD.new()
            commandList.add(gameCommandsFactory.START_COMMAND)
            var inApplicationPurchaseFactory = InApplicationPurchaseFactory.getInstance()
            if (inApplicationPurchaseFactory.isEnabled()) {
                var list = LockableFeatureFactory.getInstance().getList()
                if (((list.size() > 0) && !inApplicationPurchaseFactory.isPurchased(list.get(0)))) {
                    commandList.add(gameCommandsFactory.BUY_COMMAND)
                }
            }
            commandList.add(HighScoreCommands.getInstance().DISPLAY)
            var jerror1 = Fiber.new {
                var isOverScan = OperatingSystemFactory.getInstance().getOperatingSystemInstance().isOverScan()
                if (SWTUtil.isSWT) {
                    commandList.add(GameInputMappingCanvas.DISPLAY)
                } else if (!isOverScan) {
                    commandList.add(gameCommandsFactory.DISPLAY_OPTIONS)
                    commandList.add(gameCommandsFactory.DISPLAY_LOAD_FORM)
                    commandList.add(GameInputMappingCanvas.DISPLAY)
                }
            }.try()
            if (jerror1 != null) {
                var e = JR.caught(jerror1)
            }
            commandList.add(gameCommandsFactory.DISPLAY_ABOUT)
            var commandArray = commandList.toArray()
            return commandArray
        }
    }
    

    initCommands(cmdListener) {
        this.removeAllCommands()
        var commandArray = this.getCustomCommands()
        var size = commandArray.count
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            this.addCommand(commandArray[index])
            }
        }
        CustomGameMenuUtil.add(this)
        this.setCommandListener(cmdListener)
    }
    

    initPostPaint() {
    }
    

    mediaInit() {
        AllBinaryMediaManager.init(EarlySoundsFactory.getInstance())
    }
    

    itemStateChanged(item) {
        ForcedLogUtil.log(this.commonStrings.NOT_IMPLEMENTED, this)
    }
    

    initMenu() {
        this.close()
        var commandTextItemArrayFactory = DemoLimitedCommandTextItemArrayFactory.getInstance().getCommandTextItemArrayFactory()
        var items = commandTextItemArrayFactory.getInstance(this.getCommandStack(), _basicColorFactory.BLACK, _basicColorFactory.WHITE)
        var formType = FormTypeFactory.getInstance().getFormType()
        var rectangle = _formUtil.createFormRectangle()
        PreLogUtil.put(JR.objectString(StringMaker.new().append(this.commonLabels.START_LABEL).append(JR.objectString(this.displayInfo))), this, "initMenu")
        var scrollSelectionForm = CommandCurrentSelectionFormFactory.getInstance(StringUtil.getInstance().EMPTY_STRING, items, rectangle, formType, 15, true, _basicColorFactory.BLACK, _basicColorFactory.WHITE)
        this.setMenuForm(scrollSelectionForm)
        var formType2 = FormTypeFactory.getInstance().getFormType()
        var rectangle2 = _formUtil.createFormRectangle()
        scrollSelectionForm.init(rectangle2, formType2)
        if ((this.getMenuForm() != ScrollSelectionFormNoneFactory.getInstance())) {
            this.setMenuInputProcessor(CommandFormInputProcessor.new(BasicArrayListD.new(), -1, this, this.getMenuForm()))
        }
        this.open()
    }
    

    open() {
        BasicMotionGesturesHandler.getInstance().addListenerInterface(this.getMenuInputProcessor())
        GameKeyEventHandler.getInstance().addListener(this.getMenuInputProcessor())
    }
    

    close() {
        BasicMotionGesturesHandler.getInstance().removeListener(this.getMenuInputProcessor())
        GameKeyEventHandler.getInstance().removeListener(this.getMenuInputProcessor())
    }
    

    getSourceId() {
        return DemoCanvas.id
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
        this.addGameKeyEvent(keyCode, false)
    }
    

    keyReleasedByDevice(keyCode, deviceId) {
        this.removeGameKeyEvent(keyCode, false)
    }
    

    keyRepeatedByDevice(keyCode, deviceId) {
        if (_isSingleKeyRepeatableProcessing) {
            this.addGameKeyEvent(keyCode, true)
        }
    }
    

    addGameKeyEvent(keyCode, repeated) {
        var jerror2 = Fiber.new {
            var gameKey = _inputToGameKeyMapping.getInstanceForCanvas(this, keyCode)
            if ((gameKey != _NONE)) {
                var gameKeyEvent = _gameKeyEventFactory.getInstanceForInput(this, gameKey)
                DownGameKeyEventHandler.getInstance().fireEvent(gameKeyEvent)
            } else {
                if ((_lastKeyNotMapped != keyCode)) {
                    _lastKeyNotMapped = keyCode
                    this.logUtil.putF(JR.objectString(StringMaker.new().append(_gameInputStrings.NO_KEY).appendint(keyCode)), this, _gameInputStrings.ADD_KEY_EVENT)
                }
            }
        }.try()
        if (jerror2 != null) {
            var e = JR.caught(jerror2)
            this.logUtil.put("Key Event Error", this, _gameInputStrings.ADD_KEY_EVENT, e)
        }
    }
    

    removeGameKeyEvent(keyCode, repeated) {
        var jerror3 = Fiber.new {
            var gameKey = _inputToGameKeyMapping.getInstanceForCanvas(this, keyCode)
            if ((gameKey != _NONE)) {
                var gameKeyEvent = _gameKeyEventFactory.getInstanceForInput(this, gameKey)
                UpGameKeyEventHandler.getInstance().fireEvent(gameKeyEvent)
            } else {
                this.logUtil.putF(JR.objectString(StringMaker.new().append(_gameInputStrings.NO_KEY).appendint(keyCode)), this, _gameInputStrings.REMOVE_KEY_EVENT)
            }
        }.try()
        if (jerror3 != null) {
            var e = JR.caught(jerror3)
            this.logUtil.put("Key Event Error", this, _gameInputStrings.REMOVE_KEY_EVENT, e)
        }
    }
    

    pause() {
        this.close()
        this.setPaused(true)
        _gameRunnable = NullWaitGameRunnable.getInstance()
        _gameCanvas.pause()
    }
    

    unPause() {
        this.open()
        _gameCanvas.unPause()
        _gameRunnable = _gameCanvas.gameRunnable
        this.setPaused(false)
    }
    

    isPausable() {
        if ((CurrentDisplayableFactory.getInstance().getUsedRunnable() == NullWaitGameRunnable.getInstance())) {
            return true
        } else {
            return false
        }
    }
    

    isGameOver() {
        this.logUtil.putF(JR.objectString(StringMaker.new().append(this.commonStrings.NOT_IMPLEMENTED).append(" since not a game")), this, "isGameOver")
        return false
    }
    

    setLoadStateHashtable(hashtable) {
        this.logUtil.putF("Trying to continue a demo lol - only continue a game canvas not the demo", this, "setLoadStateHashtable")
    }
    

    getLoadStateHashtable() {
        this.logUtil.putF("Trying to continue a demo lol - only continue a game canvas not the demo", this, "getLoadStateHashtable")
        return this.stdUtil.NULL_TABLE
    }
    

    getCurrentStateHashtable() {
        this.logUtil.putF("Trying to save the AI lol", this, "getCurrentStateHashtable")
        return this.stdUtil.NULL_TABLE
    }
    

    setHighScoreSubmitted(isNotUsed) {
    }
    

    paint(graphics) {
        _paintableInterface.paint(graphics)
        _paintedSpecialAnimationInterface.paintXY(graphics, 0, 0)
        _highScoresPaintable.paint(graphics)
        this.getBasicGameDemoPaintable().paint(graphics)
        _overlayPaintable.paint(graphics)
        _fullscreenPaintable.paint(graphics)
        _progressPaintable.paint(graphics)
    }
    

    paintThreed(graphics) {
        _paintableInterface.paintThreed(graphics)
        _paintedSpecialAnimationInterface.paintThreedXYZ(graphics, 0, 0, 0)
    }
    

    processGameOver() {
        this.logUtil.putF("Not Implemented since not a game", this, "setGameOver")
    }
    

    demoStateChange() {
        var newState = JR.i32(_state + 1)
        if ((newState > 2)) {
            newState = 0
        } else if ((newState == 2)) {
            if (!_highScoresHelper.isAnyHighScores()) {
                newState = 0
            } else {
                var highScores = _highScoresHelper.getNextHighScores()
                if ((highScores == NullHighScoresSingletonFactory.getInstance())) {
                    newState = 0
                } else {
                    this.getRealHighScoresPaintable().setHighScores(highScores)
                }
            }
        }
        this.setState(newState)
        this.updateDemoState()
    }
    

    updateDemoState() {
        PreLogUtil.put(JR.objectString(SmallIntegerSingletonFactory.getInstance().createInstance(_state)), this, _SET_STATE)
        this.getBasicGameDemoPaintable().setState(_state)
        if ((_state == 0)) {
            _highScoresPaintable = NullPaintable.getInstance()
            _paintedSpecialAnimationInterface = this.getSpecialAnimationInterface()
            if ((!_demoGameRunnable.isRunning() && _gameCanvas.isInitialized())) {
                this.getSpecialAnimationInterface().reset()
            }
        } else if ((_state == 1)) {
            _paintedSpecialAnimationInterface = SpecialAnimation.getInstance()
        } else if ((_state == 2)) {
            _highScoresPaintable = this.getRealHighScoresPaintable()
        }
        var gameAdState = _gameAdStateFactory.getCurrentInstance()
        gameAdState.processPageAdState()
    }
    

    getNextRandom() {
        Fiber.abort(JR.exception("Exception", this.commonStrings.NOT_IMPLEMENTED))
    }
    

    createGameLayerManager(randomValue) {
        Fiber.abort(JR.exception("Exception", this.commonStrings.NOT_IMPLEMENTED))
    }
    

    createRunnable(randomLevel) {
        Fiber.abort(JR.exception("Exception", this.commonStrings.NOT_IMPLEMENTED))
    }
    

    create() {
        PreLogUtil.put(this.commonStrings.START, this, "create")
        _highScoresPaintable = NullPaintable.getInstance()
        var randomLevel = this.getNextRandom()
        _gameCanvas = this.createRunnable(randomLevel)
        _basicColor = _gameCanvas.getLayerManager().getForegroundBasicColor()
        this.getRealHighScoresPaintable().setBasicColorP(_basicColor)
        _gameCanvas.setGameCanvasStartListener(this)
        var gameInfo = _gameCanvas.getLayerManager().getGameInfo()
        this.getHighScoresFactoryInterface().fetchHighScores(gameInfo, _highScoresHelper)
    }
    

    start() {
        var gameCanvas = _gameCanvas
        PreLogUtil.put(JR.objectString(StringMaker.new().append("Game Thread in DemoCanvas: ").append(this.stringUtil.toString(gameCanvas))), this, this.commonStrings.START)
        _canvasThread = _threadFactoryUtil.getInstanceGameCanvasRunnable(gameCanvas)
        _gameCanvas.setThread(_canvasThread)
        _threadFactoryUtil.start(_canvasThread)
        if ((this.getWait() == NullWaitGameRunnable.getInstance().WAIT)) {
            this.setWait(this.getTempWait())
        }
    }
    

    preDemoProcess() {
        if ((!_gameCanvas.isInitialized() || (_gameCanvas.getTitle() == NullGameCanvas.NO_GAME))) {
            if (AllBinaryMediaManager.update()) {
                if (!PrimaryPlayerQueueFactory.getInstance().process()) {
                    SecondaryPlayerQueueFactory.getInstance().process()
                }
            }
        }
        _overlayPaintable.update()
    }
    

    process() {
        super.process()
        this.getMenuInputProcessor().processInputList()
        this.preDemoProcess()
        if ((_state == 0)) {
            var indexedAnimationBehavior = (this.getSpecialAnimationInterface().getAnimationBehavior())
            if ((indexedAnimationBehavior.loopIndex < 1)) {
                _timeDelayHelper.setStartTimeTNT()
            }
            var demoGameMidlet = this.getCustomCommandListener()
            if (((_gameCanvas != NullGameCanvas.getInstance()) && _gameCanvas.isGameOver())) {
                this.stopGameDemo()
                var randomLevel = this.getNextRandom()
                var gameInfo = _gameCanvas.getLayerManager().getGameInfo()
                gameInfo.setCurrentLevel(randomLevel)
                _gameCanvas.setGameOver(false)
                this.start()
            } else if (((_gameCanvas == NullGameCanvas.getInstance()) && demoGameMidlet.isReady())) {
                if (!_demoGameRunnable.isRunning()) {
                    this.startDemoGame()
                    _demoGameRunnable.setRunning(true)
                    var thread = _threadFactoryUtil.getInstanceForRunnable(_demoGameRunnable)
                    _demoGameRunnable.setThread(thread)
                    _threadFactoryUtil.start(thread)
                }
            }
        }
    }
    

    startDemoGame() {
        DemoCanvasProgressUtil.showProgress(this)
    }
    

    stopGameDemo() {
        if ((_gameCanvas != NullGameCanvas.getInstance())) {
            this.logUtil.putF("Set Running False", this, "stopGameDemo")
            _gameCanvas.setRunning(false)
        }
        ThreadUtil.getInstance().join(_canvasThread)
    }
    

    showGamePaintable() {
        var METHOD_NAME = "showGamePaintable"
        PreLogUtil.put(this.commonStrings.START, this, METHOD_NAME)
        var isDefault = J2MEUtil.isHTML()
        if ((((_gameCanvas != NullGameCanvas.getInstance()) && (((_gameCanvas.isRunning() || isDefault) || SWTUtil.isSWT))) && !((_gameCanvas.getType() == NullGameCanvas.TYPE)))) {
            _gameRunnable = _gameCanvas.gameRunnable
            PreLogUtil.put("Showing Game", this, METHOD_NAME)
            this.setPaintableInterface(_gameCanvas)
        } else {
            _gameRunnable = NullWaitGameRunnable.getInstance()
            PreLogUtil.put("Not Showing Game", this, METHOD_NAME)
            this.setPaintableInterface(this.getDefaultPaintableInterface())
        }
    }
    

    isReadyForStateChange() {
        return (!_demoGameRunnable.isRunning() && _gameCanvas.isInitialized())
    }
    

    processGame() {
        _gameRunnable.run()
        if ((!_specialAnimationInterface.isComplete() && this.isReadyForStateChange())) {
            _specialAnimationInterface.nextFrame()
        }
        if ((_timeDelayHelper.isTimeTNT() && this.isReadyForStateChange())) {
            this.demoStateChange()
        } else {
            this.process()
        }
    }
    

    run() {
        this.logUtil.putF(this.commonStrings.START_RUNNABLE, this, this.commonStrings.RUN)
        var jerror4 = Fiber.new {
            var progressCanvas = ProgressCanvasFactory.getInstance()
            var features = Features.getInstance()
            var openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
            progressCanvas.addNormalPortion(50, "Demo Thread")
            this.setCurrentThread()
            this.setRunning(true)
            if (features.isFeature(MainFeatureFactory.getInstance().LOAD_ONDEMAND)) {
                progressCanvas.end()
            } else {
                progressCanvas.addNormalPortion(50, "Demo Thread Running")
            }
            _fullScreenUtil.initOnRun(this, this.getCustomCommandListener())
            this.initMenu()
            this.initPostPaint()
            this.updateDemoState()
            if (features.isDefault(openGLFeatureFactory.OPENGL_AS_GAME_THREAD)) {
                while (((_gameCanvas == NullGameCanvas.getInstance()) || !_gameCanvas.isInitialized())) {
                    this.loopTimeHelper.setStartTimeTNT()
                    this.processGame()
                    this.processLoopSleep()
                }
                var demoGameRunnable = DemoGameRunnable.new(this)
                var currentDisplayableFactory = CurrentDisplayableFactory.getInstance()
                currentDisplayableFactory.setRunnable(demoGameRunnable)
                currentDisplayableFactory.setMyCanvas(this)
                OpenGLThreadUtil.getInstance().onResume()
            }
            if ((features.isDefault(openGLFeatureFactory.OPENGL_AS_GAME_THREAD) || J2MEUtil.isHTML())) {
                var demoGameRunnable = DemoGameRunnable.new(this)
                var currentDisplayableFactory = CurrentDisplayableFactory.getInstance()
                currentDisplayableFactory.setRunnable(demoGameRunnable)
                currentDisplayableFactory.setMyCanvas(this)
            } else {
                while (this.isRunning()) {
                    this.run3()
                }
                this.end()
            }
        }.try()
        if (jerror4 != null) {
            var e = JR.caught(jerror4)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e)
        }
        this.logUtil.putF(this.commonStrings.END_RUNNABLE, this, this.commonStrings.RUN)
    }
    

    run3() {
        this.loopTimeHelper.setStartTimeTNT()
        this.processGame()
        this.processLoopSleep()
    }
    

    setRunning(running) {
        super.setRunning(running)
        var jerror5 = Fiber.new {
            var features = Features.getInstance()
            var openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
            if (running) {
            } else {
                if ((((features.isDefault(openGLFeatureFactory.OPENGL) || J2MEUtil.isHTML())) || SWTUtil.isSWT)) {
                    var currentDisplayableFactory = CurrentDisplayableFactory.getInstance()
                    currentDisplayableFactory.clearRunnable()
                    this.end()
                }
            }
        }.try()
        if (jerror5 != null) {
            var e = JR.caught(jerror5)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.SET_RUNNING, e)
        }
    }
    

    end() {
        var progressCanvas = ProgressCanvasFactory.getInstance()
        var features = Features.getInstance()
        _baseGameStatistics.add(JR.objectString(StringMaker.new().append(DemoCanvas.BOT_GAME_STATS).append(JR.objectString(_baseGameStatistics)).append(CommonSeps.getInstance().NEW_LINE)))
        _baseGameStatistics.init()
        if (features.isFeature(MainFeatureFactory.getInstance().LOAD_ONDEMAND)) {
            progressCanvas.start()
        }
        this.logUtil.putF("Demo End", this, this.commonStrings.RUN)
        this.close()
        DisplayChangeEventHandler.getInstance().removeListener(this)
        this.stopGameDemo()
    }
    

    setGameState(gameState) {
    }
    

    getGameState() {
        return _gameStateFactory.PLAYING_GAME_STATE
    }
    

    getGameCanvasRunnableInterface() {
        return _gameCanvas
    }
    

    isDemoLoading() {
        var gameCanvas = _gameCanvas
        if ((gameCanvas == NullGameCanvas.getInstance())) {
            return true
        } else if (gameCanvas.isInitialized()) {
            return false
        }
        return true
    }
    

    getState() {
        return _state
    }
    

    setState(state) {
        _state = state
    }
    

    isHighScoreSubmitted() {
        this.logUtil.putF("Wow the AI got a high score!", this, "isHighScoreSubmitted")
        return false
    }
    

    getRealHighScoresPaintable() {
        return _realHighScoresPaintable
    }
    

    setSpecialAnimationInterface(specialAnimationInterface) {
        specialAnimationInterface.setFrame(0)
        _specialAnimationInterface = specialAnimationInterface
    }
    

    getSpecialAnimationInterface() {
        return _specialAnimationInterface
    }
    

    setPaintableInterface(paintableInterface) {
        _paintableInterface = paintableInterface
    }
    

    getPaintableInterface() {
        return _paintableInterface
    }
    

    setDefaultPaintableInterface(defaultPaintableInterface) {
        _defaultPaintableInterface = defaultPaintableInterface
    }
    

    getDefaultPaintableInterface() {
        return _defaultPaintableInterface
    }
    

    getHighScoresFactoryInterface() {
        return _highScoresFactoryInterface
    }
    

    setMenuInputProcessor(menuInputProcessor) {
        _menuInputProcessor = menuInputProcessor
    }
    

    getMenuInputProcessor() {
        return _menuInputProcessor
    }
    

    getMenuForm() {
        return _menuForm
    }
    

    setMenuForm(menuForm) {
        _menuForm = menuForm
    }
    

    isInitialized() {
        return _initialized
    }
    

    getOverlayPaintable() {
        return _overlayPaintable
    }
    

    setBasicGameDemoPaintable(basicGameDemoPaintable) {
        _basicGameDemoPaintable = basicGameDemoPaintable
    }
    

    getBasicGameDemoPaintable() {
        return _basicGameDemoPaintable
    }
    

    setTempWait(tempWait) {
        _tempWait = tempWait
    }
    

    getTempWait() {
        return _tempWait
    }
    

    isSingleThread() {
        return (OpenGLFeatureUtil.getInstance().isAnyThreed() || SWTUtil.isSWT)
    }
    

    isRunningInAnotherThread() {
        var features = Features.getInstance()
        var openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        if (features.isDefault(openGLFeatureFactory.OPENGL_AS_GAME_THREAD)) {
            return true
        } else {
            return this.isRunning()
        }
    }
    

    getGameInitializationInterfaceFactoryInterface() {
        return _gameInitializationInterfaceFactoryInterface
    }
    

    getType() {
        return DemoCanvas.TYPE
    }
    

    getTitle() {
        return super.getTitle()
    }
    

    isPaused() {
        return super.isPaused()
    }
}

import "../../../../../org/allbinary/J2MEUtil" for J2MEUtil
import "../../../../../org/allbinary/animation/special/SpecialAnimation" for SpecialAnimation
import "../../../../../org/allbinary/business/advertisement/GameAdStateFactory" for GameAdStateFactory
import "../../../../../org/allbinary/canvas/CustomGameMenuUtil" for CustomGameMenuUtil
import "../../../../../org/allbinary/canvas/FullScreenUtil" for FullScreenUtil
import "../../../../../org/allbinary/canvas/GameStatisticsFactory" for GameStatisticsFactory
import "../../../../../org/allbinary/game/commands/GameCommandsFactory" for GameCommandsFactory
import "../../../../../org/allbinary/game/configuration/event/ChangedGameFeatureListener" for ChangedGameFeatureListener
import "../../../../../org/allbinary/game/configuration/feature/Features" for Features
import "../../../../../org/allbinary/game/configuration/feature/GameFeatureFactory" for GameFeatureFactory
import "../../../../../org/allbinary/game/configuration/feature/InputFeatureFactory" for InputFeatureFactory
import "../../../../../org/allbinary/game/configuration/feature/MainFeatureFactory" for MainFeatureFactory
import "../../../../../org/allbinary/game/init/GameInitializationUtil" for GameInitializationUtil
import "../../../../../org/allbinary/game/input/GameInputStrings" for GameInputStrings
import "../../../../../org/allbinary/game/input/GameKeyFactory" for GameKeyFactory
import "../../../../../org/allbinary/game/input/PlatformInputMappingFactory" for PlatformInputMappingFactory
import "../../../../../org/allbinary/game/input/event/DownGameKeyEventHandler" for DownGameKeyEventHandler
import "../../../../../org/allbinary/game/input/event/GameKeyEventFactory" for GameKeyEventFactory
import "../../../../../org/allbinary/game/input/event/GameKeyEventHandler" for GameKeyEventHandler
import "../../../../../org/allbinary/game/input/event/UpGameKeyEventHandler" for UpGameKeyEventHandler
import "../../../../../org/allbinary/game/layer/SWTUtil" for SWTUtil
import "../../../../../org/allbinary/game/score/HighScoreCommands" for HighScoreCommands
import "../../../../../org/allbinary/game/score/HighScoresHelper" for HighScoresHelper
import "../../../../../org/allbinary/game/score/HighScoresPaintable" for HighScoresPaintable
import "../../../../../org/allbinary/game/score/NullHighScoresSingletonFactory" for NullHighScoresSingletonFactory
import "../../../../../org/allbinary/game/state/GameStateFactory" for GameStateFactory
import "../../../../../org/allbinary/graphics/ResizableListenerHandler" for ResizableListenerHandler
import "../../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" for ProgressCanvasFactory
import "../../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../../org/allbinary/graphics/displayable/command/MyCommandsFactory" for MyCommandsFactory
import "../../../../../org/allbinary/graphics/displayable/event/DisplayChangeEventHandler" for DisplayChangeEventHandler
import "../../../../../org/allbinary/graphics/displayable/screen/FullScreenPaintableFactory" for FullScreenPaintableFactory
import "../../../../../org/allbinary/graphics/form/CommandCurrentSelectionFormFactory" for CommandCurrentSelectionFormFactory
import "../../../../../org/allbinary/graphics/form/FormTypeFactory" for FormTypeFactory
import "../../../../../org/allbinary/graphics/form/ScrollSelectionForm" for ScrollSelectionForm
import "../../../../../org/allbinary/graphics/form/ScrollSelectionFormNoneFactory" for ScrollSelectionFormNoneFactory
import "../../../../../org/allbinary/graphics/opengles/CurrentDisplayableFactory" for CurrentDisplayableFactory
import "../../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" for OpenGLFeatureFactory
import "../../../../../org/allbinary/graphics/opengles/OpenGLFeatureUtil" for OpenGLFeatureUtil
import "../../../../../org/allbinary/graphics/opengles/OpenGLThreadUtil" for OpenGLThreadUtil
import "../../../../../org/allbinary/graphics/paint/NullPaintable" for NullPaintable
import "../../../../../org/allbinary/graphics/paint/StatePaintableFactory" for StatePaintableFactory
import "../../../../../org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler" for BasicMotionGesturesHandler
import "../../../../../org/allbinary/logic/communication/log/ForcedLogUtil" for ForcedLogUtil
import "../../../../../org/allbinary/logic/communication/log/PreLogUtil" for PreLogUtil
import "../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../../org/allbinary/logic/system/os/OperatingSystemFactory" for OperatingSystemFactory
import "../../../../../org/allbinary/logic/system/security/licensing/InApplicationPurchaseFactory" for InApplicationPurchaseFactory
import "../../../../../org/allbinary/logic/system/security/licensing/LockableFeatureFactory" for LockableFeatureFactory
import "../../../../../org/allbinary/logic/util/event/EventStrings" for EventStrings
import "../../../../../org/allbinary/media/audio/AllBinaryMediaManager" for AllBinaryMediaManager
import "../../../../../org/allbinary/media/audio/EarlySoundsFactory" for EarlySoundsFactory
import "../../../../../org/allbinary/media/audio/PrimaryPlayerQueueFactory" for PrimaryPlayerQueueFactory
import "../../../../../org/allbinary/media/audio/SecondaryPlayerQueueFactory" for SecondaryPlayerQueueFactory
import "../../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../../org/allbinary/thread/NullThread" for NullThread
import "../../../../../org/allbinary/thread/ThreadFactoryUtil" for ThreadFactoryUtil
import "../../../../../org/allbinary/thread/ThreadUtil" for ThreadUtil
import "../../../../../org/allbinary/time/TimeDelayHelper" for TimeDelayHelper
import "../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../../java/lang/Thread" for Thread
import "./FormUtil" for FormUtil
import "./NullGameCanvas" for NullGameCanvas
import "./NoMenuInputProcessor" for NoMenuInputProcessor
import "./DemoGameStartupRunnable" for DemoGameStartupRunnable
import "./NullWaitGameRunnable" for NullWaitGameRunnable
import "./GameInputMappingCanvas" for GameInputMappingCanvas
import "./DemoLimitedCommandTextItemArrayFactory" for DemoLimitedCommandTextItemArrayFactory
import "./CommandFormInputProcessor" for CommandFormInputProcessor
import "./DemoCanvasProgressUtil" for DemoCanvasProgressUtil
import "./DemoGameRunnable" for DemoGameRunnable

