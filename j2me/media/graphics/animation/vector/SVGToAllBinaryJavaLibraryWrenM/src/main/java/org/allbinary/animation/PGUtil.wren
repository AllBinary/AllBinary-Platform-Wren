// Generated Code Do Not Modify
// package org.allbinary.animation

import "../../../allbinary_java" for JObject, JException, JR

class PGUtil is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = PGUtil.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initFields_PGUtil() {
  }

  construct new() {
    super()
    initFields_PGUtil()
  }
    

    static getInstance() {
        return PGUtil.instance
    }
    

    flattenCubicBezier(x0, y0, x1, y1, x2, y2, x3, y3, outX, outY, count, maxPoints) {
        var fixedPoint = FixedPoint.getInstance()
        var steps = 10
        if (true) {
            var i = 1
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i <= steps))) break
            var t = fixedPoint.div(fixedPoint.toFixed(i), fixedPoint.toFixed(steps))
            var mt = (fixedPoint.ONE - t)
            var mt3 = fixedPoint.mul(fixedPoint.mul(mt, mt), mt)
            var mt2t3 = (3 * fixedPoint.mul(fixedPoint.mul(mt, mt), t))
            var mtt23 = (3 * fixedPoint.mul(fixedPoint.mul(mt, t), t))
            var t3 = fixedPoint.mul(fixedPoint.mul(t, t), t)
            var x = (((fixedPoint.mul(mt3, x0) + fixedPoint.mul(mt2t3, x1)) + fixedPoint.mul(mtt23, x2)) + fixedPoint.mul(t3, x3))
            var y = (((fixedPoint.mul(mt3, y0) + fixedPoint.mul(mt2t3, y1)) + fixedPoint.mul(mtt23, y2)) + fixedPoint.mul(t3, y3))
            if ((count[0] < maxPoints)) {
                outX[count[0]] = x
                outY[count[0]] = y
                count[0] = JR.i32(count[0] + 1)
            }
            }
        }
    }
}

import "./FixedPoint" for FixedPoint

