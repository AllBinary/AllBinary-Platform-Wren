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
// package org.allbinary.game.input.form

import "../../../../../allbinary_java" for JObject, JException, JR, Exception

class RTSFormInput is JObject {
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  groupCommonFactory { _groupCommonFactory }
  groupCommonFactory=(value) { _groupCommonFactory = value }
  hashtable { _hashtable }
  hashtable=(value) { _hashtable = value }
  newUnconstructedRTSLayerInterfaceArray { _newUnconstructedRTSLayerInterfaceArray }
  newUnconstructedRTSLayerInterfaceArray=(value) { _newUnconstructedRTSLayerInterfaceArray = value }
  groupInterfaceArray { _groupInterfaceArray }
  groupInterfaceArray=(value) { _groupInterfaceArray = value }
  selectedGeographicCellPosition { _selectedGeographicCellPosition }
  selectedGeographicCellPosition=(value) { _selectedGeographicCellPosition = value }
  stickyItemSelected { _stickyItemSelected }
  stickyItemSelected=(value) { _stickyItemSelected = value }
  selectedStickyItemIndex { _selectedStickyItemIndex }
  selectedStickyItemIndex=(value) { _selectedStickyItemIndex = value }
  selectedStickyItem { _selectedStickyItem }
  selectedStickyItem=(value) { _selectedStickyItem = value }

  initFields_RTSFormInput() {
    _logUtil = null
    _groupCommonFactory = null
    _hashtable = null
    _newUnconstructedRTSLayerInterfaceArray = null
    _groupInterfaceArray = null
    _selectedGeographicCellPosition = null
    _stickyItemSelected = false
    _selectedStickyItemIndex = 0
    _selectedStickyItem = null
        _logUtil = LogUtil.getInstance()
        _groupCommonFactory = GroupCommonFactory.getInstance()
        _hashtable = StdUtil.getInstance().createHashtable()
        _newUnconstructedRTSLayerInterfaceArray = List.filled(7, null)
        
        _selectedGeographicCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        _stickyItemSelected = false
        _selectedStickyItemIndex = 0
        _selectedStickyItem = ABCustomItem.getNullInstance()
  }
    

    construct new(groupInterfaceArray) {
    super()
    initFields_RTSFormInput()
        var size = _newUnconstructedRTSLayerInterfaceArray.count
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            _newUnconstructedRTSLayerInterfaceArray[index] = CollidableDestroyableDamageableLayer.getNullInstance()
            }
        }
        _groupInterfaceArray = groupInterfaceArray
        _hashtable.put(DirectionFactory.getInstance().NAME, DirectionFactory.getInstance().DOWN)
        if ((groupInterfaceArray != null)) {
            _hashtable.put(_groupCommonFactory.ID, groupInterfaceArray)
        }
    }
    

    setAllBinaryGameLayerManager(allBinaryGameLayerManager) {
    }
    

    processAtPoint(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point) {
        var index = this.getIndexAt(rtsPlayerLayerInterface, point)
        if ((index < 0)) {
            return
        }
        var scrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm()
        var item = scrollSelectionForm.get(index)
        if ((item == null)) {
            return
        }
        this.processGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index)
    }
    

    process(layerManager) {
        this.setAllBinaryGameLayerManager(layerManager)
    }
    

    processGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index) {
    }
    

    processSticky(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point) {
        var index = this.getIndexAt(rtsPlayerLayerInterface, point)
        if ((index < 0)) {
            return false
        }
        var scrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm()
        var item = scrollSelectionForm.get(index)
        if ((item == null)) {
            return false
        }
        this.processStickyGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index)
        return true
    }
    

    processStickyGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index) {
    }
    

    getItemAt(rtsPlayerLayerInterface, point) {
        _logUtil.putF(StringMaker.new().append("Point: ").append(StringUtil.getInstance().toString(point)).toString(), this, "getItemAt")
        var scrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm()
        return scrollSelectionForm.getSelectedItem(point)
    }
    

    getIndexAt(rtsPlayerLayerInterface, point) {
        _logUtil.putF(StringMaker.new().append("Point: ").append(StringUtil.getInstance().toString(point)).toString(), this, "getItemAt")
        var scrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm()
        return scrollSelectionForm.getSelectedIndexForPoint(point)
    }
    

    getInstance(layerManager, aItem, geographicMapCellPosition) {
        var item = aItem
        var layerInterfaceFactoryInterface = item.getLayerInterfaceFactoryInterface()
        var cellPoint = geographicMapCellPosition.getPoint()
        if ((layerInterfaceFactoryInterface != null)) {
            _hashtable.put(AllBinaryGameLayerManager.ID, layerManager)
            return layerInterfaceFactoryInterface.getNextInstance(this.getHashtable(), cellPoint.getX(), cellPoint.getY(), cellPoint.getZ())
        }
        return CollidableDestroyableDamageableLayer.getNullInstance()
    }
    

    getSelectedGeographicCellPosition() {
        return _selectedGeographicCellPosition
    }
    

    setSelectedGeographicCellPosition(selectedGeographicCellPosition) {
        _logUtil.putF(StringMaker.new().append("Selected GeographicMapCellPosition: ").append(selectedGeographicCellPosition.toString()).toString(), this, "setSelectedGeographicCellPosition")
        _selectedGeographicCellPosition = selectedGeographicCellPosition
    }
    

    isStickyItemSelected() {
        return _stickyItemSelected
    }
    

    setStickyItemSelected(stickyItemSelected) {
        _stickyItemSelected = stickyItemSelected
    }
    

    getSelectedStickyItem() {
        return _selectedStickyItem
    }
    

    setSelectedStickyItem(selectedStickyItem) {
        _selectedStickyItem = selectedStickyItem
    }
    

    getSelectedStickyItemIndex() {
        return _selectedStickyItemIndex
    }
    

    setSelectedStickyItemIndex(selectedStickyItemIndex) {
        _selectedStickyItemIndex = selectedStickyItemIndex
    }
    

    getHashtable() {
        return _hashtable
    }
}

import "../../../../../org/allbinary/game/identification/GroupCommonFactory" for GroupCommonFactory
import "../../../../../org/allbinary/game/layer/RTSLayer" for RTSLayer
import "../../../../../org/allbinary/game/layer/RTSPlayerLayerInterface" for RTSPlayerLayerInterface
import "../../../../../org/allbinary/game/layer/item/LayerInterfaceFactoryImageItem" for LayerInterfaceFactoryImageItem
import "../../../../../org/allbinary/graphics/form/item/ABCustomItem" for ABCustomItem
import "../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../../org/allbinary/direction/DirectionFactory" for DirectionFactory
import "../../../../../org/allbinary/game/identification/Group" for Group
import "../../../../../org/allbinary/game/layer/AllBinaryGameLayerManager" for AllBinaryGameLayerManager
import "../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" for CollidableDestroyableDamageableLayer
import "../../../../../org/allbinary/graphics/GPoint" for GPoint
import "../../../../../org/allbinary/graphics/form/ScrollSelectionForm" for ScrollSelectionForm
import "../../../../../org/allbinary/layer/AllBinaryLayerManager" for AllBinaryLayerManager
import "../../../../../org/allbinary/layer/LayerInterfaceFactoryInterface" for LayerInterfaceFactoryInterface
import "../../../../../org/allbinary/logic/StdUtil" for StdUtil
import "../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" for GeographicMapCellPosition
import "../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" for SimpleGeographicMapCellPositionFactory
import "../../../../../org/allbinary/util/ABHashtable" for ABHashtable

