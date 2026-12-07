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
import "./BasicMenuInputProcessor" for BasicMenuInputProcessor

class DemoCanvasBasicStartInputProcessor is BasicMenuInputProcessor {
  javaClassName { "org.allbinary.game.displayable.canvas.DemoCanvasBasicStartInputProcessor" }


  initZeroes_DemoCanvasBasicStartInputProcessor() {
  }
  initFields_DemoCanvasBasicStartInputProcessor() {
  }
    
    construct new(gameKeyEventList, gameCanvas) {
    initZeroes_DemoCanvasBasicStartInputProcessor()
        super(gameKeyEventList, -1, gameCanvas)
    }
    

    processInputList() {
        var list = this.getGameKeyEventList()
        var size = list.size()
        var gameKeyEvent = null
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            gameKeyEvent = list.objectArray[index]
            this.logUtil.putF(JR.objectString(StringMaker.new().append("Start GameKey: ").append(StringUtil.getInstance().toString(gameKeyEvent))), this, GameInputStrings.getInstance().PROCESS_INPUT)
            }
        }
        this.getCanvas().getCustomCommandListener().commandAction(GameCommandsFactory.getInstance().START_COMMAND, NullCanvas.NULL_CANVAS)
        return size
    }
}

import "../../../../../javax/microedition/lcdui/NullCanvas" for NullCanvas
import "../../../../../org/allbinary/game/commands/GameCommandsFactory" for GameCommandsFactory
import "../../../../../org/allbinary/game/input/GameInputStrings" for GameInputStrings
import "../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../org/allbinary/logic/string/StringUtil" for StringUtil

