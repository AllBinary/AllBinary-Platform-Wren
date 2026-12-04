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

import "../../../../../../allbinary_java" for JObject, JException, JR, Exception

class PathCacheFactory is JObject {
    static pathFactory {
    if (__pathFactory_set == null) {
      __pathFactory_set = true
      __pathFactory = PathCacheFactory.new()
    }
    return __pathFactory
  }
  static pathFactory=(value) {
    __pathFactory_set = true
    __pathFactory = value
  }
  basicArrayListUtil { _basicArrayListUtil }
  basicArrayListUtil=(value) { _basicArrayListUtil = value }
  hashtable { _hashtable }
  hashtable=(value) { _hashtable = value }

  initFields_PathCacheFactory() {
    _basicArrayListUtil = null
    _hashtable = null
        _basicArrayListUtil = BasicArrayListUtil.getInstance()
        _hashtable = StdUtil.getInstance().createHashtable()
  }
    

    construct new() {
    super()
    initFields_PathCacheFactory()
    }
    

    static getInstance() {
        return PathCacheFactory.pathFactory
    }
    

    getSize() {
        return _hashtable.size()
    }
    

    add(pathId, list) {
        _hashtable.put(pathId, list)
    }
    

    remove(pathId) {
        _hashtable.remove(pathId)
    }
    

    removeAll() {
        _hashtable.clear()
        if ((_hashtable.size() > 0)) {
            Fiber.abort(JR.exception("Exception", "Did not clear"))
        }
    }
    

    getOrCreate(pathIdInteger) {
        var listCanBeNull = _hashtable.get(pathIdInteger)
        if ((listCanBeNull == null)) {
            listCanBeNull = _basicArrayListUtil.getImmutableInstance()
        }
        return listCanBeNull
    }
}

import "../../../../../../org/allbinary/logic/StdUtil" for StdUtil
import "../../../../../../org/allbinary/util/ABHashtable" for ABHashtable
import "../../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../../org/allbinary/util/BasicArrayListUtil" for BasicArrayListUtil
import "../../../../../../java/lang/Integer" for Integer

