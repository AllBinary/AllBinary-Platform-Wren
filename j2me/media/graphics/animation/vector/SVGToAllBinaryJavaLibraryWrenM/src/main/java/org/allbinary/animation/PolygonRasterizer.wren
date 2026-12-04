// Generated Code Do Not Modify
// package org.allbinary.animation

import "../../../allbinary_java" for JObject, JException, JR

class PolygonRasterizer is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = PolygonRasterizer.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initFields_PolygonRasterizer() {
  }

  construct new() {
    super()
    initFields_PolygonRasterizer()
  }
    

    static getInstance() {
        return PolygonRasterizer.instance
    }
    

    getPixelBuffer(svgPath, pathX, pathY, pixelBuffer, width, height) {
        var pointCount = PathParser.parsePath(svgPath, pathX, pathY, pathX.count)
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < pixelBuffer.count))) break
            pixelBuffer[i] = 0xFFFFFFFF
            }
        }
        PolygonRasterizer.getInstance().fillPolygon(pathX, pathY, pointCount, pixelBuffer, width, height, 0xFFFF00FF)
        return pixelBuffer
    }
    

    fillPolygon(polyX, polyY, numPoints, buffer, width, height, colorRGB) {
        if ((numPoints < 3)) {
            return
        }
        var fixedPoint = FixedPoint.getInstance()
        var x = List.filled(numPoints, 0)
        var y = List.filled(numPoints, 0)
        var minY = height
        var maxY = 0
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < numPoints))) break
            x[i] = fixedPoint.toInt(polyX[i])
            y[i] = fixedPoint.toInt(polyY[i])
            if ((y[i] < minY)) {
                minY = y[i]
            }
            if ((y[i] > maxY)) {
                maxY = y[i]
            }
            }
        }
        if ((minY < 0)) {
            minY = 0
        }
        if ((maxY >= height)) {
            maxY = JR.i32(height - 1)
        }
        var scanlineX = List.filled(numPoints, 0)
        if (true) {
            var scanY = minY
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    scanY = JR.i32(scanY + 1)
                }
                jfirst = false
                if (!((scanY <= maxY))) break
            var intersectCount = 0
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i < numPoints))) break
                var next = ((JR.i32(i + 1)) % numPoints)
                var x1 = x[i]
                var y1 = y[i]
                var x2 = x[next]
                var y2 = y[next]
                if (((((y1 < scanY) && (y2 >= scanY))) || (((y2 < scanY) && (y1 >= scanY))))) {
                    if ((y2 != y1)) {
                        var interX = JR.i32(x1 + JR.idiv(JR.i32((JR.i32(scanY - y1)) * (JR.i32(x2 - x1))), (JR.i32(y2 - y1))))
                        scanlineX[Fn.new {
var jold = intersectCount
intersectCount = JR.i32(jold + 1)
return jold
}.call()] = interX
                    }
                }
                }
            }
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i < JR.i32(intersectCount - 1)))) break
                if (true) {
                    var j = JR.i32(i + 1)
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            j = JR.i32(j + 1)
                        }
                        jfirst = false
                        if (!((j < intersectCount))) break
                    if ((scanlineX[i] > scanlineX[j])) {
                        var temp = scanlineX[i]
                        scanlineX[i] = scanlineX[j]
                        scanlineX[j] = temp
                    }
                    }
                }
                }
            }
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 2)
                    }
                    jfirst = false
                    if (!((i < intersectCount))) break
                if ((JR.i32(i + 1) >= intersectCount)) {
                    break
                }
                var startX = scanlineX[i]
                var endX = scanlineX[JR.i32(i + 1)]
                if ((startX < 0)) {
                    startX = 0
                }
                if ((endX >= width)) {
                    endX = JR.i32(width - 1)
                }
                var rowOffset = JR.i32(scanY * width)
                if (true) {
                    var pixelX = startX
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            pixelX = JR.i32(pixelX + 1)
                        }
                        jfirst = false
                        if (!((pixelX <= endX))) break
                    buffer[JR.i32(rowOffset + pixelX)] = colorRGB
                    }
                }
                }
            }
            }
        }
    }
    

    main(args) {
        var width = 100
        var height = 100
        var pathX = List.filled(200, 0)
        var pathY = List.filled(200, 0)
        var pixelBuffer = List.filled(JR.i32(width * height), 0)
        var svgPath = "M 32.139812,81.554575 14.450128,74.294372 V 50.000034 25.705697 l 17.73231,-7.268329 C 41.935209,14.439788 49.953112,11.168898 50,11.168723 c 0.04689,-1.74e-4 8.064791,3.270238 17.817562,7.267583 l 17.73231,7.267899 V 50 74.295795 l -17.73231,7.2679 c -9.752771,3.997344 -17.789855,7.264116 -17.860188,7.259492 -0.07033,-0.0046 -8.088235,-3.275499 -17.817562,-7.268612 z"
        PolygonRasterizer.getInstance().getPixelBuffer(svgPath, pathX, pathY, pixelBuffer, width, height)
    }
}

import "./PathParser" for PathParser
import "./FixedPoint" for FixedPoint

