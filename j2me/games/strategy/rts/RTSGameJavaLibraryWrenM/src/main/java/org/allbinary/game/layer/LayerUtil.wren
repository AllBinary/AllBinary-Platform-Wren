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

import "../../../../allbinary_java" for JObject, JException, JR

class LayerUtil is JObject {
    static HASHTABLE { "Hashtable: " }

  initFields_LayerUtil() {
  }

  construct new() {
    super()
    initFields_LayerUtil()
  }
    

    static toString(hashtable, x, y, z) {
        var commonSeps = CommonSeps.getInstance()
        var positionStrings = PositionStrings.getInstance()
        var stringBuffer = StringMaker.new()
        stringBuffer.append(LayerUtil.HASHTABLE)
        stringBuffer.append(StringUtil.getInstance().toString(hashtable))
        stringBuffer.append(commonSeps.SPACE)
        stringBuffer.append(positionStrings.X_LABEL)
        stringBuffer.appendint(x)
        stringBuffer.append(commonSeps.SPACE)
        stringBuffer.append(positionStrings.Y_LABEL)
        stringBuffer.appendint(y)
        stringBuffer.append(commonSeps.SPACE)
        stringBuffer.append(positionStrings.Z_LABEL)
        stringBuffer.appendint(z)
        return stringBuffer.toString()
    }
}

import "../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/math/PositionStrings" for PositionStrings
import "../../../../org/allbinary/util/ABHashtable" for ABHashtable

