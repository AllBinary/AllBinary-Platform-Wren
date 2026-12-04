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

class PropsTileMapPlacementVisitor is TileMapPlacementVisitor {
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  randomFactory { _randomFactory }
  randomFactory=(value) { _randomFactory = value }

  initFields_PropsTileMapPlacementVisitor() {
    _logUtil = null
    _randomFactory = null
        _logUtil = LogUtil.getInstance()
        _randomFactory = MyRandomFactory.getInstance()
  }

  construct new() {
    super()
    initFields_PropsTileMapPlacementVisitor()
  }
    

    visit(lastMap, mapData) {
        var layerIndex = 0
        var tileLayer = (lastMap.getLayer(layerIndex))
        var mapArray = tileLayer.getMapArray()
        var size = mapData.count
        var size2 = mapData[0].count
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
                        index2 = JR.i32(index2 + 1)
                    }
                    jfirst = false
                    if (!((index2 < size2))) break
                if ((mapArray[index][index2] == 14)) {
                } else {
                    this.visit2(mapArray, mapData, index, index2)
                }
                if (((index % 7) == 0)) {
                    if ((mapArray[index][index2] == 19)) {
                        var randomInt = _randomFactory.getAbsoluteNextIntAllowZero(3)
                        if ((randomInt == 0)) {
                            mapData[index][index2] = 1
                        } else if ((randomInt == 1)) {
                            mapData[index][index2] = 81
                        } else if ((randomInt == 2)) {
                            mapData[index][index2] = 97
                        }
                    } else if ((mapArray[index][index2] == 17)) {
                        var randomInt = _randomFactory.getAbsoluteNextIntAllowZero(3)
                        if ((randomInt == 0)) {
                            mapData[index][index2] = 17
                        } else if ((randomInt == 1)) {
                            mapData[index][index2] = 81
                        } else if ((randomInt == 2)) {
                            mapData[index][index2] = 97
                        }
                    }
                }
                if (((index2 % 7) == 0)) {
                    if ((mapArray[index][index2] == 34)) {
                        var randomInt = _randomFactory.getAbsoluteNextIntAllowZero(4)
                        if ((randomInt == 0)) {
                            mapData[index][index2] = 33
                        } else if ((randomInt == 1)) {
                            mapData[index][index2] = 65
                        } else if ((randomInt == 2)) {
                            mapData[index][index2] = 81
                        } else if ((randomInt == 3)) {
                            mapData[index][index2] = 97
                        }
                    }
                }
                }
            }
            }
        }
    }
    

    visit2(mapArray, mapData, index, index2) {
        var commonStrings = CommonStrings.getInstance()
        var countX = 0
        var countY = 0
        var index3 = JR.i32(index - 1)
        if (true) {
            var index4 = JR.i32(index2 - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index4 = JR.i32(index4 - 1)
                }
                jfirst = false
                if (!((index4 > 0))) break
            index3 = JR.i32(index3 - 1)
            if (((index3 < 0) || (index4 < 0))) {
                return
            }
            if (((mapArray[index3][index4] != 14) || (mapData[index3][index4] != 0))) {
                if (((countX > 10) && (countY > 10))) {
                    if (true) {
                        var index5 = JR.i32(index3 + 1)
                        var jfirst = true
                        while (true) {
                            if (!jfirst) {
                                index5 = JR.i32(index5 + 1)
                            }
                            jfirst = false
                            if (!((index5 < JR.i32(index - 1)))) break
                        if (true) {
                            var index6 = JR.i32(index4 + 1)
                            var jfirst = true
                            while (true) {
                                if (!jfirst) {
                                    index6 = JR.i32(index6 + 1)
                                }
                                jfirst = false
                                if (!((index6 < JR.i32(index2 - 1)))) break
                            if (((mapArray[index5][index6] != 14) || (mapData[index5][index6] != 0))) {
                                return
                            }
                            }
                        }
                        }
                    }
                    var x = JR.i32(index - (JR.idiv(countX, 2)))
                    var y = JR.i32(index2 - (JR.idiv(countY, 2)))
                    if (((((x >= 0) && (y >= 0)) && (x < mapData.count)) && (y < mapData[0].count))) {
                    }
                }
                return
            }
            countY = JR.i32(countY + 1)
            countX = JR.i32(countX + 1)
            }
        }
    }
}

import "../../../../../../org/allbinary/game/rand/MyRandomFactory" for MyRandomFactory
import "../../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../../../org/mapeditor/core/TileLayer" for TileLayer
import "../../../../../../org/mapeditor/core/TiledMap" for TiledMap

