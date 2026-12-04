/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.behavior.topview

import "../../../../../allbinary_java" for JObject, JException, JR, Exception
import "./GeographicMapTopViewLayerBehavior" for GeographicMapTopViewLayerBehavior

class GeographicMapTopViewGameLayerBehavior1 is GeographicMapTopViewLayerBehavior {
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  gravityUtil { _gravityUtil }
  gravityUtil=(value) { _gravityUtil = value }
  geographicMapBehavior { _geographicMapBehavior }
  geographicMapBehavior=(value) { _geographicMapBehavior = value }
  autoStepBlocks { _autoStepBlocks }
  autoStepBlocks=(value) { _autoStepBlocks = value }
  offsetY { _offsetY }
  offsetY=(value) { _offsetY = value }
  previousGeographicMapCellPosition { _previousGeographicMapCellPosition }
  previousGeographicMapCellPosition=(value) { _previousGeographicMapCellPosition = value }

  initFields_GeographicMapTopViewGameLayerBehavior1() {
    _logUtil = null
    _gravityUtil = null
    _geographicMapBehavior = null
    _autoStepBlocks = false
    _offsetY = 0
    _previousGeographicMapCellPosition = null
        _logUtil = LogUtil.getInstance()
        _gravityUtil = GravityUtil.getInstance()
        _geographicMapBehavior = MultiGeographicMapBehavior.new()
        
        
        _previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  }
    

    construct new(maxGravityActionIndex, autoStepBlocks, offsetY) {
        super(maxGravityActionIndex)
        initFields_GeographicMapTopViewGameLayerBehavior1()
        _autoStepBlocks = autoStepBlocks
        _offsetY = offsetY
    }
    

    gravity(velocityProperties, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition) {
        if ((geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            _geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition)
            var hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
            if (!hasSolidBlock) {
                _gravityUtil.process(velocityProperties, _gravityUtil.GAME_GRAVITY_VELOCITY)
                velocityProperties.limitXYToForwardAndReverseMaxVelocity()
                this.gravity()
            } else {
            }
        }
    }
    

    getPosition(geographicMapInterfaceArray, layer, x, y) {
        var xCellPosition = ((layer.getXP() + -x) + layer.getWidth())
        var yCellPosition = ((layer.getYP() + -y) + layer.getHeight())
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition)
    }
    

    getLeftPosition(geographicMapInterfaceArray, layer) {
        var xCellPosition = layer.getXP()
        var yCellPosition = (layer.getYP() + layer.getHeight())
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition)
    }
    

    getRightPosition(geographicMapInterfaceArray, layer) {
        var xCellPosition = (layer.getXP() + layer.getWidth())
        var yCellPosition = (layer.getYP() + layer.getHeight())
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition)
    }
    

    getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y) {
        var geographicMapCellPosition = this.getPosition(geographicMapInterfaceArray, layer, x, y)
        if (((_previousGeographicMapCellPosition != geographicMapCellPosition) && (geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            var possibleStepGeographicMapCellPosition = geographicMapCellPosition
            var tiledLayer = geographicMapInterfaceArray[0].getAllBinaryTiledLayer()
            if (((((possibleStepGeographicMapCellPosition.getColumn() > 0) && (possibleStepGeographicMapCellPosition.getRow() > 0)) && (possibleStepGeographicMapCellPosition.getColumn() < tiledLayer.getColumns())) && (possibleStepGeographicMapCellPosition.getRow() < tiledLayer.getRows()))) {
                _geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
                var hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
                if (hasSolidBlock) {
                    velocityProperties.getVelocityXBasicDecimalP().setint(0)
                    _previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
                    return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
                } else {
                    _previousGeographicMapCellPosition = possibleStepGeographicMapCellPosition
                    return possibleStepGeographicMapCellPosition
                }
            }
        }
        _previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    }
    

    moveAndLand(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y) {
        if ((geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            var topViewCharacterInterface = (layer)
            topViewCharacterInterface.terrainMove(geographicMapInterfaceArray, geographicMapCellTypeArray, x, y)
        } else {
        }
    }
    

    move(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y) {
        var geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y)
        this.moveAndLand(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y)
        if ((geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            return false
        } else {
            return true
        }
    }
    

    left(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer) {
        var geographicMapCellPosition = this.getLeftPosition(geographicMapInterfaceArray, layer)
        if ((geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            var possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition.getColumn(), (geographicMapCellPosition.getRow() - 1))
            _geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
            var hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
            if (hasSolidBlock) {
                if (_autoStepBlocks) {
                    var topViewCharacterInterface = (layer)
                    topViewCharacterInterface.leftp()
                } else {
                    velocityProperties.getVelocityXBasicDecimalP().setint(0)
                }
            } else {
                var topViewCharacterInterface = (layer)
                topViewCharacterInterface.leftp()
            }
        }
    }
    

    right(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer) {
        var geographicMapCellPosition = this.getRightPosition(geographicMapInterfaceArray, layer)
        if ((geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            var possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition.getColumn(), (geographicMapCellPosition.getRow() - 1))
            _geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
            var hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
            if (hasSolidBlock) {
                if (_autoStepBlocks) {
                    var topViewCharacterInterface = (layer)
                    topViewCharacterInterface.rightp()
                } else {
                    velocityProperties.getVelocityXBasicDecimalP().setint(0)
                }
            } else {
                var topViewCharacterInterface = (layer)
                topViewCharacterInterface.rightp()
            }
        }
    }
}

import "../../../../../org/allbinary/media/graphics/geography/map/MultiGeographicMapBehavior" for MultiGeographicMapBehavior
import "../../../../../org/allbinary/game/layer/AllBinaryTiledLayer" for AllBinaryTiledLayer
import "../../../../../org/allbinary/game/physics/acceleration/GravityUtil" for GravityUtil
import "../../../../../org/allbinary/game/physics/velocity/VelocityProperties" for VelocityProperties
import "../../../../../org/allbinary/layer/AllBinaryLayer" for AllBinaryLayer
import "../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellType" for GeographicMapCellType
import "../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" for SimpleGeographicMapCellPositionFactory
import "./TopViewCharacterInterface" for TopViewCharacterInterface

