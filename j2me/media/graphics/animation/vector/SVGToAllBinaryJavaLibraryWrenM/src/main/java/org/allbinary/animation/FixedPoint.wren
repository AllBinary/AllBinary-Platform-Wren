// Generated Code Do Not Modify
// package org.allbinary.animation

import "../../../allbinary_java" for JObject, JException, JR

class FixedPoint is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = FixedPoint.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  ONE { _ONE }
  ONE=(value) { _ONE = value }

  initFields_FixedPoint() {
    _ONE = 0
        _ONE = JR.shl(1, 16)
  }

  construct new() {
    super()
    initFields_FixedPoint()
  }
    

    static getInstance() {
        return FixedPoint.instance
    }
    

    toFixed(jp1) {
        if ((jp1 is Num)) return this.toFixed_jo1(jp1)
        return this.toFixed_jo2(jp1)
    }

    toFixed_jo1(val) {
        return JR.i32(JR.d2i(((val * 65536.0))))
    }
    

    toFixed_jo2(val) {
        return JR.i32(JR.d2i(((val * 65536.0))))
    }
    

    mul(a, b) {
        return JR.i32((JR.shr((JR.i32(a * b)), 16)))
    }
    

    div(a, b) {
        return JR.i32((JR.idiv((JR.shl((a), 16)), b)))
    }
    

    toInt(fixed) {
        return JR.shr(fixed, 16)
    }
}


