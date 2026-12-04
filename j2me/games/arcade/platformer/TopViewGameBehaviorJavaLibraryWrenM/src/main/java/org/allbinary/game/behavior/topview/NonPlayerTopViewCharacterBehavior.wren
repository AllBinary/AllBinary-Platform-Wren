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
import "./TopViewCharacterBehavior" for TopViewCharacterBehavior

class NonPlayerTopViewCharacterBehavior is TopViewCharacterBehavior {
  geographicMapBehavior { _geographicMapBehavior }
  geographicMapBehavior=(value) { _geographicMapBehavior = value }
  CLIFF { _CLIFF }
  CLIFF=(value) { _CLIFF = value }

  initFields_NonPlayerTopViewCharacterBehavior() {
    _geographicMapBehavior = null
    _CLIFF = null
        _geographicMapBehavior = MultiGeographicMapBehavior.new()
        _CLIFF = BasicTerrainInfo.new(AngleFactory.getInstance().DOWN)
  }

  construct new() {
    super()
    initFields_NonPlayerTopViewCharacterBehavior()
  }
    

    terrainEvent(layer, direction, x, y, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition) {
        var maxColumns = geographicMapInterfaceArray[0].getAllBinaryTiledLayer().getColumns()
        if (((geographicMapCellPosition.getColumn() > 0) && (geographicMapCellPosition.getColumn() < maxColumns))) {
            var nextTerrainGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
            var geographicMapCellPositionFactory = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory()
            if ((direction == DirectionFactory.getInstance().LEFT)) {
                nextTerrainGeographicMapCellPosition = geographicMapCellPositionFactory.getAt((geographicMapCellPosition.getColumn() - 1), geographicMapCellPosition.getRow())
            } else if ((direction == DirectionFactory.getInstance().RIGHT)) {
                nextTerrainGeographicMapCellPosition = geographicMapCellPositionFactory.getAt((geographicMapCellPosition.getColumn() + 1), geographicMapCellPosition.getRow())
            }
            _geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, nextTerrainGeographicMapCellPosition)
            var hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
            if (!hasSolidBlock) {
                var terrainEvent = TerrainEventCircularStaticPool.getInstance().getNext(_CLIFF)
                TerrainEventHandler.getInstance(layer).fireEvent(terrainEvent)
            }
        }
    }
    

    terrainMove(layer, geographicMapInterfaceArray, x, y) {
        layer.moveDXY(x, y)
    }
}

import "../../../../../org/allbinary/media/graphics/geography/map/MultiGeographicMapBehavior" for MultiGeographicMapBehavior
import "../../../../../org/allbinary/direction/Direction" for Direction
import "../../../../../org/allbinary/direction/DirectionFactory" for DirectionFactory
import "../../../../../org/allbinary/game/terrain/BasicTerrainInfo" for BasicTerrainInfo
import "../../../../../org/allbinary/game/terrain/TerrainEvent" for TerrainEvent
import "../../../../../org/allbinary/game/terrain/TerrainEventCircularStaticPool" for TerrainEventCircularStaticPool
import "../../../../../org/allbinary/game/terrain/TerrainEventHandler" for TerrainEventHandler
import "../../../../../org/allbinary/layer/AllBinaryLayer" for AllBinaryLayer
import "../../../../../org/allbinary/math/AngleFactory" for AngleFactory
import "../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory" for BasicGeographicMapCellPositionFactory
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellType" for GeographicMapCellType
import "../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" for SimpleGeographicMapCellPositionFactory

