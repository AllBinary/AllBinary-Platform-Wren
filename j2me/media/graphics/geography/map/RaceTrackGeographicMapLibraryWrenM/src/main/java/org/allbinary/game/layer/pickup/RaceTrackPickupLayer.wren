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
// package org.allbinary.game.layer.pickup

import "../../../../../allbinary_java" for JObject, JException, JR, Exception
import "./PickupLayer" for PickupLayer

class RaceTrackPickupLayer is PickupLayer {
    static NAME { "RaceTrackPickupLayer" }
  viewPositionEventHandler { _viewPositionEventHandler }
  viewPositionEventHandler=(value) { _viewPositionEventHandler = value }

  initFields_RaceTrackPickupLayer() {
    _viewPositionEventHandler = null
        _viewPositionEventHandler = ViewPositionEventHandler.getInstance()
  }
    

    construct new() {
        super(RaceTrackPickupLayer.NAME, RemoteInfo.REMOTE_INFO, 0, CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY, NullAnimationFactory.getFactoryInstance().getInstance(0), Rectangle.new(PointFactory.getInstance().ZERO_ZERO, 0, 0), TileLayerPositionIntoViewPosition.new())
        initFields_RaceTrackPickupLayer()
    }
    

    setTiledLayer(tiledLayer) {
        var viewPosition = this.getViewPosition()
        viewPosition.setTiledLayer(tiledLayer)
        _viewPositionEventHandler.addListener(this)
    }
    

    setDestroyed(destroyed) {
        super.setDestroyed(destroyed)
        if (this.isDestroyed()) {
            _viewPositionEventHandler.removeListener(this)
        }
    }
}

import "../../../../../org/allbinary/animation/NullAnimationFactory" for NullAnimationFactory
import "../../../../../org/allbinary/game/layer/AllBinaryTiledLayer" for AllBinaryTiledLayer
import "../../../../../org/allbinary/game/multiplayer/layer/RemoteInfo" for RemoteInfo
import "../../../../../org/allbinary/game/view/TileLayerPositionIntoViewPosition" for TileLayerPositionIntoViewPosition
import "../../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../../org/allbinary/graphics/Rectangle" for Rectangle
import "../../../../../org/allbinary/layer/AllBinaryLayer" for AllBinaryLayer
import "../../../../../org/allbinary/view/event/ViewPositionEventHandler" for ViewPositionEventHandler
import "./CountedPickedUpLayerInterfaceFactory" for CountedPickedUpLayerInterfaceFactory

