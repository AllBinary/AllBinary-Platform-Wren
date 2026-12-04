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
// package org.allbinary.media.graphics.geography.map.racetrack

import "../../../../../../../allbinary_java" for JObject, JException, JR

class RaceTracksPathPrinter is JObject {

  initFields_RaceTracksPathPrinter() {
  }

  construct new() {
    super()
    initFields_RaceTracksPathPrinter()
  }
    

    printPath(list) {
        var size = list.size()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            var anyType = list.get(index)
            PreLogUtil.put(StringMaker.new().append("pathList.add(cellPositionFactory.getInstance").append(anyType.toString()).append(");").toString(), this, "printPath")
            }
        }
    }
    

    printPaths(list) {
        var size = list.size()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            System.print(StringMaker.new().append(" Path ").appendint(index).append(CommonLabels.getInstance().COLON_SEP).toString())
            this.printPath(list.get(index))
            }
        }
    }
}

import "../../../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../../../../org/allbinary/logic/communication/log/PreLogUtil" for PreLogUtil
import "../../../../../../../org/allbinary/string/CommonLabels" for CommonLabels
import "../../../../../../../java/lang/System" for JSystem

