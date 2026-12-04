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
// package org.allbinary.game.input

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../org/allbinary/game/layer/AllBinaryGameLayer" for AllBinaryGameLayer

class TestingInputSingleton is AllBinaryGameLayer {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = TestingInputSingleton.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  inputProcessorArray { _inputProcessorArray }
  inputProcessorArray=(value) { _inputProcessorArray = value }
  testInputPaintable { _testInputPaintable }
  testInputPaintable=(value) { _testInputPaintable = value }

  initFields_TestingInputSingleton() {
    _inputProcessorArray = null
    _testInputPaintable = null
        _inputProcessorArray = List.filled(InputFactory.getInstance().MAX, null)
        _testInputPaintable = NullPaintable.getInstance()
  }
    

    static getInstance() {
        return TestingInputSingleton.instance
    }
    

    construct new() {
        super(StringUtil.getInstance().EMPTY_STRING, RectangleFactory.SINGLETON, ViewPosition.getInstanceD())
        initFields_TestingInputSingleton()
        GameInputProcessorUtil.init(_inputProcessorArray)
    }
    

    initInputProcessors() {
    }
    

    initInputProcessorsForTestInput(aTestInputInterface) {
        var testInputInterface = aTestInputInterface
        _testInputPaintable = testInputInterface
        _inputProcessorArray[Canvas.UP] = TestingInputSingleton_TestingInputSingle82x7fa0e0c5estInput_1.new(testInputInterface)
        _inputProcessorArray[Canvas.DOWN] = TestingInputSingleton_TestingInputSingle82x7fa0e0c6estInput_2.new(testInputInterface)
        _inputProcessorArray[Canvas.LEFT] = TestingInputSingleton_TestingInputSingle82x7fa0e0c7estInput_3.new(testInputInterface)
        _inputProcessorArray[Canvas.RIGHT] = TestingInputSingleton_TestingInputSingle82x7fa0e0c8estInput_4.new(testInputInterface)
        _inputProcessorArray[Canvas.KEY_NUM7] = TestingInputSingleton_TestingInputSingle82x7fa0e0c9estInput_5.new(testInputInterface)
        _inputProcessorArray[Canvas.KEY_NUM9] = TestingInputSingleton_TestingInputSingle82x7fa0e0caestInput_6.new(testInputInterface)
        GameInputProcessorUtil.init(_inputProcessorArray)
    }
    

    processInputList(allbinaryLayerManager, list) {
        var key = 0
        var gameKeyEvent = null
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
            gameKeyEvent = (list.objectArray[index])
            key = gameKeyEvent.getKey()
            _inputProcessorArray[key].processEvent(allbinaryLayerManager, GameKeyEvent.NONE)
            }
        }
    }
    

    processInput(allbinaryLayerManager) {
        this.processInputList(allbinaryLayerManager, this.getGameKeyEventList())
        this.getGameKeyEventList().clear()
    }
    

    paint(graphics) {
        _testInputPaintable.paint(graphics)
    }
    

    implmentsGameInputInterface() {
        return true
    }
}

import "../../../../javax/microedition/lcdui/Canvas" for Canvas
import "../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../org/allbinary/game/input/event/GameKeyEvent" for GameKeyEvent
import "../../../../org/allbinary/graphics/RectangleFactory" for RectangleFactory
import "../../../../org/allbinary/graphics/paint/NullPaintable" for NullPaintable
import "../../../../org/allbinary/graphics/paint/PaintableInterface" for PaintableInterface
import "../../../../org/allbinary/layer/AllBinaryLayerManager" for AllBinaryLayerManager
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../org/allbinary/view/ViewPosition" for ViewPosition
import "./GameInputInterface" for GameInputInterface
import "./GameInputProcessor" for GameInputProcessor
import "./InputFactory" for InputFactory
import "./GameInputProcessorUtil" for GameInputProcessorUtil
import "./TestInputInterface" for TestInputInterface

class TestingInputSingleton_TestingInputSingle82x7fa0e0c5estInput_1 is GameInputProcessor {
  testInputInterface { _testInputInterface }
  testInputInterface=(value) { _testInputInterface = value }

  initFields_TestingInputSingleton_TestingInputSingle61estInput_1() {
    _testInputInterface = null
            
  }
        

        construct new(testInputInterface) {
            super()
            initFields_TestingInputSingleton_TestingInputSingle61estInput_1()
            _testInputInterface = testInputInterface
        }
        

        processEvent(allbinaryLayerManager, gameKeyEvent) {
            _testInputInterface.up()
        }
}

class TestingInputSingleton_TestingInputSingle82x7fa0e0c6estInput_2 is GameInputProcessor {
  testInputInterface { _testInputInterface }
  testInputInterface=(value) { _testInputInterface = value }

  initFields_TestingInputSingleton_TestingInputSingle61estInput_2() {
    _testInputInterface = null
            
  }
        

        construct new(testInputInterface) {
            super()
            initFields_TestingInputSingleton_TestingInputSingle61estInput_2()
            _testInputInterface = testInputInterface
        }
        

        processEvent(allbinaryLayerManager, gameKeyEvent) {
            _testInputInterface.down()
        }
}

class TestingInputSingleton_TestingInputSingle82x7fa0e0c7estInput_3 is GameInputProcessor {
  testInputInterface { _testInputInterface }
  testInputInterface=(value) { _testInputInterface = value }

  initFields_TestingInputSingleton_TestingInputSingle61estInput_3() {
    _testInputInterface = null
            
  }
        

        construct new(testInputInterface) {
            super()
            initFields_TestingInputSingleton_TestingInputSingle61estInput_3()
            _testInputInterface = testInputInterface
        }
        

        processEvent(allbinaryLayerManager, gameKeyEvent) {
            _testInputInterface.left()
        }
}

class TestingInputSingleton_TestingInputSingle82x7fa0e0c8estInput_4 is GameInputProcessor {
  testInputInterface { _testInputInterface }
  testInputInterface=(value) { _testInputInterface = value }

  initFields_TestingInputSingleton_TestingInputSingle61estInput_4() {
    _testInputInterface = null
            
  }
        

        construct new(testInputInterface) {
            super()
            initFields_TestingInputSingleton_TestingInputSingle61estInput_4()
            _testInputInterface = testInputInterface
        }
        

        processEvent(allbinaryLayerManager, gameKeyEvent) {
            _testInputInterface.right()
        }
}

class TestingInputSingleton_TestingInputSingle82x7fa0e0c9estInput_5 is GameInputProcessor {
  testInputInterface { _testInputInterface }
  testInputInterface=(value) { _testInputInterface = value }

  initFields_TestingInputSingleton_TestingInputSingle61estInput_5() {
    _testInputInterface = null
            
  }
        

        construct new(testInputInterface) {
            super()
            initFields_TestingInputSingleton_TestingInputSingle61estInput_5()
            _testInputInterface = testInputInterface
        }
        

        processEvent(allbinaryLayerManager, gameKeyEvent) {
            _testInputInterface.strafeLeft()
        }
}

class TestingInputSingleton_TestingInputSingle82x7fa0e0caestInput_6 is GameInputProcessor {
  testInputInterface { _testInputInterface }
  testInputInterface=(value) { _testInputInterface = value }

  initFields_TestingInputSingleton_TestingInputSingle61estInput_6() {
    _testInputInterface = null
            
  }
        

        construct new(testInputInterface) {
            super()
            initFields_TestingInputSingleton_TestingInputSingle61estInput_6()
            _testInputInterface = testInputInterface
        }
        

        processEvent(allbinaryLayerManager, gameKeyEvent) {
            _testInputInterface.strafeRight()
        }
}

