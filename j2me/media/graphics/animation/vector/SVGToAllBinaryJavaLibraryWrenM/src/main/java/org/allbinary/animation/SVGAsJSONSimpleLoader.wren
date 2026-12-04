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
// package org.allbinary.animation

import "../../../allbinary_java" for JObject, JException, JR, Exception, IllegalArgumentException

class SVGAsJSONSimpleLoader is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = SVGAsJSONSimpleLoader.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  graphicsStrings { _graphicsStrings }
  graphicsStrings=(value) { _graphicsStrings = value }
  shapeTypeFactory { _shapeTypeFactory }
  shapeTypeFactory=(value) { _shapeTypeFactory = value }
  KEY_SVG { _KEY_SVG }
  KEY_SVG=(value) { _KEY_SVG = value }
  KEY_X1 { _KEY_X1 }
  KEY_X1=(value) { _KEY_X1 = value }
  KEY_Y1 { _KEY_Y1 }
  KEY_Y1=(value) { _KEY_Y1 = value }
  KEY_X2 { _KEY_X2 }
  KEY_X2=(value) { _KEY_X2 = value }
  KEY_Y2 { _KEY_Y2 }
  KEY_Y2=(value) { _KEY_Y2 = value }
  KEY_CX { _KEY_CX }
  KEY_CX=(value) { _KEY_CX = value }
  KEY_CY { _KEY_CY }
  KEY_CY=(value) { _KEY_CY = value }
  KEY_R { _KEY_R }
  KEY_R=(value) { _KEY_R = value }
  KEY_X { _KEY_X }
  KEY_X=(value) { _KEY_X = value }
  KEY_Y { _KEY_Y }
  KEY_Y=(value) { _KEY_Y = value }
  ERROR_PARSE_SVG_JSON { _ERROR_PARSE_SVG_JSON }
  ERROR_PARSE_SVG_JSON=(value) { _ERROR_PARSE_SVG_JSON = value }
  ERROR_MISSING_KEY_PREFIX { _ERROR_MISSING_KEY_PREFIX }
  ERROR_MISSING_KEY_PREFIX=(value) { _ERROR_MISSING_KEY_PREFIX = value }
  ERROR_INVALID_NUMBER_PREFIX { _ERROR_INVALID_NUMBER_PREFIX }
  ERROR_INVALID_NUMBER_PREFIX=(value) { _ERROR_INVALID_NUMBER_PREFIX = value }
  ERROR_EXPECTED_OBJECT_PREFIX { _ERROR_EXPECTED_OBJECT_PREFIX }
  ERROR_EXPECTED_OBJECT_PREFIX=(value) { _ERROR_EXPECTED_OBJECT_PREFIX = value }
  EMPTY_POINTS { _EMPTY_POINTS }
  EMPTY_POINTS=(value) { _EMPTY_POINTS = value }
  SHAPE_SEPARATOR { _SHAPE_SEPARATOR }
  SHAPE_SEPARATOR=(value) { _SHAPE_SEPARATOR = value }
  CIRCLE_SEGMENTS { _CIRCLE_SEGMENTS }
  CIRCLE_SEGMENTS=(value) { _CIRCLE_SEGMENTS = value }

  initFields_SVGAsJSONSimpleLoader() {
    _graphicsStrings = null
    _shapeTypeFactory = null
    _KEY_SVG = null
    _KEY_X1 = null
    _KEY_Y1 = null
    _KEY_X2 = null
    _KEY_Y2 = null
    _KEY_CX = null
    _KEY_CY = null
    _KEY_R = null
    _KEY_X = null
    _KEY_Y = null
    _ERROR_PARSE_SVG_JSON = null
    _ERROR_MISSING_KEY_PREFIX = null
    _ERROR_INVALID_NUMBER_PREFIX = null
    _ERROR_EXPECTED_OBJECT_PREFIX = null
    _EMPTY_POINTS = null
    _SHAPE_SEPARATOR = null
    _CIRCLE_SEGMENTS = 0
        _graphicsStrings = GraphicsStrings.getInstance()
        _shapeTypeFactory = ShapeTypeFactory.getInstance()
        _KEY_SVG = "svg"
        _KEY_X1 = "x1"
        _KEY_Y1 = "y1"
        _KEY_X2 = "x2"
        _KEY_Y2 = "y2"
        _KEY_CX = "cx"
        _KEY_CY = "cy"
        _KEY_R = "r"
        _KEY_X = PositionStrings.getInstance().X
        _KEY_Y = PositionStrings.getInstance().Y
        _ERROR_PARSE_SVG_JSON = "Unable to parse SVG JSON"
        _ERROR_MISSING_KEY_PREFIX = "Missing key: "
        _ERROR_INVALID_NUMBER_PREFIX = "Invalid number for key: "
        _ERROR_EXPECTED_OBJECT_PREFIX = "Expected object for: "
        _EMPTY_POINTS = PrimitiveIntUtil.getTwoDimensionalArrayInstance()
        _SHAPE_SEPARATOR = [1000, 1000]
        _CIRCLE_SEGMENTS = 16
  }

  construct new() {
    super()
    initFields_SVGAsJSONSimpleLoader()
  }
    

    static getInstance() {
        return SVGAsJSONSimpleLoader.instance
    }
    

    load(svgAsJson) {
        if ((svgAsJson == null)) {
            return _EMPTY_POINTS
        }
        var jerror0 = Fiber.new {
            var root = JSONObject.new(svgAsJson)
            var svgValue = root.opt(_KEY_SVG)
            var svg = ((svgValue == null) ? root : this.asObject(svgValue, _KEY_SVG))
            var pointVector = BasicArrayListD.new()
            var objectArray = svg.keysAsArray()
            var size = objectArray.count
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index < size))) break
                var key = objectArray[index]
                var value = svg.opt(key)
                if (_shapeTypeFactory.KEY_LINE.equals(key)) {
                    this.addShapes(pointVector, value, _shapeTypeFactory.LINE)
                } else if (_shapeTypeFactory.equals(key)) {
                    this.addShapes(pointVector, value, _shapeTypeFactory.CIRCLE)
                } else if ((_shapeTypeFactory.KEY_RECT.equals(key) || _shapeTypeFactory.KEY_RECTANGLE.equals(key))) {
                    this.addShapes(pointVector, value, _shapeTypeFactory.RECTANGLE)
                }
                }
            }
            return this.toPoints(pointVector)
        }.try()
        if (jerror0 != null) {
            var e = jerror0
            Fiber.abort(JR.exception("IllegalArgumentException", _ERROR_PARSE_SVG_JSON, e))
        }
    }
    

    addShapes(pointVector, value, shapeType) {
        if ((value is JSONArray)) {
            var array = value
            var size = array.length()
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index < size))) break
                this.addShape(pointVector, array.opt(index), shapeType)
                }
            }
        } else {
            this.addShape(pointVector, value, shapeType)
        }
    }
    

    addShape(pointVector, value, shapeType) {
        var shape = this.asObject(value, shapeType.getName())
        if ((shapeType == _shapeTypeFactory.LINE)) {
            this.addLine(pointVector, shape)
        } else if ((shapeType == _shapeTypeFactory.CIRCLE)) {
            this.addCircle(pointVector, shape)
        } else {
            this.addRectangle(pointVector, shape)
        }
    }
    

    addLine(pointVector, line) {
        this.addPoint(pointVector, this.readInt(line, _KEY_X1), this.readInt(line, _KEY_Y1))
        this.addPoint(pointVector, this.readInt(line, _KEY_X2), this.readInt(line, _KEY_Y2))
        this.addSeparator(pointVector)
    }
    

    addCircle(pointVector, circle) {
        var cx = this.readInt(circle, _KEY_CX)
        var cy = this.readInt(circle, _KEY_CY)
        var radius = this.readInt(circle, _KEY_R)
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index <= _CIRCLE_SEGMENTS))) break
            var angle = ((((Math.PI * 2.0) * index)) / _CIRCLE_SEGMENTS)
            var x = JR.i32(((cx + (((angle).cos * radius)))).round)
            var y = JR.i32(((cy + (((angle).sin * radius)))).round)
            this.addPoint(pointVector, x, y)
            }
        }
        this.addSeparator(pointVector)
    }
    

    addRectangle(pointVector, rectangle) {
        var x = this.readInt(rectangle, _KEY_X, 0)
        var y = this.readInt(rectangle, _KEY_Y, 0)
        var width = this.readInt(rectangle, _graphicsStrings.WIDTH)
        var height = this.readInt(rectangle, _graphicsStrings.HEIGHT)
        this.addPoint(pointVector, x, y)
        this.addPoint(pointVector, JR.i32(x + width), y)
        this.addPoint(pointVector, JR.i32(x + width), JR.i32(y + height))
        this.addPoint(pointVector, x, JR.i32(y + height))
        this.addPoint(pointVector, x, y)
        this.addSeparator(pointVector)
    }
    

    addPoint(pointVector, x, y) {
        pointVector.add([x, y])
    }
    

    addSeparator(pointVector) {
        pointVector.add([_SHAPE_SEPARATOR[0], _SHAPE_SEPARATOR[1]])
    }
    

    readInt(anyType, key) {
        var value = anyType.get(key)
        if ((value == null)) {
            Fiber.abort(JR.exception("IllegalArgumentException", _ERROR_MISSING_KEY_PREFIX + key))
        }
        return this.toInt(value, key)
    }
    

    readInt(anyType, key, defaultValue) {
        var jerror1 = Fiber.new {
            if (anyType.has(key)) {
                var value = anyType.get(key)
                return this.toInt(value, key)
            }
        }.try()
        if (jerror1 != null) {
            var e = jerror1
            e.printStackTrace()
        }
        return defaultValue
    }
    

    toInt(value, key) {
        if ((value is Num)) {
            return JR.i32(((value).doubleValue()).round)
        }
        if ((value is String)) {
            return JR.i32((Num.fromString(value)).round)
        }
        Fiber.abort(JR.exception("IllegalArgumentException", _ERROR_INVALID_NUMBER_PREFIX + key))
    }
    

    asObject(value, name) {
        if ((value is JSONObject)) {
            return value
        }
        Fiber.abort(JR.exception("IllegalArgumentException", _ERROR_EXPECTED_OBJECT_PREFIX + name))
    }
    

    toPoints(pointVector) {
        if ((pointVector.size() == 0)) {
            return _EMPTY_POINTS
        }
        var points = JR.listOf(pointVector.size(), Fn.new { List.filled(2, 0) })
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < pointVector.size()))) break
            var point = pointVector.get(index)
            points[index] = point
            }
        }
        return points
    }
    

    static main(args) {
        var svgAsJson = "{\"svg\": {\n" + "    \"rect\": {\n" + "        \"width\": 20,\n" + "        \"fill\": \"#008c00\",\n" + "        \"height\": 20\n" + "    },\n" + "    \"xmlns\": \"http://www.w3.org/2000/svg\",\n" + "    \"width\": 20,\n" + "    \"height\": 20\n" + "}}\n"
        var points = SVGAsJSONSimpleLoader.getInstance().load(svgAsJson)
        var stringBuilder = StringMaker.new()
        var size = points.count
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            var size2 = points[index].count
            if (true) {
                var index2 = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index2 = JR.i32(index2 + 1)
                    }
                    jfirst = false
                    if (!((index2 < size2))) break
                stringBuilder.appendint(JR.i32(points[index][index2]))
                stringBuilder.append(CommonSeps.getInstance().COMMA)
                }
            }
            }
        }
        System.print(stringBuilder.toString())
    }
}

import "../../../org/allbinary/graphics/GraphicsStrings" for GraphicsStrings
import "../../../org/allbinary/logic/math/PrimitiveIntUtil" for PrimitiveIntUtil
import "../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../org/allbinary/math/PositionStrings" for PositionStrings
import "../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../org/json/me/JSONArray" for JSONArray
import "../../../org/json/me/JSONException" for JSONException
import "../../../org/json/me/JSONObject" for JSONObject
import "../../../java/lang/System" for JSystem
import "../../../java/lang/Double" for Double
import "../../../java/lang/Math" for Math
import "./ShapeTypeFactory" for ShapeTypeFactory
import "./ShapeType" for ShapeType

