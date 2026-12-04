/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2007 AllBinary 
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
// package org.allbinary.game.input.resource

import "../../../../../allbinary_java" for JObject, JException, JR
import "../../../../../org/allbinary/input/motion/button/TouchButtonResource" for TouchButtonResource

class TouchButtonUpgradeResource is TouchButtonResource {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = TouchButtonUpgradeResource.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initFields_TouchButtonUpgradeResource() {
  }
    

    static getInstance() {
        return TouchButtonUpgradeResource.instance
    }
    

    construct new() {
        super("/touch_button_upgrade_64_by_64.png", "/touch_button_upgrade_hint_64_by_64.png")
    }
}


