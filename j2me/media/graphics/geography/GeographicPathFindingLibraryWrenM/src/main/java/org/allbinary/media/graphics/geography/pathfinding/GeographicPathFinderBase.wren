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
// package org.allbinary.media.graphics.geography.pathfinding

import "../../../../../../allbinary_java" for JObject, JException, JR, Exception, RuntimeException

class GeographicPathFinderBase is JObject {
    static NULL_GEOGRAPHIC_PATH_FINDER_BASE {
    if (__NULL_GEOGRAPHIC_PATH_FINDER_BASE_set == null) {
      __NULL_GEOGRAPHIC_PATH_FINDER_BASE_set = true
      __NULL_GEOGRAPHIC_PATH_FINDER_BASE = GeographicPathFinderBase.new()
    }
    return __NULL_GEOGRAPHIC_PATH_FINDER_BASE
  }
  static NULL_GEOGRAPHIC_PATH_FINDER_BASE=(value) {
    __NULL_GEOGRAPHIC_PATH_FINDER_BASE_set = true
    __NULL_GEOGRAPHIC_PATH_FINDER_BASE = value
  }
  commonStrings { _commonStrings }
  commonStrings=(value) { _commonStrings = value }

  initFields_GeographicPathFinderBase() {
    _commonStrings = null
        _commonStrings = CommonStrings.getInstance()
  }

  construct new() {
    super()
    initFields_GeographicPathFinderBase()
  }
    

    searchTotalPath(startPathFindingNodeList, endPathFindingNodeList, totalPaths) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    searchTotalPathN(startPathFindingNodeList, endPathFindingNodeList, totalPaths, multipassState) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
}

import "../../../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "./MultipassState" for MultipassState

