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
// package org.allbinary.game.layer.unit

import "../../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../../org/allbinary/game/layer/CollidableRTSBehavior" for CollidableRTSBehavior

class CollidableUnitBehavior is CollidableRTSBehavior {
  layerPartialCellPositionsUtil { _layerPartialCellPositionsUtil }
  layerPartialCellPositionsUtil=(value) { _layerPartialCellPositionsUtil = value }
  simpleSteeringVisitor { _simpleSteeringVisitor }
  simpleSteeringVisitor=(value) { _simpleSteeringVisitor = value }

  initFields_CollidableUnitBehavior() {
    _layerPartialCellPositionsUtil = null
    _simpleSteeringVisitor = null
        _layerPartialCellPositionsUtil = LayerPartialCellPositionsUtil.getInstance()
        _simpleSteeringVisitor = CollidableUnitBehavior_SimpleSteeringVisitor.new()
  }
    

    construct new(collidable) {
        super(collidable)
        initFields_CollidableUnitBehavior()
    }
    

    collideNone(ownerLayer, collidableInterfaceCompositeInterface) {
        this.chase(ownerLayer, collidableInterfaceCompositeInterface)
        var rtsLayer = collidableInterfaceCompositeInterface
        if ((rtsLayer.getType() == UnitLayer.getStaticType())) {
            this.collideUnit(ownerLayer, rtsLayer)
        }
    }
    

    steer(ownerLayer, collidableInterfaceCompositeInterface) {
        var ownerUnitLayer = ownerLayer
        var unitLayer = collidableInterfaceCompositeInterface
        var angleInfo2 = unitLayer.getRotationAnimationInterface().getAngleInfoP()
        var angleInfo = ownerUnitLayer.getRotationAnimationInterface().getAngleInfoP()
        var angle = (angleInfo.getAngle() - angleInfo2.getAngle())
        if (((angle < 90) || (angle > 270))) {
            return true
        } else if (((angle >= 90) || (angle <= 270))) {
            ownerUnitLayer.getGameKeyEventList().add(GameKeyEventFactory.getInstance().getInstanceForKey(ownerUnitLayer, Canvas.RIGHT))
            return false
        }
        Fiber.abort(JR.exception("Exception", "Error"))
    }
    

    chase(ownerLayer, collidableInterfaceCompositeInterface) {
        var rtsLayer = collidableInterfaceCompositeInterface
        if ((rtsLayer.getType() == UnitLayer.getStaticType())) {
            if (!_simpleSteeringVisitor.getList().contains(collidableInterfaceCompositeInterface)) {
                _simpleSteeringVisitor.getList().add(collidableInterfaceCompositeInterface)
            }
            var ownerUnitLayer = ownerLayer
            var list = ownerUnitLayer.getUnitWaypointBehavior().getSteeringVisitorList()
            if (!list.contains(_simpleSteeringVisitor)) {
                list.add(_simpleSteeringVisitor)
            }
        }
    }
    

    collideUnit(ownerLayer, unitLayer) {
        var ownerUnitLayer = ownerLayer
        var partialPositionList = UnitLayer.getPartialpositionlist()
        var geographicMapCompositeInterface = ownerUnitLayer.allBinaryGameLayerManagerP
        var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        var basicGeographicMap = geographicMapInterface
        var dropCellPositionHistory = DropCellPositionHistory.getInstance()
        var tiledLayerUtil = TiledLayerUtil.getInstance()
        var tiledLayer = basicGeographicMap.getAllBinaryTiledLayer()
        if (((ownerLayer.getXP() < unitLayer.getXP()) && (ownerLayer.getX2() > unitLayer.getXP()))) {
            var diff = (ownerLayer.getWidth() + 1)
            _layerPartialCellPositionsUtil.getAllDXY(basicGeographicMap, ownerLayer, -diff, 0, partialPositionList)
            if (!dropCellPositionHistory.anyCellPositionWithDrop(partialPositionList)) {
                var x = (unitLayer.getXP() - diff)
                var y = ownerLayer.getYP()
                x = tiledLayerUtil.keepOnMapX(tiledLayer, x, ownerLayer.getWidth())
                y = tiledLayerUtil.keepOnMapY(tiledLayer, y, ownerLayer.getHeight())
                ownerLayer.setPosition(x, y, ownerLayer.getZP())
            }
            _layerPartialCellPositionsUtil.getAllDXY(basicGeographicMap, unitLayer, diff, 0, partialPositionList)
            if (!dropCellPositionHistory.anyCellPositionWithDrop(partialPositionList)) {
                var x = (unitLayer.getXP() + diff)
                var y = unitLayer.getYP()
                x = tiledLayerUtil.keepOnMapX(tiledLayer, x, unitLayer.getWidth())
                y = tiledLayerUtil.keepOnMapY(tiledLayer, y, unitLayer.getHeight())
                unitLayer.setPosition(x, y, unitLayer.getZP())
            }
        }
        if (((ownerLayer.getYP() < unitLayer.getYP()) && (ownerLayer.getY2() > unitLayer.getYP()))) {
            var diff = (ownerLayer.getHeight() + 1)
            _layerPartialCellPositionsUtil.getAllDXY(basicGeographicMap, ownerLayer, 0, -diff, partialPositionList)
            if (!dropCellPositionHistory.anyCellPositionWithDrop(partialPositionList)) {
                var x = ownerLayer.getXP()
                var y = (unitLayer.getYP() - diff)
                x = tiledLayerUtil.keepOnMapX(tiledLayer, x, ownerLayer.getWidth())
                y = tiledLayerUtil.keepOnMapY(tiledLayer, y, ownerLayer.getHeight())
                ownerLayer.setPosition(x, y, ownerLayer.getZP())
            }
            _layerPartialCellPositionsUtil.getAllDXY(basicGeographicMap, unitLayer, 0, diff, partialPositionList)
            if (!dropCellPositionHistory.anyCellPositionWithDrop(partialPositionList)) {
                var x = unitLayer.getXP()
                var y = (unitLayer.getYP() + diff)
                x = tiledLayerUtil.keepOnMapX(tiledLayer, x, unitLayer.getWidth())
                y = tiledLayerUtil.keepOnMapY(tiledLayer, y, unitLayer.getHeight())
                unitLayer.setPosition(x, y, unitLayer.getZP())
            }
        }
    }
}

import "../../../../../javax/microedition/lcdui/Canvas" for Canvas
import "../../../../../org/allbinary/game/layer/SteeringVisitor" for SteeringVisitor
import "../../../../../org/allbinary/game/layer/AdvancedRTSGameLayer" for AdvancedRTSGameLayer
import "../../../../../org/allbinary/game/layer/CollidableCompositeLayer" for CollidableCompositeLayer
import "../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../org/allbinary/game/input/event/GameKeyEventFactory" for GameKeyEventFactory
import "../../../../../org/allbinary/game/layer/AllBinaryTiledLayer" for AllBinaryTiledLayer
import "../../../../../org/allbinary/game/layer/TiledLayerUtil" for TiledLayerUtil
import "../../../../../org/allbinary/game/layer/geographic/map/LayerPartialCellPositionsUtil" for LayerPartialCellPositionsUtil
import "../../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../../org/allbinary/logic/java/bool/BooleanFactory" for BooleanFactory
import "../../../../../org/allbinary/math/AngleInfo" for AngleInfo
import "../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface" for GeographicMapCompositeInterface
import "../../../../../org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory" for DropCellPositionHistory
import "../../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "./UnitLayer" for UnitLayer

class CollidableUnitBehavior_SimpleSteeringVisitor is SteeringVisitor {

  initFields_CollidableUnitBehavior_SimpleSteeringVisitor() {
  }

  construct new() {
    super()
    initFields_CollidableUnitBehavior_SimpleSteeringVisitor()
  }
        

        visit(anyType) {
            var logUtil = LogUtil.getInstance()
            var jerror0 = Fiber.new {
                var ownerLayer = anyType
                if ((this.getList().size() > 0)) {
                    var allbinaryLayer = this.getList().get(0)
                    var clear = this.steer(ownerLayer, allbinaryLayer)
                    if (clear) {
                        this.getList().clear()
                        return NullUtil.getInstance().NULL_OBJECT
                    }
                    return BooleanFactory.getInstance().TRUE
                }
                return NullUtil.getInstance().NULL_OBJECT
            }.try()
            if (jerror0 != null) {
                var e = jerror0
                var commonStrings = CommonStrings.getInstance()
                logUtil.put(commonStrings.EXCEPTION, this, "visit", e)
                return NullUtil.getInstance().NULL_OBJECT
            }
        }
}

