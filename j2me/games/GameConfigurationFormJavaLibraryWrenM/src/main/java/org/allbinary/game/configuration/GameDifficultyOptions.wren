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

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../org/allbinary/graphics/displayable/screen/CommandForm" for CommandForm

class GameDifficultyOptions is CommandForm {
  javaClassName { "org.allbinary.game.configuration.GameDifficultyOptions" }

  static NULL_COMMAND_FORM { CommandForm.NULL_COMMAND_FORM }
  static NULL_COMMAND_FORM=(v) { CommandForm.NULL_COMMAND_FORM = v }
  meUtil { _meUtil }
  meUtil=(value) { _meUtil = value }
  list { _list }
  list=(value) { _list = value }

  initZeroes_GameDifficultyOptions() {
    _meUtil = null
    _list = null
  }
  initFields_GameDifficultyOptions() {
        _meUtil = MIDPUtil.getInstance()
        
  }
    
    construct new(commandListener, title, list, backgrounBasicColor, foregroundBasicColor) {
    initZeroes_GameDifficultyOptions()
        super(commandListener, title, backgrounBasicColor, foregroundBasicColor)
        initFields_GameDifficultyOptions()
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        _list = list
        this.update()
        this.initCommands(commandListener)
        var gameDifficultyFactory = GameDifficultyFactory.getInstance()
        this.setSelectedId(gameDifficultyFactory.getLevel())
    }
    

    open() {
        super.open()
    }
    

    close() {
        super.close()
        this.save()
    }
    

    save() {
        var gameDifficultyFactory = GameDifficultyFactory.getInstance()
        gameDifficultyFactory.setLevel(this.getSelectedId())
    }
    

    initCommands(cmdListener) {
        var gameCommandsFactory = GameCommandsFactory.getInstance()
        this.removeAllCommands()
        this.addCommand(gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS)
        this.setCommandListener(cmdListener)
    }
    

    update() {
        this.deleteAll()
        this.add(_list, "Difficulty", Choice.EXCLUSIVE)
        super.update()
    }
    

    add(list, name, option) {
        var choiceGroup = this.getChoiceGroup(list, name, option)
        if ((list.size() > 0)) {
            choiceGroup.setSelectedIndex(0, true)
        }
        _meUtil.appendItem(this, choiceGroup)
    }
    

    getChoiceGroup(list, name, option) {
        var METHOD_NAME = "addChoiceGroup"
        var NAME = "Adding Choice: "
        var choiceGroup = ChoiceGroup.new(name, option, StringUtil.getInstance().getArrayInstance(), NullImage.NULL_IMAGE_ARRAY)
        var size = list.size()
        var anyType = null
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            anyType = list.objectArray[index]
            this.logUtil.putF(JR.objectString(StringMaker.new().append(NAME).append(JR.objectString(anyType))), this, METHOD_NAME)
            choiceGroup.append(JR.objectString(anyType), NullImage.NULL_IMAGE)
            }
        }
        return choiceGroup
    }
    

    setSelectedId(id) {
        var choiceGroup = this.get(0)
        choiceGroup.setSelectedIndex(id, true)
    }
    

    getSelectedId() {
        var choiceGroup = this.get(0)
        return choiceGroup.getSelectedIndex()
    }
    

    getSelectedText() {
        var choiceGroup = this.get(0)
        var value = JR.intValue(JR.str(choiceGroup.getString(choiceGroup.getSelectedIndex())))
        return value
    }
}

import "../../../../javax/microedition/lcdui/Choice" for Choice
import "../../../../javax/microedition/lcdui/ChoiceGroup" for ChoiceGroup
import "../../../../javax/microedition/lcdui/NullImage" for NullImage
import "../../../../org/allbinary/MIDPUtil" for MIDPUtil
import "../../../../org/allbinary/game/commands/GameCommandsFactory" for GameCommandsFactory
import "../../../../org/allbinary/game/configuration/persistance/GameDifficultyFactory" for GameDifficultyFactory
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil

