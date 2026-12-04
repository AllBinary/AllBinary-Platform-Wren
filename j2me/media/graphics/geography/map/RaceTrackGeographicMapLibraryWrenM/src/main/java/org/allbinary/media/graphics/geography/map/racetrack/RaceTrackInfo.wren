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
// package org.allbinary.media.graphics.geography.map.racetrack

import "../../../../../../../allbinary_java" for JObject, JException, JR

class RaceTrackInfo is JObject {
  id { _id }
  id=(value) { _id = value }
  name { _name }
  name=(value) { _name = value }
  raceTrackFrictionProperties { _raceTrackFrictionProperties }
  raceTrackFrictionProperties=(value) { _raceTrackFrictionProperties = value }
  foregroundBasicColor { _foregroundBasicColor }
  foregroundBasicColor=(value) { _foregroundBasicColor = value }
  backgroundBasicColor { _backgroundBasicColor }
  backgroundBasicColor=(value) { _backgroundBasicColor = value }
  qualifyTime { _qualifyTime }
  qualifyTime=(value) { _qualifyTime = value }
  worstContinuePosition { _worstContinuePosition }
  worstContinuePosition=(value) { _worstContinuePosition = value }
  totalLaps { _totalLaps }
  totalLaps=(value) { _totalLaps = value }

  initFields_RaceTrackInfo() {
    _id = null
    _name = null
    _raceTrackFrictionProperties = null
    _foregroundBasicColor = null
    _backgroundBasicColor = null
    _qualifyTime = 0
    _worstContinuePosition = 0
    _totalLaps = 0
        
        
        
        
        
        
        
        
  }
    

    construct new(id, name, raceTrackFrictionProperties, foregroundBasicColor, backgroundBasicColor, qualifyTime, worstContinuePosition, totalLaps) {
    super()
    initFields_RaceTrackInfo()
        _id = id
        _name = name
        _raceTrackFrictionProperties = raceTrackFrictionProperties
        _backgroundBasicColor = backgroundBasicColor
        _foregroundBasicColor = foregroundBasicColor
        _qualifyTime = qualifyTime
        _worstContinuePosition = worstContinuePosition
        _totalLaps = totalLaps
    }
    

    getId() {
        return _id
    }
    

    setId(id) {
        _id = id
    }
    

    getName() {
        return _name
    }
    

    setName(name) {
        _name = name
    }
    

    getQualifyTime() {
        return _qualifyTime
    }
    

    setQualifyTime(qualifyTime) {
        _qualifyTime = qualifyTime
    }
    

    getWorstContinuePosition() {
        return _worstContinuePosition
    }
    

    setWorstContinuePosition(worstContinuePosition) {
        _worstContinuePosition = worstContinuePosition
    }
    

    getTotalLaps() {
        return _totalLaps
    }
    

    setTotalLaps(totalLaps) {
        _totalLaps = totalLaps
    }
    

    getForegroundBasicColor() {
        return _foregroundBasicColor
    }
    

    setForegroundBasicColor(foregroundBasicColor) {
        _foregroundBasicColor = foregroundBasicColor
    }
    

    getBackgroundBasicColor() {
        return _backgroundBasicColor
    }
    

    setBackgroundBasicColor(backgroundBasicColor) {
        _backgroundBasicColor = backgroundBasicColor
    }
    

    getRaceTrackFrictionProperties() {
        return _raceTrackFrictionProperties
    }
    

    setRaceTrackFrictionProperties(raceTrackFrictionProperties) {
        _raceTrackFrictionProperties = raceTrackFrictionProperties
    }
}

import "../../../../../../../org/allbinary/graphics/color/BasicColor" for BasicColor
import "../../../../../../../java/lang/Integer" for Integer
import "./RaceTrackFrictionProperties" for RaceTrackFrictionProperties

