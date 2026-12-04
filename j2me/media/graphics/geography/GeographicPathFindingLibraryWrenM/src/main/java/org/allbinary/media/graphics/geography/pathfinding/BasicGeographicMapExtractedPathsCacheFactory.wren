// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding

import "../../../../../../allbinary_java" for JObject, JException, JR
import "../../../../../../org/allbinary/logic/util/cache/BaseBasicArrayListCache" for BaseBasicArrayListCache

class BasicGeographicMapExtractedPathsCacheFactory is BaseBasicArrayListCache {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = BasicGeographicMapExtractedPathsCacheFactory.new()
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

  initFields_BasicGeographicMapExtractedPathsCacheFactory() {
    _maxConcurrentPaths = 0
    _maxPaths = 0
        _maxConcurrentPaths = 0
        _maxPaths = 0
  }
    

    static getInstance() {
        return BasicGeographicMapExtractedPathsCacheFactory.instance
    }
    

    construct new() {
    super()
    initFields_BasicGeographicMapExtractedPathsCacheFactory()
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
    

    getPaths() {
        if ((this.list.size() > 0)) {
            return this.list.removeAt(0)
        } else {
            return BasicArrayListS.new(_maxPaths)
        }
    }
    

    release(list) {
        if (true) {
            var index = JR.i32(list.size() - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            BasicGeographicMapExtractedPathCacheFactory.getInstance().release(list.get(index))
            }
        }
        list.clear()
        this.list.add(list)
    }
}

import "../../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../../org/allbinary/util/BasicArrayListS" for BasicArrayListS
import "./BasicGeographicMapExtractedPathCacheFactory" for BasicGeographicMapExtractedPathCacheFactory

