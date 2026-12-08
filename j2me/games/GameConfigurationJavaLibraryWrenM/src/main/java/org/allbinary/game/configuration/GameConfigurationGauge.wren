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
// package org.allbinary.game.configuration

import "../../../../allbinary_java" for JObject, JException, JR
import "../../../../javax/microedition/lcdui/Gauge" for Gauge

class GameConfigurationGauge is Gauge {
  javaClassName { "org.allbinary.game.configuration.GameConfigurationGauge" }

  static HEIGHT { Gauge.HEIGHT }
  static HEIGHT=(v) { Gauge.HEIGHT = v }
  static INDEFINITE { Gauge.INDEFINITE }
  static INDEFINITE=(v) { Gauge.INDEFINITE = v }
  static CONTINUOUS_IDLE { Gauge.CONTINUOUS_IDLE }
  static CONTINUOUS_IDLE=(v) { Gauge.CONTINUOUS_IDLE = v }
  static INCREMENTAL_IDLE { Gauge.INCREMENTAL_IDLE }
  static INCREMENTAL_IDLE=(v) { Gauge.INCREMENTAL_IDLE = v }
  static CONTINUOUS_RUNNING { Gauge.CONTINUOUS_RUNNING }
  static CONTINUOUS_RUNNING=(v) { Gauge.CONTINUOUS_RUNNING = v }
  static INCREMENTAL_UPDATING { Gauge.INCREMENTAL_UPDATING }
  static INCREMENTAL_UPDATING=(v) { Gauge.INCREMENTAL_UPDATING = v }
  static IDEFINITE_FRAMES { Gauge.IDEFINITE_FRAMES }
  static IDEFINITE_FRAMES=(v) { Gauge.IDEFINITE_FRAMES = v }
  static PAINT_TIMEOUT { Gauge.PAINT_TIMEOUT }
  static PAINT_TIMEOUT=(v) { Gauge.PAINT_TIMEOUT = v }
  static OUTOFITEM { Gauge.OUTOFITEM }
  static OUTOFITEM=(v) { Gauge.OUTOFITEM = v }
  static LAYOUT_DEFAULT { Gauge.LAYOUT_DEFAULT }
  static LAYOUT_DEFAULT=(v) { Gauge.LAYOUT_DEFAULT = v }
  static LAYOUT_LEFT { Gauge.LAYOUT_LEFT }
  static LAYOUT_LEFT=(v) { Gauge.LAYOUT_LEFT = v }
  static LAYOUT_RIGHT { Gauge.LAYOUT_RIGHT }
  static LAYOUT_RIGHT=(v) { Gauge.LAYOUT_RIGHT = v }
  static LAYOUT_CENTER { Gauge.LAYOUT_CENTER }
  static LAYOUT_CENTER=(v) { Gauge.LAYOUT_CENTER = v }
  static LAYOUT_TOP { Gauge.LAYOUT_TOP }
  static LAYOUT_TOP=(v) { Gauge.LAYOUT_TOP = v }
  static LAYOUT_BOTTOM { Gauge.LAYOUT_BOTTOM }
  static LAYOUT_BOTTOM=(v) { Gauge.LAYOUT_BOTTOM = v }
  static LAYOUT_VCENTER { Gauge.LAYOUT_VCENTER }
  static LAYOUT_VCENTER=(v) { Gauge.LAYOUT_VCENTER = v }
  static LAYOUT_NEWLINE_BEFORE { Gauge.LAYOUT_NEWLINE_BEFORE }
  static LAYOUT_NEWLINE_BEFORE=(v) { Gauge.LAYOUT_NEWLINE_BEFORE = v }
  static LAYOUT_NEWLINE_AFTER { Gauge.LAYOUT_NEWLINE_AFTER }
  static LAYOUT_NEWLINE_AFTER=(v) { Gauge.LAYOUT_NEWLINE_AFTER = v }
  static LAYOUT_SHRINK { Gauge.LAYOUT_SHRINK }
  static LAYOUT_SHRINK=(v) { Gauge.LAYOUT_SHRINK = v }
  static LAYOUT_EXPAND { Gauge.LAYOUT_EXPAND }
  static LAYOUT_EXPAND=(v) { Gauge.LAYOUT_EXPAND = v }
  static LAYOUT_VSHRINK { Gauge.LAYOUT_VSHRINK }
  static LAYOUT_VSHRINK=(v) { Gauge.LAYOUT_VSHRINK = v }
  static LAYOUT_VEXPAND { Gauge.LAYOUT_VEXPAND }
  static LAYOUT_VEXPAND=(v) { Gauge.LAYOUT_VEXPAND = v }
  static LAYOUT_2 { Gauge.LAYOUT_2 }
  static LAYOUT_2=(v) { Gauge.LAYOUT_2 = v }
  static PLAIN { Gauge.PLAIN }
  static PLAIN=(v) { Gauge.PLAIN = v }
  static HYPERLINK { Gauge.HYPERLINK }
  static HYPERLINK=(v) { Gauge.HYPERLINK = v }
  static BUTTON { Gauge.BUTTON }
  static BUTTON=(v) { Gauge.BUTTON = v }
  static NULL_ITEM { Gauge.NULL_ITEM }
  static NULL_ITEM=(v) { Gauge.NULL_ITEM = v }
  static DISPOSED { Gauge.DISPOSED }
  static DISPOSED=(v) { Gauge.DISPOSED = v }
  static CANVAS { Gauge.CANVAS }
  static CANVAS=(v) { Gauge.CANVAS = v }
  static KEYED_DATA { Gauge.KEYED_DATA }
  static KEYED_DATA=(v) { Gauge.KEYED_DATA = v }
  static DISABLED { Gauge.DISABLED }
  static DISABLED=(v) { Gauge.DISABLED = v }
  static HIDDEN { Gauge.HIDDEN }
  static HIDDEN=(v) { Gauge.HIDDEN = v }
  static LAYOUT_NEEDED { Gauge.LAYOUT_NEEDED }
  static LAYOUT_NEEDED=(v) { Gauge.LAYOUT_NEEDED = v }
  static LAYOUT_CHANGED { Gauge.LAYOUT_CHANGED }
  static LAYOUT_CHANGED=(v) { Gauge.LAYOUT_CHANGED = v }
  static LAYOUT_CHILD { Gauge.LAYOUT_CHILD }
  static LAYOUT_CHILD=(v) { Gauge.LAYOUT_CHILD = v }
  static THEME_BACKGROUND { Gauge.THEME_BACKGROUND }
  static THEME_BACKGROUND=(v) { Gauge.THEME_BACKGROUND = v }
  static DRAW_BACKGROUND { Gauge.DRAW_BACKGROUND }
  static DRAW_BACKGROUND=(v) { Gauge.DRAW_BACKGROUND = v }
  static PARENT_BACKGROUND { Gauge.PARENT_BACKGROUND }
  static PARENT_BACKGROUND=(v) { Gauge.PARENT_BACKGROUND = v }
  static RELEASED { Gauge.RELEASED }
  static RELEASED=(v) { Gauge.RELEASED = v }
  static DISPOSE_SENT { Gauge.DISPOSE_SENT }
  static DISPOSE_SENT=(v) { Gauge.DISPOSE_SENT = v }
  static TRACK_MOUSE { Gauge.TRACK_MOUSE }
  static TRACK_MOUSE=(v) { Gauge.TRACK_MOUSE = v }
  static FOREIGN_HANDLE { Gauge.FOREIGN_HANDLE }
  static FOREIGN_HANDLE=(v) { Gauge.FOREIGN_HANDLE = v }
  static DRAG_DETECT { Gauge.DRAG_DETECT }
  static DRAG_DETECT=(v) { Gauge.DRAG_DETECT = v }
  static MOVE_OCCURRED { Gauge.MOVE_OCCURRED }
  static MOVE_OCCURRED=(v) { Gauge.MOVE_OCCURRED = v }
  static MOVE_DEFERRED { Gauge.MOVE_DEFERRED }
  static MOVE_DEFERRED=(v) { Gauge.MOVE_DEFERRED = v }
  static RESIZE_OCCURRED { Gauge.RESIZE_OCCURRED }
  static RESIZE_OCCURRED=(v) { Gauge.RESIZE_OCCURRED = v }
  static RESIZE_DEFERRED { Gauge.RESIZE_DEFERRED }
  static RESIZE_DEFERRED=(v) { Gauge.RESIZE_DEFERRED = v }
  static IGNORE_WM_CHANGEUISTATE { Gauge.IGNORE_WM_CHANGEUISTATE }
  static IGNORE_WM_CHANGEUISTATE=(v) { Gauge.IGNORE_WM_CHANGEUISTATE = v }
  static SKIN_NEEDED { Gauge.SKIN_NEEDED }
  static SKIN_NEEDED=(v) { Gauge.SKIN_NEEDED = v }
  static DEFAULT_WIDTH { Gauge.DEFAULT_WIDTH }
  static DEFAULT_WIDTH=(v) { Gauge.DEFAULT_WIDTH = v }
  static DEFAULT_HEIGHT { Gauge.DEFAULT_HEIGHT }
  static DEFAULT_HEIGHT=(v) { Gauge.DEFAULT_HEIGHT = v }
  static LRE { Gauge.LRE }
  static LRE=(v) { Gauge.LRE = v }
  static RLE { Gauge.RLE }
  static RLE=(v) { Gauge.RLE = v }
  static MAJOR { Gauge.MAJOR }
  static MAJOR=(v) { Gauge.MAJOR = v }
  static MINOR { Gauge.MINOR }
  static MINOR=(v) { Gauge.MINOR = v }
  static isMouseButtonDown { Gauge.isMouseButtonDown }
  static isMouseButtonDown=(v) { Gauge.isMouseButtonDown = v }

  initZeroes_GameConfigurationGauge() {
  }
  initFields_GameConfigurationGauge() {
  }
    
    construct new(gameConfiguration) {
    initZeroes_GameConfigurationGauge()
        super(gameConfiguration.getName(), JR.booleanValue(gameConfiguration.isModifiable()), (JR.intValue(gameConfiguration.getMaxValue()) - JR.intValue(gameConfiguration.getMinValue())), (JR.intValue(gameConfiguration.getValue()) - JR.intValue(gameConfiguration.getMinValue())))
    }
}


