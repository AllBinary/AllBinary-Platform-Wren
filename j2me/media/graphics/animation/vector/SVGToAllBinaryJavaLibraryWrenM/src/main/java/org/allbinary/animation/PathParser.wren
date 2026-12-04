// Generated Code Do Not Modify
// package org.allbinary.animation

import "../../../allbinary_java" for JObject, JException, JR

class PathParser is JObject {

  initFields_PathParser() {
  }

  construct new() {
    super()
    initFields_PathParser()
  }
    

    static tokenize(d) {
        var tokens = BasicArrayListD.new()
        var sb = StringBuffer.new()
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < JR.length(d)))) break
            var c = JR.charAt(d, i)
            if ((((((c == " ".bytes[0]) || (c == ",".bytes[0])) || (c == "\t".bytes[0])) || (c == "\n".bytes[0])) || (c == "\r".bytes[0]))) {
                if ((sb.length() > 0)) {
                    tokens.add(sb.toString())
                    sb.setLength(0)
                }
            } else if (((((((((((c == "M".bytes[0]) || (c == "m".bytes[0])) || (c == "L".bytes[0])) || (c == "l".bytes[0])) || (c == "V".bytes[0])) || (c == "v".bytes[0])) || (c == "C".bytes[0])) || (c == "c".bytes[0])) || (c == "Z".bytes[0])) || (c == "z".bytes[0]))) {
                if ((sb.length() > 0)) {
                    tokens.add(sb.toString())
                    sb.setLength(0)
                }
                tokens.add(JR.chr(c))
            } else {
                sb.append(c)
            }
            }
        }
        if ((sb.length() > 0)) {
            tokens.add(sb.toString())
        }
        var res = List.filled(tokens.size(), null)
        tokens.toArrayType(res)
        return res
    }
    

    static parsePath(d, outX, outY, maxPoints) {
        var tokens = PathParser.tokenize(d)
        var count = [0]
        var fixedPoint = FixedPoint.getInstance()
        var curX = 0
        var curY = 0
        var startX = 0
        var startY = 0
        var idx = 0
        while ((idx < tokens.count)) {
            var tok = tokens[Fn.new {
var jold = idx
idx = JR.i32(jold + 1)
return jold
}.call()]
            var cmd = JR.charAt(tok, 0)
            if (((cmd == "M".bytes[0]) || (cmd == "m".bytes[0]))) {
                var x = fixedPoint.toFixed(Num.fromString(tokens[Fn.new {
var jold = idx
idx = JR.i32(jold + 1)
return jold
}.call()]))
                var y = fixedPoint.toFixed(Num.fromString(tokens[Fn.new {
var jold = idx
idx = JR.i32(jold + 1)
return jold
}.call()]))
                if ((cmd == "m".bytes[0])) {
                    x = JR.i32(x + curX)
                    y = JR.i32(y + curY)
                }
                curX = x
                curY = y
                startX = x
                startY = y
                outX[count[0]] = curX
                outY[count[0]] = curY
                count[0] = JR.i32(count[0] + 1)
            } else if (((cmd == "L".bytes[0]) || (cmd == "l".bytes[0]))) {
                var x = fixedPoint.toFixed(Num.fromString(tokens[Fn.new {
var jold = idx
idx = JR.i32(jold + 1)
return jold
}.call()]))
                var y = fixedPoint.toFixed(Num.fromString(tokens[Fn.new {
var jold = idx
idx = JR.i32(jold + 1)
return jold
}.call()]))
                if ((cmd == "l".bytes[0])) {
                    x = JR.i32(x + curX)
                    y = JR.i32(y + curY)
                }
                curX = x
                curY = y
                outX[count[0]] = curX
                outY[count[0]] = curY
                count[0] = JR.i32(count[0] + 1)
            } else if (((cmd == "V".bytes[0]) || (cmd == "v".bytes[0]))) {
                var y = fixedPoint.toFixed(Num.fromString(tokens[Fn.new {
var jold = idx
idx = JR.i32(jold + 1)
return jold
}.call()]))
                if ((cmd == "v".bytes[0])) {
                    y = JR.i32(y + curY)
                }
                curY = y
                outX[count[0]] = curX
                outY[count[0]] = curY
                count[0] = JR.i32(count[0] + 1)
            } else if (((cmd == "C".bytes[0]) || (cmd == "c".bytes[0]))) {
                var x1 = fixedPoint.toFixed(Num.fromString(tokens[Fn.new {
var jold = idx
idx = JR.i32(jold + 1)
return jold
}.call()]))
                var y1 = fixedPoint.toFixed(Num.fromString(tokens[Fn.new {
var jold = idx
idx = JR.i32(jold + 1)
return jold
}.call()]))
                var x2 = fixedPoint.toFixed(Num.fromString(tokens[Fn.new {
var jold = idx
idx = JR.i32(jold + 1)
return jold
}.call()]))
                var y2 = fixedPoint.toFixed(Num.fromString(tokens[Fn.new {
var jold = idx
idx = JR.i32(jold + 1)
return jold
}.call()]))
                var x3 = fixedPoint.toFixed(Num.fromString(tokens[Fn.new {
var jold = idx
idx = JR.i32(jold + 1)
return jold
}.call()]))
                var y3 = fixedPoint.toFixed(Num.fromString(tokens[Fn.new {
var jold = idx
idx = JR.i32(jold + 1)
return jold
}.call()]))
                if ((cmd == "c".bytes[0])) {
                    x1 = JR.i32(x1 + curX)
                    y1 = JR.i32(y1 + curY)
                    x2 = JR.i32(x2 + curX)
                    y2 = JR.i32(y2 + curY)
                    x3 = JR.i32(x3 + curX)
                    y3 = JR.i32(y3 + curY)
                }
                PGUtil.getInstance().flattenCubicBezier(curX, curY, x1, y1, x2, y2, x3, y3, outX, outY, count, maxPoints)
                curX = x3
                curY = y3
            } else if (((cmd == "Z".bytes[0]) || (cmd == "z".bytes[0]))) {
                curX = startX
                curY = startY
                outX[count[0]] = curX
                outY[count[0]] = curY
                count[0] = JR.i32(count[0] + 1)
            }
            while (((idx < tokens.count) && !PathParser.isCommand(tokens[idx]))) {
                if (((((cmd == "M".bytes[0]) || (cmd == "m".bytes[0])) || (cmd == "L".bytes[0])) || (cmd == "l".bytes[0]))) {
                    var x = fixedPoint.toFixed(Num.fromString(tokens[Fn.new {
var jold = idx
idx = JR.i32(jold + 1)
return jold
}.call()]))
                    var y = fixedPoint.toFixed(Num.fromString(tokens[Fn.new {
var jold = idx
idx = JR.i32(jold + 1)
return jold
}.call()]))
                    if (((cmd == "m".bytes[0]) || (cmd == "l".bytes[0]))) {
                        x = JR.i32(x + curX)
                        y = JR.i32(y + curY)
                    }
                    curX = x
                    curY = y
                    outX[count[0]] = curX
                    outY[count[0]] = curY
                    count[0] = JR.i32(count[0] + 1)
                } else if (((cmd == "V".bytes[0]) || (cmd == "v".bytes[0]))) {
                    var y = fixedPoint.toFixed(Num.fromString(tokens[Fn.new {
var jold = idx
idx = JR.i32(jold + 1)
return jold
}.call()]))
                    if ((cmd == "v".bytes[0])) {
                        y = JR.i32(y + curY)
                    }
                    curY = y
                    outX[count[0]] = curX
                    outY[count[0]] = curY
                    count[0] = JR.i32(count[0] + 1)
                }
            }
        }
        return count[0]
    }
    

    static isCommand(tok) {
        var c = JR.charAt(tok, 0)
        return (JR.indexOf("MmLlVvCcZz", c) >= 0)
    }
}

import "../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../java/lang/Double" for Double
import "../../../java/lang/StringBuffer" for StringBuffer
import "./FixedPoint" for FixedPoint
import "./PGUtil" for PGUtil

