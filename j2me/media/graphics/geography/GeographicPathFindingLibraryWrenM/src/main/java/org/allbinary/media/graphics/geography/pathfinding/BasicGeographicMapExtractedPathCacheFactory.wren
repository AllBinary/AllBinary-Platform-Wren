// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding

import "../../../../../../allbinary_java" for JObject, JException, JR
import "../../../../../../org/allbinary/logic/util/cache/BaseBasicArrayListCache" for BaseBasicArrayListCache

class BasicGeographicMapExtractedPathCacheFactory is BaseBasicArrayListCache {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = BasicGeographicMapExtractedPathCacheFactory.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  maxConcurrentPaths { _maxConcurrentPaths }
  maxConcurrentPaths=(value) { _maxConcurrentPaths = value }
  maxPaths { _maxPaths }
  maxPaths=(value) { _maxPaths = value }

  initFields_BasicGeographicMapExtractedPathCacheFactory() {
    _maxConcurrentPaths = 0
    _maxPaths = 0
        _maxConcurrentPaths = 0
        _maxPaths = 0
  }
    

    static getInstance() {
        return BasicGeographicMapExtractedPathCacheFactory.instance
    }
    

    construct new() {
    super()
    initFields_BasicGeographicMapExtractedPathCacheFactory()
    }
    

    init(maxConcurrentPaths, maxPaths) {
        if ((maxConcurrentPaths != _maxConcurrentPaths)) {
            if (true) {
                var index = maxConcurrentPaths
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index - 1)
                    }
                    jfirst = false
                    if (!((index >= _maxConcurrentPaths))) break
                this.list.add(BasicArrayListS.new(maxPaths))
                }
            }
            _maxConcurrentPaths = maxConcurrentPaths
        }
        _maxPaths = maxPaths
    }
    

    getPath() {
        if ((this.list.size() > 0)) {
            return this.list.removeAt(0)
        } else {
            return BasicArrayListS.new(_maxPaths)
        }
    }
    

    release(list) {
        list.clear()
        this.list.add(list)
    }
}

import "../../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../../org/allbinary/util/BasicArrayListS" for BasicArrayListS

