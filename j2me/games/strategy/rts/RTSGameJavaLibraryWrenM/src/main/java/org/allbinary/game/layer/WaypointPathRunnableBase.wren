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
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, Exception

class WaypointPathRunnableBase is JObject {
  layerDistanceUtil { _layerDistanceUtil }
  layerDistanceUtil=(value) { _layerDistanceUtil = value }
  pathFindingLayer { _pathFindingLayer }
  pathFindingLayer=(value) { _pathFindingLayer = value }
  targetPathFindingLayer { _targetPathFindingLayer }
  targetPathFindingLayer=(value) { _targetPathFindingLayer = value }
  priorityP { _priorityP }
  priorityP=(value) { _priorityP = value }
  runningP { _runningP }
  runningP=(value) { _runningP = value }

  initFields_WaypointPathRunnableBase() {
    _layerDistanceUtil = null
    _pathFindingLayer = null
    _targetPathFindingLayer = null
    _priorityP = 0
    _runningP = false
        _layerDistanceUtil = LayerDistanceUtil.getInstance()
        _pathFindingLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYER
        _targetPathFindingLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYER
        _priorityP = Integer.MAX_VALUE
        _runningP = false
  }

  construct new() {
    super()
    initFields_WaypointPathRunnableBase()
  }
    

    isRunning() {
        return _runningP
    }
    

    setRunning(isRunning) {
        _runningP = isRunning
    }
    

    setThread(thread) {
    }
    

    setTargetLayer(waypointLayer) {
        _targetPathFindingLayer = waypointLayer
        this.setPriority()
    }
    

    setPriority() {
        var pathFindingLayer = _pathFindingLayer
        var targetLayer = _targetPathFindingLayer
        if ((targetLayer != null)) {
            var distance = _layerDistanceUtil.getDistance(targetLayer, pathFindingLayer)
            var distanceCategory = JR.idiv(distance, 70)
            _priorityP = distanceCategory
        }
    }
    

    getTargetLayer() {
        return _targetPathFindingLayer
    }
    

    setUnitLayer(unitLayer) {
        _pathFindingLayer = unitLayer
    }
    

    getPriority() {
        return _priorityP
    }
    

    isDone() {
        return true
    }
    

    run() {
    }
    

    reset() {
    }
}

import "../../../../org/allbinary/layer/AllBinaryLayer" for AllBinaryLayer
import "../../../../org/allbinary/math/LayerDistanceUtil" for LayerDistanceUtil
import "../../../../org/allbinary/thread/PriorityRunnable" for PriorityRunnable
import "../../../../org/allbinary/thread/RunnableInterface" for RunnableInterface
import "../../../../java/lang/Integer" for Integer
import "../../../../java/lang/Thread" for Thread
import "./NullPathFindingLayer" for NullPathFindingLayer
import "./PathFindingLayerInterface" for PathFindingLayerInterface

