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
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, Exception, RuntimeException
import "./WaypointPathRunnableBase" for WaypointPathRunnableBase

class MultipassWaypointPathRunnable is WaypointPathRunnableBase {
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  basicArrayListUtil { _basicArrayListUtil }
  basicArrayListUtil=(value) { _basicArrayListUtil = value }
  multipassState { _multipassState }
  multipassState=(value) { _multipassState = value }
  done { _done }
  done=(value) { _done = value }
  list { _list }
  list=(value) { _list = value }
  pathFindingInfo { _pathFindingInfo }
  pathFindingInfo=(value) { _pathFindingInfo = value }
  FIRST_RUNNABLE { _FIRST_RUNNABLE }
  FIRST_RUNNABLE=(value) { _FIRST_RUNNABLE = value }
  SECOND_RUNNABLE { _SECOND_RUNNABLE }
  SECOND_RUNNABLE=(value) { _SECOND_RUNNABLE = value }
  END_RUNNABLE { _END_RUNNABLE }
  END_RUNNABLE=(value) { _END_RUNNABLE = value }
  ALREADY_ENDED_RUNNABLE { _ALREADY_ENDED_RUNNABLE }
  ALREADY_ENDED_RUNNABLE=(value) { _ALREADY_ENDED_RUNNABLE = value }
  currentPassRunnable { _currentPassRunnable }
  currentPassRunnable=(value) { _currentPassRunnable = value }

  initFields_MultipassWaypointPathRunnable() {
    _logUtil = null
    _basicArrayListUtil = null
    _multipassState = null
    _done = false
    _list = null
    _pathFindingInfo = null
    _FIRST_RUNNABLE = null
    _SECOND_RUNNABLE = null
    _END_RUNNABLE = null
    _ALREADY_ENDED_RUNNABLE = null
    _currentPassRunnable = null
        _logUtil = LogUtil.getInstance()
        _basicArrayListUtil = BasicArrayListUtil.getInstance()
        _multipassState = MultipassState.new()
        _done = false
        _list = _basicArrayListUtil.getImmutableInstance()
        _pathFindingInfo = NullUtil.getInstance().NULL_OBJECT
        _FIRST_RUNNABLE = MultipassWaypointPathRunnable_FirstRunnable.new(this)
        _SECOND_RUNNABLE = MultipassWaypointPathRunnable_SecondRunnable.new(this)
        _END_RUNNABLE = MultipassWaypointPathRunnable_EndRunnable.new(this)
        _ALREADY_ENDED_RUNNABLE = MultipassWaypointPathRunnable_MultipassW89x3bc1d10aRUNNABLE_1.new()
        _currentPassRunnable = _FIRST_RUNNABLE
  }
    

    construct new() {
    super()
    initFields_MultipassWaypointPathRunnable()
    }
    

    setRunning(isRunning) {
        this.runningP = isRunning
        if (this.runningP) {
            this.reset()
            _done = false
        }
    }
    

    run() {
        var logUtil = LogUtil.getInstance()
        var jerror0 = Fiber.new {
            _currentPassRunnable.run()
        }.try()
        if (jerror0 != null) {
            var e = jerror0
            var commonStrings = CommonStrings.getInstance()
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e)
            this.setRunning(false)
        }
    }
    

    reset2() {
        _multipassState.step = 0
        _multipassState.iteration = 0
        _multipassState.iteration2 = 0
        _pathFindingInfo = NullUtil.getInstance().NULL_OBJECT
    }
    

    finish() {
        this.reset2()
        _currentPassRunnable = _ALREADY_ENDED_RUNNABLE
        _done = true
    }
    

    isDone() {
        return _done
    }
    

    reset() {
        this.reset2()
        _currentPassRunnable = _FIRST_RUNNABLE
        _done = false
    }
    

    processFirstRunnable() {
        var jerror1 = Fiber.new {
            this.pathFindingLayer.getWaypointRunnableLogHelper().start(this.pathFindingLayer)
            this.reset2()
            var geographicMapCellPosition = this.pathFindingLayer.getCurrentGeographicMapCellPosition()
            if ((geographicMapCellPosition == null)) {
                Fiber.abort(JR.exception("Exception", "Should never be running here"))
            }
            _pathFindingInfo = this.targetPathFindingLayer.getWaypointBehavior().getWaypoint().getPathFindingInfo(geographicMapCellPosition)
            var localPathFindingInfo = _pathFindingInfo
            _list = this.targetPathFindingLayer.getWaypointBehavior().getWaypoint().getPathsList(geographicMapCellPosition, localPathFindingInfo, _multipassState)
            if ((_list != _basicArrayListUtil.getImmutableInstance())) {
                _END_RUNNABLE.run()
            } else {
                _currentPassRunnable = _SECOND_RUNNABLE
            }
        }.try()
        if (jerror1 != null) {
            var e = jerror1
            var commonStrings = CommonStrings.getInstance()
            _logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e)
            this.setRunning(false)
            this.finish()
        }
    }
    

    processSecondRunnable() {
        var jerror2 = Fiber.new {
            var geographicMapCellPosition = this.pathFindingLayer.getCurrentGeographicMapCellPosition()
            var localPathFindingInfo = _pathFindingInfo
            _list = this.targetPathFindingLayer.getWaypointBehavior().getWaypoint().getPathsList(geographicMapCellPosition, localPathFindingInfo, _multipassState)
            if ((_list != _basicArrayListUtil.getImmutableInstance())) {
                _END_RUNNABLE.run()
            }
        }.try()
        if (jerror2 != null) {
            var e = jerror2
            var commonStrings = CommonStrings.getInstance()
            _logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e)
            this.setRunning(false)
            this.finish()
        }
    }
    

    processEndRunnable() {
        var jerror3 = Fiber.new {
            var waypointBehavior = this.pathFindingLayer.getWaypointBehavior()
            waypointBehavior.setWaypointPathsList(_list)
            this.pathFindingLayer.getWaypointRunnableLogHelper().end(this.pathFindingLayer)
        }.try()
        if (jerror3 != null) {
            var e = jerror3
            var commonStrings = CommonStrings.getInstance()
            _logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e)
            this.setRunning(false)
        }
        this.finish()
    }
}

import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../org/allbinary/thread/ARunnable" for ARunnable
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../org/allbinary/media/graphics/geography/pathfinding/MultipassState" for MultipassState
import "../../../../org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo" for PathFindingInfo
import "../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../org/allbinary/util/BasicArrayListUtil" for BasicArrayListUtil
import "../../../../java/lang/Runnable" for Runnable
import "./WaypointBehaviorBase" for WaypointBehaviorBase

class MultipassWaypointPathRunnable_FirstRunnable is ARunnable {
  multipassWaypointPathRunnable { _multipassWaypointPathRunnable }
  multipassWaypointPathRunnable=(value) { _multipassWaypointPathRunnable = value }

  initFields_MultipassWaypointPathRunnable_FirstRunnable() {
    _multipassWaypointPathRunnable = null
            
  }
        

        construct new(multipassWaypointPathRunnable) {
    super()
    initFields_MultipassWaypointPathRunnable_FirstRunnable()
            _multipassWaypointPathRunnable = multipassWaypointPathRunnable
        }
        

        run() {
            _multipassWaypointPathRunnable.processFirstRunnable()
        }
}

//    private boolean first = true;
class MultipassWaypointPathRunnable_SecondRunnable is ARunnable {
  multipassWaypointPathRunnable { _multipassWaypointPathRunnable }
  multipassWaypointPathRunnable=(value) { _multipassWaypointPathRunnable = value }

  initFields_MultipassWaypointPathRunnable_SecondRunnable() {
    _multipassWaypointPathRunnable = null
            
  }
        

        construct new(multipassWaypointPathRunnable) {
    super()
    initFields_MultipassWaypointPathRunnable_SecondRunnable()
            _multipassWaypointPathRunnable = multipassWaypointPathRunnable
        }
        

        run() {
            _multipassWaypointPathRunnable.processSecondRunnable()
        }
}

class MultipassWaypointPathRunnable_EndRunnable is ARunnable {
  multipassWaypointPathRunnable { _multipassWaypointPathRunnable }
  multipassWaypointPathRunnable=(value) { _multipassWaypointPathRunnable = value }

  initFields_MultipassWaypointPathRunnable_EndRunnable() {
    _multipassWaypointPathRunnable = null
            
  }
        

        construct new(multipassWaypointPathRunnable) {
    super()
    initFields_MultipassWaypointPathRunnable_EndRunnable()
            _multipassWaypointPathRunnable = multipassWaypointPathRunnable
        }
        

        run() {
            _multipassWaypointPathRunnable.processEndRunnable()
        }
}

class MultipassWaypointPathRunnable_MultipassW89x3bc1d10aRUNNABLE_1 is ARunnable {

  initFields_MultipassWaypointPathRunnable_MultipassW61RUNNABLE_1() {
  }
        

        construct new() {
            super()
        }
        

        run() {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

