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
// package org.allbinary.media.graphics.geography.map

import "../../../../../../allbinary_java" for JObject, JException, JR
import "./GeographicMapCellHistoryProgressBase" for GeographicMapCellHistoryProgressBase

class GeographicMapCellHistoryProgress is GeographicMapCellHistoryProgressBase {
  totalVisitedArray { _totalVisitedArray }
  totalVisitedArray=(value) { _totalVisitedArray = value }
  geographicMapCellHistoryArray { _geographicMapCellHistoryArray }
  geographicMapCellHistoryArray=(value) { _geographicMapCellHistoryArray = value }

  initFields_GeographicMapCellHistoryProgress() {
    _totalVisitedArray = null
    _geographicMapCellHistoryArray = null
        _totalVisitedArray = NullUtil.getInstance().NULL_INT_ARRAY
        _geographicMapCellHistoryArray = GeographicMapCellHistory.NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY
  }
    

    construct new(geographicMapCellHistoryArray) {
    super()
    initFields_GeographicMapCellHistoryProgress()
        _geographicMapCellHistoryArray = geographicMapCellHistoryArray
        this.init()
    }
    

    init() {
        _totalVisitedArray = List.filled(_geographicMapCellHistoryArray.count, 0)
    }
    

    isAnyProgress() {
        var isProgressing = false
        var size = _geographicMapCellHistoryArray.count
        var currentTotalVisited = 0
        var totalVisited = 0
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            totalVisited = _geographicMapCellHistoryArray[index].getTotalVisited()
            currentTotalVisited = _totalVisitedArray[index]
            if ((currentTotalVisited < totalVisited)) {
                isProgressing = true
                _totalVisitedArray[index] = totalVisited
            }
            }
        }
        return isProgressing
    }
}

import "../../../../../../org/allbinary/logic/NullUtil" for NullUtil
import "./GeographicMapCellHistory" for GeographicMapCellHistory

