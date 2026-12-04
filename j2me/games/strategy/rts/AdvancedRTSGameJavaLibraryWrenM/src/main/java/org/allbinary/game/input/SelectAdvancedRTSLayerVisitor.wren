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
// package org.allbinary.game.input

import "../../../../allbinary_java" for JObject, JException, JR
import "../../../../org/allbinary/logic/util/visitor/Visitor" for Visitor

class SelectAdvancedRTSLayerVisitor is Visitor {
  selectedRTSLayersPlayerGameInput { _selectedRTSLayersPlayerGameInput }
  selectedRTSLayersPlayerGameInput=(value) { _selectedRTSLayersPlayerGameInput = value }

  initFields_SelectAdvancedRTSLayerVisitor() {
    _selectedRTSLayersPlayerGameInput = null
        
  }
    

    construct new(selectedRTSLayersPlayerGameInput) {
    super()
    initFields_SelectAdvancedRTSLayerVisitor()
        _selectedRTSLayersPlayerGameInput = selectedRTSLayersPlayerGameInput
    }
    

    visit(anyType) {
        var selectedLayer = anyType
        if (((selectedLayer != CollidableDestroyableDamageableLayer.getNullInstance()) && (selectedLayer.getType() == BuildingLayer.getStaticType()))) {
            var rtsGameLayer = selectedLayer
            var assignWaypointsUtil = AssignWaypointsUtil.getInstance()
            var list = _selectedRTSLayersPlayerGameInput.getSelectedBasicArrayList()
            var currentRTSLayer = null
            var unitLayer = null
            if (true) {
                var index = JR.i32(list.size() - 1)
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index - 1)
                    }
                    jfirst = false
                    if (!((index >= 0))) break
                currentRTSLayer = list.get(index)
                if ((currentRTSLayer.getType() == UnitLayer.getStaticType())) {
                    unitLayer = currentRTSLayer
                    unitLayer.setParentLayer(rtsGameLayer)
                    assignWaypointsUtil.set(unitLayer, rtsGameLayer)
                }
                }
            }
        }
        return NullUtil.getInstance().NULL_OBJECT
    }
}

import "../../../../org/allbinary/game/input/form/AssignWaypointsUtil" for AssignWaypointsUtil
import "../../../../org/allbinary/game/layer/AdvancedRTSGameLayer" for AdvancedRTSGameLayer
import "../../../../org/allbinary/game/layer/RTSLayer" for RTSLayer
import "../../../../org/allbinary/game/layer/building/BuildingLayer" for BuildingLayer
import "../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" for CollidableDestroyableDamageableLayer
import "../../../../org/allbinary/game/layer/unit/UnitLayer" for UnitLayer
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "./SelectedRTSLayersPlayerGameInput" for SelectedRTSLayersPlayerGameInput

