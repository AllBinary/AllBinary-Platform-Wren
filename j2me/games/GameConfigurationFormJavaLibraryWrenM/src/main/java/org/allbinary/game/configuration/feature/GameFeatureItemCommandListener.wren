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
// package org.allbinary.game.configuration.feature

import "../../../../../allbinary_java" for JObject, JException, JR, Exception

class GameFeatureItemCommandListener is JObject {
  javaClassName { "org.allbinary.game.configuration.feature.GameFeatureItemCommandListener" }

  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  gameOptionsForm { _gameOptionsForm }
  gameOptionsForm=(value) { _gameOptionsForm = value }

  initZeroes_GameFeatureItemCommandListener() {
    _logUtil = null
    _gameOptionsForm = null
  }
  initFields_GameFeatureItemCommandListener() {
        _logUtil = LogUtil.getInstance()
        
  }
    
    construct new(gameOptionsForm) {
    initZeroes_GameFeatureItemCommandListener()
        super()
        initFields_GameFeatureItemCommandListener()
        _gameOptionsForm = gameOptionsForm
    }
    

    commandAction(command, item) {
        var jerror0 = Fiber.new {
            var itemLabel = item.getLabel()
            _logUtil.putF(JR.objectString(StringMaker.new().append(CommonLabels.getInstance().ITEM_LABEL).append(itemLabel)), this, MidletStrings.getInstance().COMMAND_ACTION)
            if ((item is GameConfigurationGauge)) {
                GameConfigurationUtil.getInstance().change(_gameOptionsForm, item)
            }
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            var commonStrings = CommonStrings.getInstance()
            _logUtil.put(commonStrings.EXCEPTION, this, MidletStrings.getInstance().COMMAND_ACTION, e)
        }
    }
}

import "../../../../../org/allbinary/game/configuration/GameConfigurationGauge" for GameConfigurationGauge
import "../../../../../org/allbinary/game/configuration/GameConfigurationUtil" for GameConfigurationUtil
import "../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../org/allbinary/midlet/MidletStrings" for MidletStrings
import "../../../../../org/allbinary/string/CommonLabels" for CommonLabels
import "../../../../../org/allbinary/string/CommonStrings" for CommonStrings

