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
// package org.allbinary.game.input.form

import "../../../../../allbinary_java" for JObject, JException, JR, Exception
import "./RTSFormInput" for RTSFormInput

class CompositeRTSFormInput is RTSFormInput {
  rtsFormInputArray { _rtsFormInputArray }
  rtsFormInputArray=(value) { _rtsFormInputArray = value }
  itemIndex { _itemIndex }
  itemIndex=(value) { _itemIndex = value }
  isPrimaryWaypointCreator { _isPrimaryWaypointCreator }
  isPrimaryWaypointCreator=(value) { _isPrimaryWaypointCreator = value }

  initFields_CompositeRTSFormInput() {
    _rtsFormInputArray = null
    _itemIndex = null
    _isPrimaryWaypointCreator = false
        
        
        
  }
    

    construct new(groupInterface, isPrimaryWaypointCreator, itemIndex) {
        super(groupInterface)
        initFields_CompositeRTSFormInput()
        _itemIndex = itemIndex
        _isPrimaryWaypointCreator = isPrimaryWaypointCreator
        _rtsFormInputArray = List.filled(2, null)
        _rtsFormInputArray[0] = WaypointRTSFormInput.new(this.groupInterfaceArray, isPrimaryWaypointCreator)
        _rtsFormInputArray[1] = UnitRTSFormInput.new(this.groupInterfaceArray)
    }
    

    setAllBinaryGameLayerManager(allBinaryGameLayerManager) {
        super.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
        var geographicMapCompositeInterface = allBinaryGameLayerManager
        var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        var size = _rtsFormInputArray.count
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            _rtsFormInputArray[index].setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            }
        }
    }
    

    processAtPoint(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point) {
        var scrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm()
        var index = scrollSelectionForm.getSelectedIndexForPoint(point)
        if ((this.isStickyItemSelected() && (associatedRtsLayer == CollidableDestroyableDamageableLayer.getNullInstance()))) {
            if ((this.getSelectedStickyItemIndex() <= _itemIndex[0])) {
                _rtsFormInputArray[0].processAtPoint(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point)
            }
        } else if ((index > _itemIndex[0])) {
            _rtsFormInputArray[1].processAtPoint(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point)
        }
    }
    

    processGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index) {
        var commonStrings = CommonStrings.getInstance()
        this.logUtil.putF(JR.str((CommonLabels.getInstance().INDEX_LABEL + index)) + " > " + JR.str(_itemIndex[0]), this, commonStrings.PROCESS)
        if ((this.isStickyItemSelected() && (associatedRtsLayer == CollidableDestroyableDamageableLayer.getNullInstance()))) {
            if ((this.getSelectedStickyItemIndex() <= _itemIndex[0])) {
                _rtsFormInputArray[0].processGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index)
            }
        } else if ((index > _itemIndex[0])) {
            _rtsFormInputArray[1].processGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index)
        }
    }
    

    processSticky(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point) {
        return _rtsFormInputArray[0].processSticky(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point)
    }
    

    processStickyGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index) {
        _rtsFormInputArray[0].processStickyGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index)
    }
    

    getSelectedStickyItemIndex() {
        return _rtsFormInputArray[0].getSelectedStickyItemIndex()
    }
    

    isStickyItemSelected() {
        return _rtsFormInputArray[0].isStickyItemSelected()
    }
    

    setStickyItemSelected(stickyItemSelected) {
        _rtsFormInputArray[0].setStickyItemSelected(stickyItemSelected)
    }
    

    getSelectedStickyItem() {
        return _rtsFormInputArray[0].getSelectedStickyItem()
    }
    

    setSelectedStickyItem(selectedStickyItem) {
        _rtsFormInputArray[0].setSelectedStickyItem(selectedStickyItem)
    }
}

import "../../../../../org/allbinary/game/layer/RTSPlayerLayerInterface" for RTSPlayerLayerInterface
import "../../../../../org/allbinary/graphics/form/item/ABCustomItem" for ABCustomItem
import "../../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../../org/allbinary/game/identification/Group" for Group
import "../../../../../org/allbinary/game/layer/AllBinaryGameLayerManager" for AllBinaryGameLayerManager
import "../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" for CollidableDestroyableDamageableLayer
import "../../../../../org/allbinary/graphics/GPoint" for GPoint
import "../../../../../org/allbinary/graphics/form/ScrollSelectionForm" for ScrollSelectionForm
import "../../../../../org/allbinary/layer/AllBinaryLayerManager" for AllBinaryLayerManager
import "../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface" for GeographicMapCompositeInterface
import "../../../../../org/allbinary/string/CommonLabels" for CommonLabels
import "./WaypointRTSFormInput" for WaypointRTSFormInput
import "./UnitRTSFormInput" for UnitRTSFormInput

