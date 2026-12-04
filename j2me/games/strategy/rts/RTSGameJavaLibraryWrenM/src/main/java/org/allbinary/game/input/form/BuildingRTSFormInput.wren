/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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

import "../../../../../allbinary_java" for JObject, JException, JR, Exception, RuntimeException
import "./RTSFormInput" for RTSFormInput

class BuildingRTSFormInput is RTSFormInput {
  isUnitProducer { _isUnitProducer }
  isUnitProducer=(value) { _isUnitProducer = value }
  buildOnPathGameNotificationEvent { _buildOnPathGameNotificationEvent }
  buildOnPathGameNotificationEvent=(value) { _buildOnPathGameNotificationEvent = value }
  spotTakenGameNotificationEvent { _spotTakenGameNotificationEvent }
  spotTakenGameNotificationEvent=(value) { _spotTakenGameNotificationEvent = value }
  selectBuildSpotGameNotificationEvent { _selectBuildSpotGameNotificationEvent }
  selectBuildSpotGameNotificationEvent=(value) { _selectBuildSpotGameNotificationEvent = value }
  roadCollisionGameNotificationEvent { _roadCollisionGameNotificationEvent }
  roadCollisionGameNotificationEvent=(value) { _roadCollisionGameNotificationEvent = value }
  noMoneyGameNotificationEvent { _noMoneyGameNotificationEvent }
  noMoneyGameNotificationEvent=(value) { _noMoneyGameNotificationEvent = value }
  buildingCollisionGameNotificationEvent { _buildingCollisionGameNotificationEvent }
  buildingCollisionGameNotificationEvent=(value) { _buildingCollisionGameNotificationEvent = value }
  structureToCloseCollisionGameNotificationEvent { _structureToCloseCollisionGameNotificationEvent }
  structureToCloseCollisionGameNotificationEvent=(value) { _structureToCloseCollisionGameNotificationEvent = value }
  buildingGameNotificationEvent { _buildingGameNotificationEvent }
  buildingGameNotificationEvent=(value) { _buildingGameNotificationEvent = value }
  mapEdgeGameNotificationEvent { _mapEdgeGameNotificationEvent }
  mapEdgeGameNotificationEvent=(value) { _mapEdgeGameNotificationEvent = value }
  dropCellPositionHistory { _dropCellPositionHistory }
  dropCellPositionHistory=(value) { _dropCellPositionHistory = value }

  initFields_BuildingRTSFormInput() {
    _isUnitProducer = false
    _buildOnPathGameNotificationEvent = null
    _spotTakenGameNotificationEvent = null
    _selectBuildSpotGameNotificationEvent = null
    _roadCollisionGameNotificationEvent = null
    _noMoneyGameNotificationEvent = null
    _buildingCollisionGameNotificationEvent = null
    _structureToCloseCollisionGameNotificationEvent = null
    _buildingGameNotificationEvent = null
    _mapEdgeGameNotificationEvent = null
    _dropCellPositionHistory = null
        
        
        
        
        
        
        
        
        
        
        _dropCellPositionHistory = DropCellPositionHistory.getInstance()
  }
    

    construct new(groupInterface, isUnitProducer) {
        super(groupInterface)
        initFields_BuildingRTSFormInput()
        _isUnitProducer = isUnitProducer
        var smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        var basicColorFactory = BasicColorFactory.getInstance()
        _buildOnPathGameNotificationEvent = GameNotificationEvent.new(this, RTSGameStrings.getInstance().BUILD_ON_PATH, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
        _spotTakenGameNotificationEvent = GameNotificationEvent.new(this, RTSGameStrings.getInstance().SPOT_TAKEN, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
        _selectBuildSpotGameNotificationEvent = GameNotificationEvent.new(this, RTSGameStrings.getInstance().SELECT_BUILD_SPOT, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
        _roadCollisionGameNotificationEvent = GameNotificationEvent.new(this, RTSGameStrings.getInstance().ROAD_COLLISION, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
        _noMoneyGameNotificationEvent = GameNotificationEvent.new(this, RTSGameStrings.getInstance().NO_MONEY, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
        _buildingCollisionGameNotificationEvent = GameNotificationEvent.new(this, RTSGameStrings.getInstance().BUILDING_COLLISION, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
        _structureToCloseCollisionGameNotificationEvent = GameNotificationEvent.new(this, RTSGameStrings.getInstance().STRUCTURE_TO_CLOSE, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
        _buildingGameNotificationEvent = GameNotificationEvent.new(this, RTSGameStrings.getInstance().BUILDING, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
        _mapEdgeGameNotificationEvent = GameNotificationEvent.new(this, RTSGameStrings.getInstance().MAP_EDGE, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
    }
    

    setAllBinaryGameLayerManager(allBinaryGameLayerManager) {
        super.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
        var geographicMapCompositeInterface = allBinaryGameLayerManager
        var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        _buildOnPathGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        _spotTakenGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        _selectBuildSpotGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        _roadCollisionGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        _noMoneyGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        _buildingCollisionGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        _structureToCloseCollisionGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        _buildingGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        _mapEdgeGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
    }
    

    processGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, itemIndex) {
        super.process(layerManager)
        this.buildFromMotionInput(rtsPlayerLayerInterface, layerManager, item, itemIndex)
    }
    

    isPositionBlocked() {
        return _dropCellPositionHistory.isCellPositionWithDrop(this.getSelectedGeographicCellPosition())
    }
    

    isDemoLocked(item) {
        var factoryItem = item
        var layerInterfaceFactoryInterface = factoryItem.getLayerInterfaceFactoryInterface()
        if ((LockedUtil.getInstance().isLocked() && layerInterfaceFactoryInterface.isDemoLocked())) {
            return true
        } else {
            return false
        }
    }
    

    buildFromMotionInput(rtsPlayerLayerInterface, layerManager, item, itemIndex) {
        var commonStrings = CommonStrings.getInstance()
        this.logUtil.putF(commonStrings.START, this, "buildFromMotionInput")
        if ((layerManager == null)) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
        var geographicMapCompositeInterface = layerManager
        var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        if (this.isDemoLocked(item)) {
            rtsPlayerLayerInterface.add(ErrorSound.getInstance())
            LockedFeatureNotificationUtil.getInstance().fireWithColor(geographicMapInterface.getForegroundBasicColor())
            return
        }
        var geographicMapCellPosition = this.getSelectedGeographicCellPosition()
        if ((geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            if (!this.isPositionBlocked()) {
                var geographicMapCellType = geographicMapInterface.getCellTypeAt(geographicMapCellPosition)
                var raceTrackGeographicMapCellTypeFactory = geographicMapInterface.getGeographicMapCellTypeFactory()
                if (!raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellType)) {
                    if ((this.newUnconstructedRTSLayerInterfaceArray[itemIndex] == CollidableDestroyableDamageableLayer.getNullInstance())) {
                        this.newUnconstructedRTSLayerInterfaceArray[itemIndex] = this.getInstance(layerManager, item, geographicMapCellPosition)
                    } else {
                        var positionedLayer = this.newUnconstructedRTSLayerInterfaceArray[itemIndex]
                        var cellPoint = geographicMapCellPosition.getPoint()
                        positionedLayer.setPosition(cellPoint.getX(), cellPoint.getY(), cellPoint.getZ())
                        positionedLayer.geographicMapCellPositionAreaBase.update(geographicMapInterface)
                    }
                    var rtsLayer = this.newUnconstructedRTSLayerInterfaceArray[itemIndex]
                    this.attemptBuild(rtsPlayerLayerInterface, layerManager, rtsLayer, itemIndex)
                } else {
                    rtsPlayerLayerInterface.add(ErrorSound.getInstance())
                    if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                        GameNotificationEventHandler.getInstance().fireEvent(_buildOnPathGameNotificationEvent)
                    }
                }
            } else {
                rtsPlayerLayerInterface.add(ErrorSound.getInstance())
                if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                    GameNotificationEventHandler.getInstance().fireEvent(_spotTakenGameNotificationEvent)
                }
            }
        } else {
            rtsPlayerLayerInterface.add(ErrorSound.getInstance())
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler.getInstance().fireEvent(_selectBuildSpotGameNotificationEvent)
            }
        }
    }
    

    attemptBuild(rtsPlayerLayerInterface, layerManager, layerInterface, itemIndex) {
        this.logUtil.putF(StringMaker.new().append("Layer: ").append(StringUtil.getInstance().toString(layerInterface)).toString(), this, "attemptBuild")
        var geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase
        var occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList()
        if (!this.isBuildAttemptValid(rtsPlayerLayerInterface, layerInterface)) {
            return false
        }
        var geographicMapCellType = null
        if (true) {
            var index = JR.i32(occupyList.size() - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            var geographicMapCompositeInterface = layerManager
            var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]
            geographicMapCellType = geographicMapInterface.getCellTypeAt(occupyList.get(index))
            var raceTrackGeographicMapCellTypeFactory = geographicMapInterface.getGeographicMapCellTypeFactory()
            if (raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellType)) {
                rtsPlayerLayerInterface.add(ErrorSound.getInstance())
                if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                    GameNotificationEventHandler.getInstance().fireEvent(_roadCollisionGameNotificationEvent)
                }
                return false
            }
            }
        }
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
            capital.removeMoney(cost)
            this.add(rtsPlayerLayerInterface, layerManager, layerInterface)
            return true
        } else {
            rtsPlayerLayerInterface.add(ErrorSound.getInstance())
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler.getInstance().fireEvent(_noMoneyGameNotificationEvent)
            }
            return false
        }
    }
    

    isBuildAttemptValid(rtsPlayerLayerInterface, layerInterface) {
        var geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase
        var occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList()
        if (_dropCellPositionHistory.anyCellPositionWithDrop(occupyList)) {
            rtsPlayerLayerInterface.add(ErrorSound.getInstance())
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler.getInstance().fireEvent(_buildingCollisionGameNotificationEvent)
            }
            return false
        }
        if ((_isUnitProducer && _dropCellPositionHistory.anyCellPositionWithDrop(geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList()))) {
            rtsPlayerLayerInterface.add(ErrorSound.getInstance())
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler.getInstance().fireEvent(_structureToCloseCollisionGameNotificationEvent)
            }
            return false
        } else {
            if (this.isSurroundingCellsOffMap(layerInterface)) {
                rtsPlayerLayerInterface.add(ErrorSound.getInstance())
                if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                    GameNotificationEventHandler.getInstance().fireEvent(_mapEdgeGameNotificationEvent)
                }
                return false
            }
        }
        return true
    }
    

    add(rtsPlayerLayerInterface, layerManager, layerInterface) {
        var geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase
        var occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList()
        _dropCellPositionHistory.addAll(occupyList, layerInterface)
        var rtsPlayerGameInput = rtsPlayerLayerInterface.getPlayerGameInput()
        rtsPlayerGameInput.setSelectedRTSLayer(layerInterface, this.getSelectedGeographicCellPosition())
        layerManager.append(layerInterface)
        rtsPlayerLayerInterface.add(BuildingSound.getInstance())
        if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
            GameNotificationEventHandler.getInstance().fireEvent(_buildingGameNotificationEvent)
        }
    }
    

    isSurroundingCellsOffMap(layerInterface) {
        var geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase
        var occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList()
        var surroundList = geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList()
        var occupySize = occupyList.size()
        var surroundSize = surroundList.size()
        var stringBuffer = StringMaker.new()
        stringBuffer.append("occupySize: ")
        stringBuffer.appendint(occupySize)
        stringBuffer.append(" surroundSize: ")
        stringBuffer.appendint(surroundSize)
        stringBuffer.append(" surroundList: ")
        stringBuffer.append(StringUtil.getInstance().toString(surroundList))
        this.logUtil.putF(stringBuffer.toString(), this, "isSurroundingCellsOffMap")
        var isSurroundOffMap = false
        if (((occupySize == 1) && (surroundSize != 8))) {
            isSurroundOffMap = true
        } else if (((occupySize == 4) && (surroundSize != 12))) {
            isSurroundOffMap = true
        }
        if (((occupySize == 0) || isSurroundOffMap)) {
            return true
        } else {
            return false
        }
    }
}

import "../../../../../org/allbinary/game/input/RTSPlayerGameInput" for RTSPlayerGameInput
import "../../../../../org/allbinary/game/layer/DemoLockedWithCostLayerInterfaceFactoryInterface" for DemoLockedWithCostLayerInterfaceFactoryInterface
import "../../../../../org/allbinary/game/layer/GeographicMapCellPositionAreaBase" for GeographicMapCellPositionAreaBase
import "../../../../../org/allbinary/game/layer/RTSGameStrings" for RTSGameStrings
import "../../../../../org/allbinary/game/layer/RTSLayer" for RTSLayer
import "../../../../../org/allbinary/game/layer/RTSPlayerLayerInterface" for RTSPlayerLayerInterface
import "../../../../../org/allbinary/game/layer/capital/Capital" for Capital
import "../../../../../org/allbinary/game/layer/item/LayerInterfaceFactoryImageItem" for LayerInterfaceFactoryImageItem
import "../../../../../org/allbinary/graphics/form/item/ABCustomItem" for ABCustomItem
import "../../../../../org/allbinary/media/audio/BuildingSound" for BuildingSound
import "../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../org/allbinary/logic/java/bool/BooleanFactory" for BooleanFactory
import "../../../../../org/allbinary/logic/system/security/licensing/LockedFeatureNotificationUtil" for LockedFeatureNotificationUtil
import "../../../../../org/allbinary/logic/system/security/licensing/LockedUtil" for LockedUtil
import "../../../../../org/allbinary/game/identification/Group" for Group
import "../../../../../org/allbinary/game/layer/AllBinaryGameLayerManager" for AllBinaryGameLayerManager
import "../../../../../org/allbinary/game/layer/hud/event/GameNotificationEvent" for GameNotificationEvent
import "../../../../../org/allbinary/game/layer/hud/event/GameNotificationEventHandler" for GameNotificationEventHandler
import "../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" for CollidableDestroyableDamageableLayer
import "../../../../../org/allbinary/graphics/GPoint" for GPoint
import "../../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../../org/allbinary/layer/AllBinaryLayerManager" for AllBinaryLayerManager
import "../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../../org/allbinary/media/audio/ErrorSound" for ErrorSound
import "../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellType" for GeographicMapCellType
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface" for GeographicMapCompositeInterface
import "../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" for SimpleGeographicMapCellPositionFactory
import "../../../../../org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory" for DropCellPositionHistory
import "../../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellTypeFactory" for RaceTrackGeographicMapCellTypeFactory

