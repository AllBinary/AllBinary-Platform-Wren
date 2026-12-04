/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.layer.building

import "../../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../../org/allbinary/game/layer/SelectionHudPaintable" for SelectionHudPaintable

class BuildingInfoHudPaintable is SelectionHudPaintable {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = BuildingInfoHudPaintable.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  HEALTH { _HEALTH }
  HEALTH=(value) { _HEALTH = value }
  productivityHud { _productivityHud }
  productivityHud=(value) { _productivityHud = value }
  efficiencyHud { _efficiencyHud }
  efficiencyHud=(value) { _efficiencyHud = value }
  healthHud { _healthHud }
  healthHud=(value) { _healthHud = value }
  maxHealthHud { _maxHealthHud }
  maxHealthHud=(value) { _maxHealthHud = value }
  rtsLayer { _rtsLayer }
  rtsLayer=(value) { _rtsLayer = value }
  currentHealth { _currentHealth }
  currentHealth=(value) { _currentHealth = value }

  initFields_BuildingInfoHudPaintable() {
    _logUtil = null
    _HEALTH = null
    _productivityHud = null
    _efficiencyHud = null
    _healthHud = null
    _maxHealthHud = null
    _rtsLayer = null
    _currentHealth = 0
        _logUtil = LogUtil.getInstance()
        _HEALTH = "Health:"
        
        
        
        
        _rtsLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYER
        _currentHealth = 0
  }
    

    static getInstance() {
        return BuildingInfoHudPaintable.instance
    }
    

    construct new() {
    super()
    initFields_BuildingInfoHudPaintable()
        var numberStringHudFactory = NumberStringHudFactory.getInstance()
        var productivityHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD
        var efficiencyHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD
        var healthHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD
        var maxHealthHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD
        var jerror0 = Fiber.new {
            var basicHudFactory = BasicHudFactory.getInstance()
            var basicColor = this.getBasicColorP()
            var textX = this.textX
            var y = this.y
            productivityHud = BuildingInfoHudPaintable_BuildingNumberHud.new("Productivity:", 999, basicHudFactory, basicColor, textX, y, 1, 0, true)
            efficiencyHud = BuildingInfoHudPaintable_BuildingNumberHud.new("Efficiency:", 999, basicHudFactory, basicColor, textX, y, 2, 0, false)
            healthHud = BuildingInfoHudPaintable_BuildingNumberHud.new(_HEALTH, 99999, basicHudFactory, basicColor, textX, y, 3, 0, true)
            maxHealthHud = BuildingInfoHudPaintable_BuildingNumberHud.new("/ ", 99999, basicHudFactory, basicColor, textX, y, 3, JR.i32(JR.length(_HEALTH) + 1), false)
        }.try()
        if (jerror0 != null) {
            var e = jerror0
            var commonStrings = CommonStrings.getInstance()
            _logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e)
        }
        _productivityHud = productivityHud
        _efficiencyHud = efficiencyHud
        _healthHud = healthHud
        _maxHealthHud = maxHealthHud
    }
    

    updateMeasurement(graphics) {
        var font = graphics.getFont()
        var totalLength = (JR.length(_HEALTH) + MathUtil.getInstance().getTotalDigits(_currentHealth))
        _maxHealthHud.setX((this.textX + MyFontProcessor.defaultStringWidth(font, totalLength)))
        this.myFontProcessor = MyFontProcessor.getInstance()
    }
    

    setBasicColorP(basicColor) {
        super.setBasicColorP(basicColor)
        _productivityHud.setBasicColorP(basicColor)
        _efficiencyHud.setBasicColorP(basicColor)
        _healthHud.setBasicColorP(basicColor)
        _maxHealthHud.setBasicColorP(basicColor)
    }
    

    paint(graphics) {
        super.paint(graphics)
        this.myFontProcessor.process(graphics)
        _productivityHud.paint(graphics)
        _efficiencyHud.paint(graphics)
        _healthHud.paint(graphics)
        _maxHealthHud.paint(graphics)
        this.getAnimationInterface().paintXY(graphics, this.imageX, this.y)
    }
    

    updateSelectionInfo() {
        var buildingLayer = _rtsLayer
        this.setName(buildingLayer.getName())
        this.setAnimationInterface(buildingLayer.getVerticleBuildAnimationInterface())
        _productivityHud.set(buildingLayer.getProductivity())
        _efficiencyHud.set((buildingLayer.getEfficiency() / 100))
        _currentHealth = buildingLayer.getHealthInterface().getHealth()
        _healthHud.set(_currentHealth)
        this.myFontProcessor = this.updateMyFontProcessor
        _maxHealthHud.set(buildingLayer.getHealthInterface().getMaxHealth())
    }
    

    setRtsLayer(rtsLayer) {
        _rtsLayer = rtsLayer
    }
}

import "../../../../../javax/microedition/lcdui/Font" for Font
import "../../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../../org/allbinary/game/ag/layer/hud/basic/NumberStringHud" for NumberStringHud
import "../../../../../org/allbinary/game/ag/layer/hud/basic/NumberStringHudFactory" for NumberStringHudFactory
import "../../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../../org/allbinary/game/graphics/hud/BasicHudFactory" for BasicHudFactory
import "../../../../../org/allbinary/game/layer/NullPathFindingLayer" for NullPathFindingLayer
import "../../../../../org/allbinary/game/layer/PathFindingLayerInterface" for PathFindingLayerInterface
import "../../../../../org/allbinary/graphics/color/BasicColor" for BasicColor
import "../../../../../org/allbinary/graphics/font/MyFontProcessor" for MyFontProcessor
import "../../../../../org/allbinary/logic/math/MathUtil" for MathUtil
import "./BuildingLayer" for BuildingLayer

class BuildingInfoHudPaintable_BuildingNumberHud is NumberStringHud {
  baseTextX { _baseTextX }
  baseTextX=(value) { _baseTextX = value }
  baseY { _baseY }
  baseY=(value) { _baseY = value }
  row { _row }
  row=(value) { _row = value }
  prefixLength { _prefixLength }
  prefixLength=(value) { _prefixLength = value }
  positionBeforeMeasurement { _positionBeforeMeasurement }
  positionBeforeMeasurement=(value) { _positionBeforeMeasurement = value }

  initFields_BuildingInfoHudPaintable_BuildingNumberHud() {
    _baseTextX = 0
    _baseY = 0
    _row = 0
    _prefixLength = 0
    _positionBeforeMeasurement = false
            
            
            
            
            
  }
        

        construct new(label, maximum, basicHudFactory, basicColor, baseTextX, baseY, row, prefixLength, positionBeforeMeasurement) {
            super(label, maximum, basicHudFactory.ABSOLUTE, basicHudFactory.HORIZONTAL, 0, basicColor)
            initFields_BuildingInfoHudPaintable_BuildingNumberHud()
            _baseTextX = baseTextX
            _baseY = baseY
            _row = row
            _prefixLength = prefixLength
            _positionBeforeMeasurement = positionBeforeMeasurement
        }
        

        updateMeasurement(graphics) {
            if (!_positionBeforeMeasurement) {
                super.updateMeasurement(graphics)
            }
            var font = graphics.getFont()
            this.updateMaxWidth = (_baseTextX + (_prefixLength * font.getHeight()))
            this.updateMaxHeight = (_baseY + (_row * font.getHeight()))
            if (_positionBeforeMeasurement) {
                super.updateMeasurement(graphics)
            }
        }
}

