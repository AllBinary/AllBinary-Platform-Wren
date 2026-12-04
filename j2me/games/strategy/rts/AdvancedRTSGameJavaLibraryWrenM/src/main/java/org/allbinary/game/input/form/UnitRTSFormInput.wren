/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.input.form

import "../../../../../allbinary_java" for JObject, JException, JR, Exception
import "./RTSFormInput" for RTSFormInput

class UnitRTSFormInput is RTSFormInput {
    static DECAL_ID {
    if (__DECAL_ID_set == null) {
      __DECAL_ID_set = true
      __DECAL_ID = SmallIntegerSingletonFactory.getInstance().getAt(23)
    }
    return __DECAL_ID
  }
  static DECAL_ID=(value) {
    __DECAL_ID_set = true
    __DECAL_ID = value
  }
  noMoneyGameNotificationEvent { _noMoneyGameNotificationEvent }
  noMoneyGameNotificationEvent=(value) { _noMoneyGameNotificationEvent = value }
  newUnitGameNotificationEvent { _newUnitGameNotificationEvent }
  newUnitGameNotificationEvent=(value) { _newUnitGameNotificationEvent = value }

  initFields_UnitRTSFormInput() {
    _noMoneyGameNotificationEvent = null
    _newUnitGameNotificationEvent = null
        
        
  }
    

    construct new(groupInterface) {
        super(groupInterface)
        initFields_UnitRTSFormInput()
        var smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        var basicColorFactory = BasicColorFactory.getInstance()
        _noMoneyGameNotificationEvent = GameNotificationEvent.new(this, RTSGameStrings.getInstance().NO_MONEY, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE)
        _newUnitGameNotificationEvent = GameNotificationEvent.new(this, RTSGameStrings.getInstance().NEW_UNIT, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE)
        this.getHashtable().put(WorkWaypoint.ID, smallIntegerSingletonFactory.getAt(50))
    }
    

    setAllBinaryGameLayerManager(allBinaryGameLayerManager) {
        super.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
        var geographicMapCompositeInterface = allBinaryGameLayerManager
        var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        _noMoneyGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        _newUnitGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
    }
    

    processGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, itemIndex) {
        super.process(layerManager)
        var associatedRtsLayer2 = associatedRtsLayer
        var geographicMapCellPositionArea = associatedRtsLayer2.geographicMapCellPositionAreaBase
        var geographicMapCellPosition = geographicMapCellPositionArea.getNextSurroundingGeographicMapCellPosition()
        this.getHashtable().put(Layer.ID, associatedRtsLayer)
        this.getHashtable().put(UnitRTSFormInput.DECAL_ID, (rtsPlayerLayerInterface).getDecalBasicColor())
        if ((this.newUnconstructedRTSLayerInterfaceArray[itemIndex] == CollidableDestroyableDamageableLayer.getNullInstance())) {
            this.newUnconstructedRTSLayerInterfaceArray[itemIndex] = this.getInstance(layerManager, item, geographicMapCellPosition)
        } else {
            var selectedCellPoint = geographicMapCellPosition.getPoint()
            var positionedLayer = this.newUnconstructedRTSLayerInterfaceArray[itemIndex]
            positionedLayer.setPosition(selectedCellPoint.getX(), selectedCellPoint.getY(), positionedLayer.getZP())
            var geographicMapCompositeInterface = positionedLayer.allBinaryGameLayerManagerP
            var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]
            positionedLayer.geographicMapCellPositionAreaBase.update(geographicMapInterface)
        }
        var cellPoint = geographicMapCellPosition.getMidPoint()
        var rtsLayer = this.newUnconstructedRTSLayerInterfaceArray[itemIndex]
        rtsLayer.setPosition((cellPoint.getX() - rtsLayer.getHalfWidth()), (cellPoint.getY() - rtsLayer.getHalfHeight()), rtsLayer.getZP())
        this.attemptBuild(associatedRtsLayer2, rtsPlayerLayerInterface, layerManager, rtsLayer, itemIndex)
    }
    

    attemptBuild(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, layerInterface, itemIndex) {
        var cost = layerInterface.getCost()
        var capital = rtsPlayerLayerInterface.getCapital()
        var stringBuffer = StringMaker.new()
        stringBuffer.append("Trying to Build: ")
        stringBuffer.append(layerInterface.getName())
        stringBuffer.append(" for: $")
        stringBuffer.appendint(cost)
        stringBuffer.append(" with ")
        stringBuffer.appendint(JR.i32(capital.getTotalMoney()))
        this.logUtil.putF(stringBuffer.toString(), this, "attemptBuild")
        if ((cost <= capital.getTotalMoney())) {
            layerInterface.construct_(rtsPlayerLayerInterface)
            this.newUnconstructedRTSLayerInterfaceArray[itemIndex] = CollidableDestroyableDamageableLayer.getNullInstance()
            rtsPlayerLayerInterface.add(BuildingSound.getInstance())
            capital.removeMoney(cost)
            AssignWaypointsUtil.getInstance().set(layerInterface, associatedRtsLayer)
            layerManager.appendAt(layerInterface, PlayersSingletonFactory.total)
            var advancedRTSPlayerLayerInterface = rtsPlayerLayerInterface
            var advancedPlayerOwnedRTSLayers = advancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers()
            advancedPlayerOwnedRTSLayers.addUnit(layerInterface)
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler.getInstance().fireEvent(_newUnitGameNotificationEvent)
            }
        } else {
            rtsPlayerLayerInterface.add(ErrorSound.getInstance())
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler.getInstance().fireEvent(_noMoneyGameNotificationEvent)
            }
        }
    }
}

import "../../../../../org/allbinary/graphics/form/item/ABCustomItem" for ABCustomItem
import "../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../org/allbinary/game/layer/AdvancedPlayerOwnedRTSLayers" for AdvancedPlayerOwnedRTSLayers
import "../../../../../org/allbinary/game/layer/AdvancedRTSGameLayer" for AdvancedRTSGameLayer
import "../../../../../org/allbinary/game/layer/AdvancedRTSPlayerLayerInterface" for AdvancedRTSPlayerLayerInterface
import "../../../../../org/allbinary/game/layer/RTSGameStrings" for RTSGameStrings
import "../../../../../org/allbinary/game/layer/RTSLayer" for RTSLayer
import "../../../../../org/allbinary/game/layer/RTSPlayerLayerInterface" for RTSPlayerLayerInterface
import "../../../../../org/allbinary/game/layer/capital/Capital" for Capital
import "../../../../../org/allbinary/game/layer/unit/UnitLayer" for UnitLayer
import "../../../../../org/allbinary/game/layer/waypoint/WorkWaypoint" for WorkWaypoint
import "../../../../../org/allbinary/media/audio/BuildingSound" for BuildingSound
import "../../../../../org/allbinary/logic/java/bool/BooleanFactory" for BooleanFactory
import "../../../../../org/allbinary/game/identification/Group" for Group
import "../../../../../org/allbinary/game/layer/AllBinaryGameLayerManager" for AllBinaryGameLayerManager
import "../../../../../org/allbinary/game/layer/GeographicMapCellPositionAreaBase" for GeographicMapCellPositionAreaBase
import "../../../../../org/allbinary/game/layer/hud/event/GameNotificationEvent" for GameNotificationEvent
import "../../../../../org/allbinary/game/layer/hud/event/GameNotificationEventHandler" for GameNotificationEventHandler
import "../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" for CollidableDestroyableDamageableLayer
import "../../../../../org/allbinary/graphics/GPoint" for GPoint
import "../../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../../org/allbinary/layer/AllBinaryLayerManager" for AllBinaryLayerManager
import "../../../../../org/allbinary/layer/Layer" for Layer
import "../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../../org/allbinary/media/audio/ErrorSound" for ErrorSound
import "../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface" for GeographicMapCompositeInterface
import "../../../../../java/lang/Integer" for Integer
import "./AssignWaypointsUtil" for AssignWaypointsUtil
import "./PlayersSingletonFactory" for PlayersSingletonFactory

