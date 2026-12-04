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
// package org.allbinary.game.behavior.topview.placement

import "../../../../../../allbinary_java" for JObject, JException, JR
import "./TileMapPlacementVisitor" for TileMapPlacementVisitor

class AllAnimationsEverywhereTileMapPlacementVisitor is TileMapPlacementVisitor {

  initFields_AllAnimationsEverywhereTileMapPlacementVisitor() {
  }

  construct new() {
    super()
    initFields_AllAnimationsEverywhereTileMapPlacementVisitor()
  }
    

    visit(lastMap, mapData) {
        var size = mapData.count
        var size2 = JR.i32(mapData[0].count - 7)
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            if (true) {
                var index2 = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index2 = JR.i32(index2 + 7)
                    }
                    jfirst = false
                    if (!((index2 < size2))) break
                mapData[index][index2] = 1
                mapData[index][JR.i32(index2 + 1)] = 17
                mapData[index][JR.i32(index2 + 2)] = 33
                mapData[index][JR.i32(index2 + 3)] = 49
                mapData[index][JR.i32(index2 + 4)] = 65
                mapData[index][JR.i32(index2 + 5)] = 81
                mapData[index][JR.i32(index2 + 6)] = 97
                }
            }
            }
        }
    }
}

import "../../../../../../org/mapeditor/core/TiledMap" for TiledMap

