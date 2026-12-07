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
// package org.allbinary.graphics.form.item

import "../../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../../org/allbinary/game/displayable/canvas/GameCommandCanvas" for GameCommandCanvas

class CustomTextBox is GameCommandCanvas {
  javaClassName { "org.allbinary.graphics.form.item.CustomTextBox" }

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
  textFieldItem { _textFieldItem }
  textFieldItem=(value) { _textFieldItem = value }
  inputFactory { _inputFactory }
  inputFactory=(value) { _inputFactory = value }

  initZeroes_CustomTextBox() {
    _textFieldItem = null
    _inputFactory = null
  }
  initFields_CustomTextBox() {
        
        _inputFactory = InputFactory.getInstance()
  }
    
    construct new(cmdListener, label, text, maxSize, constraints, font, backgroundBasicColor, foregroundBasicColor) {
    initZeroes_CustomTextBox()
        super(cmdListener, label, backgroundBasicColor, foregroundBasicColor)
        initFields_CustomTextBox()
        var stringUtil = StringUtil.getInstance()
        var textFieldItem = ABTextFieldItem.new(this, TextItemVisitor.new(), stringUtil.EMPTY_STRING, stringUtil.EMPTY_STRING, maxSize, 0, stringUtil.EMPTY_STRING, font, backgroundBasicColor, foregroundBasicColor)
        textFieldItem.setString(text)
        _textFieldItem = textFieldItem
        this.setTitle(label)
    }
    

    submit() {
    }
    

    onEventRaw(keyCode, deviceId, repeated) {
        this.logUtil.putF(JR.objectString(StringMaker.new().append(this.commonStrings.START).appendint(keyCode)), this, "onEvent")
        this.keyPressedByDevice(keyCode, deviceId)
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
        var jerror0 = Fiber.new {
            this.logUtil.putF(JR.objectString(StringMaker.new().append(CommonSeps.getInstance().SPACE).appendint(keyCode)), this, this.gameInputStrings.KEY_PRESSED)
            var platformKeyFactory = PlatformKeyFactory.getInstance()
            var input = _inputFactory.getInstanceById(keyCode)
            if (platformKeyFactory.isSubmission(input)) {
                this.submit()
            } else {
                _textFieldItem.keyPressed(keyCode)
            }
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.gameInputStrings.KEY_PRESSED, e)
        }
    }
    

    keyReleasedByDevice(keyCode, deviceId) {
    }
    

    paint(graphics) {
        graphics.setColor(this.backgroundColor)
        graphics.fillRect(0, 0, this.displayInfo.getLastWidth(), this.displayInfo.getLastHeight())
        graphics.setColor(this.foregroundColor)
        if (!J2MEUtil.isJ2ME()) {
            graphics.drawString(this.getTitle(), 8, 1, 0)
        }
        this.paintXY(graphics, 8, JR.i32(graphics.getFont().getHeight() + 2))
        super.paint(graphics)
    }
    

    paintXY(graphics, x, y) {
        _textFieldItem.paintXY(graphics, x, y)
    }
    

    getTextFieldItem() {
        return _textFieldItem
    }
}

import "../../../../../org/allbinary/J2MEUtil" for J2MEUtil
import "../../../../../org/allbinary/game/input/InputFactory" for InputFactory
import "../../../../../org/allbinary/game/input/PlatformKeyFactory" for PlatformKeyFactory
import "../../../../../org/allbinary/graphics/form/item/validation/TextItemVisitor" for TextItemVisitor
import "../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "./ABTextFieldItem" for ABTextFieldItem

