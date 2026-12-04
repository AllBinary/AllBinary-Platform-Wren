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
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR
import "./PlayerOwnedRTSLayers" for PlayerOwnedRTSLayers

class AdvancedPlayerOwnedRTSLayers is PlayerOwnedRTSLayers {
  unitsList { _unitsList }
  unitsList=(value) { _unitsList = value }
  waypointsList { _waypointsList }
  waypointsList=(value) { _waypointsList = value }
  buildingList { _buildingList }
  buildingList=(value) { _buildingList = value }
  baseList { _baseList }
  baseList=(value) { _baseList = value }
  garrisonList { _garrisonList }
  garrisonList=(value) { _garrisonList = value }
  houseList { _houseList }
  houseList=(value) { _houseList = value }
  labList { _labList }
  labList=(value) { _labList = value }
  factoryList { _factoryList }
  factoryList=(value) { _factoryList = value }

  initFields_AdvancedPlayerOwnedRTSLayers() {
    _unitsList = null
    _waypointsList = null
    _buildingList = null
    _baseList = null
    _garrisonList = null
    _houseList = null
    _labList = null
    _factoryList = null
        _unitsList = BasicArrayListD.new()
        _waypointsList = BasicArrayListD.new()
        _buildingList = BasicArrayListD.new()
        _baseList = BasicArrayListD.new()
        _garrisonList = BasicArrayListD.new()
        _houseList = BasicArrayListD.new()
        _labList = BasicArrayListD.new()
        _factoryList = BasicArrayListD.new()
  }

  construct new() {
    super()
    initFields_AdvancedPlayerOwnedRTSLayers()
  }
    

    addUnit(rtsLayer) {
        _unitsList.add(rtsLayer)
        this.rtsLayerList.add(rtsLayer)
    }
    

    addWaypoint(rtsLayer) {
        _waypointsList.add(rtsLayer)
        this.rtsLayerList.add(rtsLayer)
    }
    

    addBase(rtsLayer) {
        _baseList.add(rtsLayer)
        _buildingList.add(rtsLayer)
        this.rtsLayerList.add(rtsLayer)
    }
    

    addGarrison(rtsLayer) {
        _garrisonList.add(rtsLayer)
        _buildingList.add(rtsLayer)
        this.rtsLayerList.add(rtsLayer)
    }
    

    addHouse(rtsLayer) {
        _houseList.add(rtsLayer)
        _buildingList.add(rtsLayer)
        this.rtsLayerList.add(rtsLayer)
    }
    

    addLab(rtsLayer) {
        _labList.add(rtsLayer)
        _buildingList.add(rtsLayer)
        this.rtsLayerList.add(rtsLayer)
    }
    

    addFactory(rtsLayer) {
        _factoryList.add(rtsLayer)
        _buildingList.add(rtsLayer)
        this.rtsLayerList.add(rtsLayer)
    }
    

    removeUnit(gameLayer) {
        _unitsList.remove(gameLayer)
        this.rtsLayerList.remove(gameLayer)
    }
    

    removeWaypoint(gameLayer) {
        _waypointsList.remove(gameLayer)
        this.rtsLayerList.remove(gameLayer)
    }
    

    getUnitsList() {
        return _unitsList
    }
    

    getWaypointsList() {
        return _waypointsList
    }
    

    getBaseList() {
        return _baseList
    }
    

    getGarrisonList() {
        return _garrisonList
    }
    

    getHouseList() {
        return _houseList
    }
    

    getLabList() {
        return _labList
    }
    

    getFactoryList() {
        return _factoryList
    }
    

    getTotalBuildings() {
        return JR.i32(JR.i32(JR.i32(JR.i32(_baseList.size() + _garrisonList.size()) + _houseList.size()) + _labList.size()) + _factoryList.size())
    }
    

    removeBuilding(layerInterface) {
        _buildingList.add(layerInterface)
        if (this.getBaseList().remove(layerInterface)) {
            this.rtsLayerList.remove(layerInterface)
        } else if (this.getFactoryList().remove(layerInterface)) {
            this.rtsLayerList.remove(layerInterface)
        } else if (this.getGarrisonList().remove(layerInterface)) {
            this.rtsLayerList.remove(layerInterface)
        } else if (this.getLabList().remove(layerInterface)) {
            this.rtsLayerList.remove(layerInterface)
        } else if (this.getHouseList().remove(layerInterface)) {
            this.rtsLayerList.remove(layerInterface)
        }
    }
    

    toString() {
        var stringBuffer = StringMaker.new()
        stringBuffer.append(super.toString())
        stringBuffer.append(" Bases: ")
        stringBuffer.appendint(this.getBaseList().size())
        stringBuffer.append(" Factory: ")
        stringBuffer.appendint(this.getFactoryList().size())
        stringBuffer.append(" Garrison: ")
        stringBuffer.appendint(this.getGarrisonList().size())
        stringBuffer.append(" Labs: ")
        stringBuffer.appendint(this.getLabList().size())
        stringBuffer.append(" Houses: ")
        stringBuffer.appendint(this.getHouseList().size())
        stringBuffer.append(" Waypoints: ")
        stringBuffer.appendint(this.getWaypointsList().size())
        stringBuffer.append(" Units: ")
        stringBuffer.appendint(this.getUnitsList().size())
        return stringBuffer.toString()
    }
    

    getBuildingList() {
        return _buildingList
    }
}

import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "./RTSLayer" for RTSLayer
import "./AllBinaryGameLayer" for AllBinaryGameLayer

