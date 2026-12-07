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
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR
import "./AllBinaryGameLayer" for AllBinaryGameLayer

class CollidableCompositeLayer is AllBinaryGameLayer {
  javaClassName { "org.allbinary.game.layer.CollidableCompositeLayer" }

    static NULL_COLLIDABLE_COMPOSITE_LAYER {
    if (__NULL_COLLIDABLE_COMPOSITE_LAYER_set == null) {
      __NULL_COLLIDABLE_COMPOSITE_LAYER_set = true
      __NULL_COLLIDABLE_COMPOSITE_LAYER = NullUtil.getInstance().NULL_OBJECT
    }
    return __NULL_COLLIDABLE_COMPOSITE_LAYER
  }
  static NULL_COLLIDABLE_COMPOSITE_LAYER=(value) {
    __NULL_COLLIDABLE_COMPOSITE_LAYER_set = true
    __NULL_COLLIDABLE_COMPOSITE_LAYER = value
  }
  static NULL_ALLBINARY_LAYER { AllBinaryGameLayer.NULL_ALLBINARY_LAYER }
  static NULL_ALLBINARY_LAYER=(v) { AllBinaryGameLayer.NULL_ALLBINARY_LAYER = v }
  static TYPE { AllBinaryGameLayer.TYPE }
  static TYPE=(v) { AllBinaryGameLayer.TYPE = v }
  static ID { AllBinaryGameLayer.ID }
  static ID=(v) { AllBinaryGameLayer.ID = v }
  collidableInferface { _collidableInferface }
  collidableInferface=(value) { _collidableInferface = value }

  initZeroes_CollidableCompositeLayer() {
    _collidableInferface = null
  }
  initFields_CollidableCompositeLayer() {
        _collidableInferface = CollidableNeverCollideBehaviorFactory.getInstance().createBehavior()
  }
    

    static getNullInstance() {
        if ((CollidableCompositeLayer.NULL_COLLIDABLE_COMPOSITE_LAYER == NullUtil.getInstance().NULL_OBJECT)) {
            CollidableCompositeLayer.NULL_COLLIDABLE_COMPOSITE_LAYER = CollidableCompositeLayer.new(StringUtil.getInstance().EMPTY_STRING, RectangleFactory.SINGLETON, ViewPositionBase.NULL_VIEW_POSITION, CollidableNeverCollideBehaviorFactory.getInstance())
        }
        return CollidableCompositeLayer.NULL_COLLIDABLE_COMPOSITE_LAYER
    }
    
    construct new(name, layerInfo, viewPosition, collidableBaseBehaviorFactory) {
    initZeroes_CollidableCompositeLayer()
        super(name, layerInfo, viewPosition)
        initFields_CollidableCompositeLayer()
        if ((collidableBaseBehaviorFactory != CollidableNeverCollideBehaviorFactory.getInstance())) {
            this.setCollidableInferface(collidableBaseBehaviorFactory.createBehavior())
        }
    }
    

    getArtificialIntelligenceInterface() {
        ForcedLogUtil.log(this.commonStrings.NOT_IMPLEMENTED, this)
        return ArtificialIntelligence.getInstance()
    }
    

    getCollidableInferface() {
        return _collidableInferface
    }
    

    setCollidableInferface(collidableInferface) {
        _collidableInferface = collidableInferface
    }
    

    implmentsCollidableInterface() {
        return true
    }
    

    toStringAppend(stringBuffer) {
        var commonSeps = CommonSeps.getInstance()
        super.toStringAppend(stringBuffer)
        stringBuffer.append(commonSeps.NEW_LINE)
        stringBuffer.append(JR.objectString(this.getCollidableInferface()))
    }
    

    toString() {
        var stringBuffer = StringMaker.new()
        this.toStringAppend(stringBuffer)
        return JR.objectString(stringBuffer)
    }
}

import "../../../../org/allbinary/ai/ArtificialIntelligence" for ArtificialIntelligence
import "../../../../org/allbinary/game/collision/CollidableNeverCollideBehaviorFactory" for CollidableNeverCollideBehaviorFactory
import "../../../../org/allbinary/graphics/RectangleFactory" for RectangleFactory
import "../../../../org/allbinary/logic/communication/log/ForcedLogUtil" for ForcedLogUtil
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../org/allbinary/view/ViewPositionBase" for ViewPositionBase
import "../../../../org/allbinary/logic/NullUtil" for NullUtil

