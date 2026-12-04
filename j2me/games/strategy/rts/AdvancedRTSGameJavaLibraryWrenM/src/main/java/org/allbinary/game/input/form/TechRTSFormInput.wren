/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.input.form

import "../../../../../allbinary_java" for JObject, JException, JR, Exception
import "./RTSFormInput" for RTSFormInput

class TechRTSFormInput is RTSFormInput {
  EVENT { _EVENT }
  EVENT=(value) { _EVENT = value }
  noMoneyGameNotificationEvent { _noMoneyGameNotificationEvent }
  noMoneyGameNotificationEvent=(value) { _noMoneyGameNotificationEvent = value }

  initFields_TechRTSFormInput() {
    _EVENT = null
    _noMoneyGameNotificationEvent = null
        _EVENT = AllBinaryEventObject.new(this)
        
  }
    

    construct new(groupInterface) {
        super(groupInterface)
        initFields_TechRTSFormInput()
        var basicColorFactory = BasicColorFactory.getInstance()
        _noMoneyGameNotificationEvent = GameNotificationEvent.new(this, RTSGameStrings.getInstance().NO_MONEY, SmallIntegerSingletonFactory.getInstance().getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE)
    }
    

    setAllBinaryGameLayerManager(allBinaryGameLayerManager) {
        super.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
        var geographicMapCompositeInterface = allBinaryGameLayerManager
        var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        _noMoneyGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
    }
    

    processGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, itemIndex) {
        super.process(layerManager)
        var commonStrings = CommonStrings.getInstance()
        var stringMaker = StringMaker.new()
        var technologyRTSInterfaceImageItem = item
        var rtsInterface = technologyRTSInterfaceImageItem.getRtsInterface()
        this.logUtil.putF(stringMaker.append("isUpgradeable: ").appendboolean(rtsInterface.isUpgradeable()).toString(), this, commonStrings.PROCESS)
        if (rtsInterface.isUpgradeable()) {
            var cost = rtsInterface.getUpgradeCost()
            var capital = rtsPlayerLayerInterface.getCapital()
            stringMaker.delete(0, stringMaker.length())
            this.logUtil.putF(stringMaker.appendint(cost).append("<=").appendint(JR.i32(capital.getTotalMoney())).toString(), this, commonStrings.PROCESS)
            if ((cost <= capital.getTotalMoney())) {
                rtsPlayerLayerInterface.add(BuildingSound.getInstance())
                capital.removeMoney(cost)
                rtsInterface.upgrade()
                technologyRTSInterfaceImageItem.update()
                TechEventHandler.getInstance().fireEvent(_EVENT)
            } else {
                rtsPlayerLayerInterface.add(ErrorSound.getInstance())
                if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                    GameNotificationEventHandler.getInstance().fireEvent(_noMoneyGameNotificationEvent)
                }
            }
        }
    }
}

import "../../../../../org/allbinary/game/layer/RTSGameStrings" for RTSGameStrings
import "../../../../../org/allbinary/game/layer/RTSInterface" for RTSInterface
import "../../../../../org/allbinary/game/layer/RTSPlayerLayerInterface" for RTSPlayerLayerInterface
import "../../../../../org/allbinary/game/layer/TechnologyRTSInterfaceImageItem" for TechnologyRTSInterfaceImageItem
import "../../../../../org/allbinary/game/layer/capital/Capital" for Capital
import "../../../../../org/allbinary/game/rts/technology/event/TechEventHandler" for TechEventHandler
import "../../../../../org/allbinary/graphics/form/item/ABCustomItem" for ABCustomItem
import "../../../../../org/allbinary/media/audio/BuildingSound" for BuildingSound
import "../../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../../org/allbinary/logic/java/bool/BooleanFactory" for BooleanFactory
import "../../../../../org/allbinary/game/identification/Group" for Group
import "../../../../../org/allbinary/game/layer/AllBinaryGameLayerManager" for AllBinaryGameLayerManager
import "../../../../../org/allbinary/game/layer/hud/event/GameNotificationEvent" for GameNotificationEvent
import "../../../../../org/allbinary/game/layer/hud/event/GameNotificationEventHandler" for GameNotificationEventHandler
import "../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" for CollidableDestroyableDamageableLayer
import "../../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../../org/allbinary/layer/AllBinaryLayerManager" for AllBinaryLayerManager
import "../../../../../org/allbinary/logic/util/event/AllBinaryEventObject" for AllBinaryEventObject
import "../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../org/allbinary/media/audio/ErrorSound" for ErrorSound
import "../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface" for GeographicMapCompositeInterface

