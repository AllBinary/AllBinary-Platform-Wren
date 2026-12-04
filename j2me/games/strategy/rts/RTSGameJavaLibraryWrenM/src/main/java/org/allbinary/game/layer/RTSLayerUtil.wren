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

import "../../../../allbinary_java" for JObject, JException, JR, Exception

class RTSLayerUtil is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = RTSLayerUtil.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  groupCommonFactory { _groupCommonFactory }
  groupCommonFactory=(value) { _groupCommonFactory = value }
  MAX_RELOAD_TIME { _MAX_RELOAD_TIME }
  MAX_RELOAD_TIME=(value) { _MAX_RELOAD_TIME = value }

  initFields_RTSLayerUtil() {
    _logUtil = null
    _groupCommonFactory = null
    _MAX_RELOAD_TIME = 0
        _logUtil = LogUtil.getInstance()
        _groupCommonFactory = GroupCommonFactory.getInstance()
        _MAX_RELOAD_TIME = JR.idiv(Integer.MAX_VALUE, 100000)
  }

  construct new() {
    super()
    initFields_RTSLayerUtil()
  }
    

    static getInstance() {
        return RTSLayerUtil.instance
    }
    

    createWeaponProperties(weaponProperties, currentLevel, lastLevel) {
        var reloadTime = weaponProperties.getReloadTime()
        if ((lastLevel > currentLevel)) {
            reloadTime = JR.i32(reloadTime + 50)
        } else if ((lastLevel < currentLevel)) {
            reloadTime = JR.i32(reloadTime - 50)
        }
        var newWeaponProperties = WeaponProperties.new(reloadTime, weaponProperties.getTargetingTime(), weaponProperties.getSpeed().getUnscaled(), ((weaponProperties.getDamage() / lastLevel) * currentLevel), weaponProperties.getDissipation())
        return newWeaponProperties
    }
    

    downgrade(rtsLayer) {
        rtsLayer.setLevel((rtsLayer.getLevel() - 1))
        var partInterfaceArray = rtsLayer.getPartInterfaceArray()
        var size = partInterfaceArray.count
        var partInterface = null
        if (true) {
            var index = size
            var jfirst = true
            while (true) {
                jfirst = false
                if (!((Fn.new {
index = JR.i32(index - 1)
return index
}.call() >= 0))) break
            partInterface = partInterfaceArray[index]
            partInterface.setWeaponProperties(this.createWeaponProperties(partInterface.getWeaponProperties(), rtsLayer.getLevel(), (rtsLayer.getLevel() + 1)))
            }
        }
        rtsLayer.select()
    }
    

    upgrade(rtsLayer) {
        rtsLayer.setLevel((rtsLayer.getLevel() + 1))
        var partInterfaceArray = rtsLayer.getPartInterfaceArray()
        var size = partInterfaceArray.count
        var partInterface = null
        if (true) {
            var index = size
            var jfirst = true
            while (true) {
                jfirst = false
                if (!((Fn.new {
index = JR.i32(index - 1)
return index
}.call() >= 0))) break
            partInterface = partInterfaceArray[index]
            partInterface.setWeaponProperties(this.createWeaponProperties(partInterface.getWeaponProperties(), rtsLayer.getLevel(), (rtsLayer.getLevel() - 1)))
            }
        }
        rtsLayer.select()
    }
    

    getCostExponential(cost) {
        return (JR.idiv((JR.i32(JR.i32(cost * cost) * cost)), (JR.i32(cost * 1000))))
    }
    

    getWeaponPropertiesCost(weaponProperties) {
        var cost = (((weaponProperties.getDamage() + weaponProperties.getRange()) + (JR.shr(((_MAX_RELOAD_TIME / weaponProperties.getReloadTime())), 1))))
        cost = this.getCostExponential(cost)
        return JR.i32(cost)
    }
    

    getCost(rtsLayer) {
        var total = 0
        var partInterfaceArray = rtsLayer.getPartInterfaceArray()
        var size = partInterfaceArray.count
        var partInterface = null
        var weaponProperties = null
        if (true) {
            var index = JR.i32(size - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            partInterface = partInterfaceArray[index]
            weaponProperties = partInterface.getWeaponProperties()
            total = JR.i32(total + this.getWeaponPropertiesCost(weaponProperties))
            }
        }
        return total
    }
    

    getDowngradeCost(rtsLayer) {
        var partInterfaceArray = rtsLayer.getPartInterfaceArray()
        var size = partInterfaceArray.count
        var downgradeCost = 0
        var partInterface = null
        var weaponProperties = null
        var downgradeWeaponCost = 0
        var currentWeaponCost = 0
        if (true) {
            var index = JR.i32(size - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            partInterface = partInterfaceArray[index]
            weaponProperties = partInterface.getWeaponProperties()
            downgradeWeaponCost = this.getWeaponPropertiesCost(this.createWeaponProperties(weaponProperties, (rtsLayer.getLevel() - 1), rtsLayer.getLevel()))
            currentWeaponCost = this.getWeaponPropertiesCost(weaponProperties)
            downgradeCost = JR.i32(downgradeCost + (JR.i32(currentWeaponCost - downgradeWeaponCost)))
            }
        }
        downgradeCost = JR.idiv(JR.i32(downgradeCost * 9), 10)
        _logUtil.putF(StringMaker.new().append("Total Cost: ").appendint(downgradeCost).toString(), this, "getDowngradeCost")
        return downgradeCost
    }
    

    getUpgradeCost(rtsLayer) {
        var upgradeCost = 0
        var partInterfaceArray = rtsLayer.getPartInterfaceArray()
        var size = partInterfaceArray.count
        var partInterface = null
        var weaponProperties = null
        var upgradedWeaponCost = 0
        var currentWeaponCost = 0
        if (true) {
            var index = JR.i32(size - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            partInterface = partInterfaceArray[index]
            weaponProperties = partInterface.getWeaponProperties()
            upgradedWeaponCost = this.getWeaponPropertiesCost(this.createWeaponProperties(weaponProperties, (rtsLayer.getLevel() + 1), rtsLayer.getLevel()))
            currentWeaponCost = this.getWeaponPropertiesCost(weaponProperties)
            upgradeCost = JR.i32(upgradeCost + (JR.i32(upgradedWeaponCost - currentWeaponCost)))
            }
        }
        _logUtil.putF(StringMaker.new().append("Total Cost: ").appendint(upgradeCost).toString(), this, "getUpgradeCost")
        return upgradeCost
    }
    

    destroyAndClear(list) {
        var rtsLayer = null
        if (true) {
            var index = JR.i32(list.size() - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            rtsLayer = list.get(index)
            rtsLayer.setDestroyed(true)
            }
        }
        list.clear()
    }
    

    createFakeRTSLayerHashtable(baseRaceTrackGeographicMap) {
        var hashtable = StdUtil.getInstance().createHashtable()
        var layerManager = FakeLayerManager.new(GameInfo.NONE)
        layerManager.setGeographicMapInterface([baseRaceTrackGeographicMap])
        hashtable.put(AllBinaryGameLayerManager.ID, layerManager)
        hashtable.put(DirectionFactory.getInstance().NAME, DirectionFactory.getInstance().LEFT)
        hashtable.put(_groupCommonFactory.ID, BasicGroupFactory.getInstance().NONE_ARRAY)
        return hashtable
    }
}

import "../../../../org/allbinary/game/identification/GroupCommonFactory" for GroupCommonFactory
import "../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/direction/DirectionFactory" for DirectionFactory
import "../../../../org/allbinary/game/GameInfo" for GameInfo
import "../../../../org/allbinary/game/combat/weapon/WeaponProperties" for WeaponProperties
import "../../../../org/allbinary/game/identification/BasicGroupFactory" for BasicGroupFactory
import "../../../../org/allbinary/game/part/PartInterface" for PartInterface
import "../../../../org/allbinary/game/part/weapon/BasicWeaponPart" for BasicWeaponPart
import "../../../../org/allbinary/logic/StdUtil" for StdUtil
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../org/allbinary/media/graphics/geography/map/racetrack/BaseRaceTrackGeographicMap" for BaseRaceTrackGeographicMap
import "../../../../org/allbinary/util/ABHashtable" for ABHashtable
import "../../../../java/lang/Integer" for Integer
import "./RTSLayer" for RTSLayer
import "./FakeLayerManager" for FakeLayerManager
import "./AllBinaryGameLayerManager" for AllBinaryGameLayerManager

