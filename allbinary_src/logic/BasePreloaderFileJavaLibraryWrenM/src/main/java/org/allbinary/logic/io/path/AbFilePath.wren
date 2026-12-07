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
// package org.allbinary.logic.io.path

import "../../../../../allbinary_java" for JObject, JException, JR, Exception
import "./AbPath" for AbPath

class AbFilePath is AbPath {
  javaClassName { "org.allbinary.logic.io.path.AbFilePath" }

  static NETWORK_SEP { AbPath.NETWORK_SEP }
  static NETWORK_SEP=(v) { AbPath.NETWORK_SEP = v }

  initZeroes_AbFilePath() {
  }
  initFields_AbFilePath() {
  }
    
    construct new(aPath) {
    initZeroes_AbFilePath()
        super(StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING)
        var pathData = AbPathData.getInstance()
        var abPathUtil = PathUtil.getInstance()
        this.schema = this.getSchema(aPath)
        this.setName(pathData.getNameFromPath(aPath))
        this.setPath(abPathUtil.adjust(this.getPathFromPath(JR.objectString(abPathUtil.removeNameFromPath(aPath)))))
    }
}

import "../../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "./AbPathData" for AbPathData
import "./PathUtil" for PathUtil

