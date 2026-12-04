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
// package org.allbinary.image

import "../../../allbinary_java" for JObject, JException, JR, Exception, RuntimeException
import "./ImageCacheBase" for ImageCacheBase

class ImageCache is ImageCacheBase {
    static NULL_IMAGE_CACHE {
    if (__NULL_IMAGE_CACHE_set == null) {
      __NULL_IMAGE_CACHE_set = true
      __NULL_IMAGE_CACHE = ImageCache.new()
    }
    return __NULL_IMAGE_CACHE
  }
  static NULL_IMAGE_CACHE=(value) {
    __NULL_IMAGE_CACHE_set = true
    __NULL_IMAGE_CACHE = value
  }
  tsUtil { _tsUtil }
  tsUtil=(value) { _tsUtil = value }
  concurrentImageLoadingProcessor { _concurrentImageLoadingProcessor }
  concurrentImageLoadingProcessor=(value) { _concurrentImageLoadingProcessor = value }
  commonStrings { _commonStrings }
  commonStrings=(value) { _commonStrings = value }
  commonSeps { _commonSeps }
  commonSeps=(value) { _commonSeps = value }
  resourceUtil { _resourceUtil }
  resourceUtil=(value) { _resourceUtil = value }
  gameGlobalsFactory { _gameGlobalsFactory }
  gameGlobalsFactory=(value) { _gameGlobalsFactory = value }
  gdResources { _gdResources }
  gdResources=(value) { _gdResources = value }
  loadNowList { _loadNowList }
  loadNowList=(value) { _loadNowList = value }
  loadSoonList { _loadSoonList }
  loadSoonList=(value) { _loadSoonList = value }
  loadList { _loadList }
  loadList=(value) { _loadList = value }
  loadAfterList { _loadAfterList }
  loadAfterList=(value) { _loadAfterList = value }
  lock { _lock }
  lock=(value) { _lock = value }
  firstTime { _firstTime }
  firstTime=(value) { _firstTime = value }
  totalLoaded { _totalLoaded }
  totalLoaded=(value) { _totalLoaded = value }
  progressEnded { _progressEnded }
  progressEnded=(value) { _progressEnded = value }
  hasAnyLazyAnimationFactories { _hasAnyLazyAnimationFactories }
  hasAnyLazyAnimationFactories=(value) { _hasAnyLazyAnimationFactories = value }
  processor { _processor }
  processor=(value) { _processor = value }
  endProcessor { _endProcessor }
  endProcessor=(value) { _endProcessor = value }
  LOAD_IMAGE_FOR_ANIMATION { _LOAD_IMAGE_FOR_ANIMATION }
  LOAD_IMAGE_FOR_ANIMATION=(value) { _LOAD_IMAGE_FOR_ANIMATION = value }

  initFields_ImageCache() {
    _tsUtil = null
    _concurrentImageLoadingProcessor = null
    _commonStrings = null
    _commonSeps = null
    _resourceUtil = null
    _gameGlobalsFactory = null
    _gdResources = null
    _loadNowList = null
    _loadSoonList = null
    _loadList = null
    _loadAfterList = null
    _lock = null
    _firstTime = false
    _totalLoaded = 0
    _progressEnded = false
    _hasAnyLazyAnimationFactories = false
    _processor = null
    _endProcessor = null
    _LOAD_IMAGE_FOR_ANIMATION = null
        _tsUtil = TsUtil.getInstance()
        _concurrentImageLoadingProcessor = ConcurrentImageLoadingProcessor.new(this)
        _commonStrings = CommonStrings.getInstance()
        _commonSeps = CommonSeps.getInstance()
        _resourceUtil = ResourceUtil.getInstance()
        _gameGlobalsFactory = GameGlobalsFactory.getInstance()
        _gdResources = GDResources.getInstance()
        _loadNowList = BasicArrayListD.new()
        _loadSoonList = BasicArrayListD.new()
        _loadList = BasicArrayListD.new()
        _loadAfterList = BasicArrayListD.new()
        _lock = SynchObject.new()
        _firstTime = true
        _totalLoaded = 0
        _progressEnded = false
        _hasAnyLazyAnimationFactories = false
        _processor = ImageCache_FirstProcessor.new()
        _endProcessor = Processor.getInstance()
        _LOAD_IMAGE_FOR_ANIMATION = "Load Image Animation"
  }
    

    construct new() {
    super()
    initFields_ImageCache()
    }
    

    firstProcess() {
        var logUtil = LogUtil.getInstance()
        var isHTML = J2MEUtil.isHTML()
        if (isHTML) {
            _processor = Processor.getInstance()
            _endProcessor = ImageCache_HTMLEndProcessor.new()
        } else {
            _processor = ImageCache_NotHTMLProcessor.new()
            _endProcessor = ImageCache_NotHTMLEndProcessor.new()
            var jerror0 = Fiber.new {
                this.runTask()
            }.try()
            if (jerror0 != null) {
                var e = jerror0
                logUtil.putF(_commonStrings.EXCEPTION, this, _commonStrings.END_METHOD_NAME)
            }
        }
    }
    

    addListener(renderer) {
    }
    

    waitForLoadNow() {
        if (_firstTime) {
            var abToGBUtil = ABToGBUtil.getInstance()
            var abCanvas = abToGBUtil.abCanvas
            while (((_loadNowList.isEmpty() && ((!abCanvas.isInitialized() || ((abCanvas.isInitialized() && _hasAnyLazyAnimationFactories))))) && !_progressEnded)) {
                Thread.sleep(120)
            }
            _firstTime = false
        }
    }
    

    loadImageForAnimation() {
        var lazyImageRotationAnimation = null
        if (true) {
            if (_loadNowList.isEmpty()) {
                _endProcessor.process()
                if (_loadSoonList.isEmpty()) {
                    if (_loadAfterList.isEmpty()) {
                        if (_firstTime) {
                        } else if (_gameGlobalsFactory.newCanvas) {
                        } else {
                            this.loadNextImage()
                        }
                        return
                    } else {
                        lazyImageRotationAnimation = _loadAfterList.get(0)
                        if (this.loadImageForLazyAnimation(lazyImageRotationAnimation)) {
                            _loadAfterList.remove(lazyImageRotationAnimation)
                        }
                    }
                } else {
                    lazyImageRotationAnimation = _loadSoonList.get(0)
                    if (this.loadImageForLazyAnimation(lazyImageRotationAnimation)) {
                        _loadSoonList.remove(lazyImageRotationAnimation)
                    }
                }
                return
            }
            lazyImageRotationAnimation = _loadNowList.get(0)
        }
        if (this.loadImageForLazyAnimation(lazyImageRotationAnimation)) {
            if (true) {
                _loadNowList.remove(lazyImageRotationAnimation)
            }
            if ((lazyImageRotationAnimation.layoutIndex != 0)) {
                var list = this.getAssociated(lazyImageRotationAnimation)
                if (true) {
                    var size = list.size()
                    if ((size > 0)) {
                        _loadSoonList.addAllList(list)
                    }
                }
            }
            var progressCanvas = ProgressCanvasFactory.getInstance()
            var isHTML = J2MEUtil.isHTML()
            if ((_loadNowList.isEmpty() && ((!isHTML || _firstTime)))) {
                progressCanvas.endFromInitialLazyLoadingComplete()
            } else {
                if (((_totalLoaded % 10) == 0)) {
                    progressCanvas.addNormalPortion(1, _LOAD_IMAGE_FOR_ANIMATION)
                }
            }
        }
    }
    

    loadImages() {
        while ((!_loadList.isEmpty() || !_loadNowList.isEmpty())) {
            this.loadImageForAnimations()
            this.loadNextImage()
        }
    }
    

    loadImageForAnimations() {
        while (!_loadNowList.isEmpty()) {
            this.loadImageForAnimation()
        }
    }
    

    loadRemainingAnimations() {
        while ((!_loadAfterList.isEmpty() || !_loadNowList.isEmpty())) {
            while (!_loadNowList.isEmpty()) {
                this.loadImageForAnimation()
            }
            var lazyImageRotationAnimation = null
            if (true) {
                if (!_loadAfterList.isEmpty()) {
                    lazyImageRotationAnimation = _loadAfterList.removeAt(0)
                }
            }
            if ((lazyImageRotationAnimation != null)) {
                this.loadImageForLazyAnimation(lazyImageRotationAnimation)
            }
        }
    }
    

    loadImageForLazyAnimation(lazyImageRotationAnimation) {
        var image = lazyImageRotationAnimation.animationInterfaceFactoryInterface.getImage()
        if (this.loadImage(image)) {
            lazyImageRotationAnimation.setRealAnimation()
            return true
        }
        return false
    }
    

    loadNextImage() {
        var image = null
        if (true) {
            if ((_loadList.size() == 0)) {
                return
            }
            image = _loadList.removeAt(0)
        }
        this.loadImage(image)
    }
    

    loadImage(image) {
        if (image.isReady()) {
            return true
        } else {
            if ((image.getImage() != null)) {
                if (image.setReady()) {
                    if (image.isReady()) {
                        _totalLoaded = JR.i32(_totalLoaded + 1)
                        return true
                    }
                }
            } else {
                var key = image.getName()
                var image2 = this.creatImage(key)
                if (image2.isReady()) {
                    this.init(image, image2)
                    return true
                } else {
                    image.setImage(image2.getImage())
                }
            }
        }
        return false
    }
    

    init(image, image2) {
        image.init(image2.getImage())
    }
    

    creatImage(key) {
        var inputStream = _resourceUtil.getResourceAsStream(key)
        var image = ImageFactory.getInstance().createImageFromInputStream(inputStream)
        image.setName(key)
        return image
    }
    

    get(caller, width, height) {
        var foundIndex = this.getIndexWH(width, height)
        var image = this.getFromAvailable(foundIndex, width, height)
        if ((image == NullImage.NULL_IMAGE)) {
            this.volume = (this.volume + JR.i32(width * height))
            if ((this.volume > 32000)) {
                _tsUtil.gc()
                this.volume = 0
            }
            image = this.createImage(caller, width, height)
            if ((this.nextIndex > JR.i32(this.widths.count - 1))) {
                if ((foundIndex == -1)) {
                    foundIndex = this.nextIndex
                    this.widths[this.nextIndex] = width
                    this.heights[this.nextIndex] = height
                    this.nextIndex = JR.i32(this.nextIndex + 1)
                }
                this.listOfList[foundIndex].add(image)
            }
        }
        return image
    }
    

    getWithKey(key) {
        var image = this.getImage(key)
        if ((image == NullImage.NULL_IMAGE)) {
            var inputStream = null
            var jerror1 = Fiber.new {
                image = this.createImageFromInputStream(key, inputStream)
            }.try()
            if (jerror1 != null) {
                var e = jerror1
                this.logUtil.put("Exception: Trying Again After GC", this, _commonStrings.GET, e)
                this.logUtil.putF(StringMaker.new().append("InputStream: ").append(StringUtil.getInstance().toString(inputStream)).toString(), this, _commonStrings.GET)
                _tsUtil.gc()
                _tsUtil.gc()
                this.logUtil.putF(Memory.getInfo(), this, _commonStrings.GET)
                Thread.sleep(100)
                image = this.createImageFromInputStream(key, inputStream)
            }
            this.hashtable.put(key, image)
        }
        return image
    }
    

    getIndex(key) {
        var gdResources = GDResources.getInstance()
        var resourceStringArray = gdResources.resourceStringArray
        var size = resourceStringArray.count
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            if ((resourceStringArray[index] == key)) {
                return index
            }
            }
        }
        this.logUtil.putF(StringMaker.new().append("unable to find key: ").append(StringUtil.getInstance().toString(key)).toString(), this, _commonStrings.RUN)
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    createImageFromInputStream(key, inputStream) {
        var gdLazyResources = GDLazyResources.getInstance()
        var resourceStringArray = gdLazyResources.requiredResourcesBeforeLoadingArray
        var size = resourceStringArray.count
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            if ((key == resourceStringArray[index])) {
                return this.creatImage(key)
            }
            }
        }
        this.runTask()
        var index = this.getIndex(key)
        var width = gdLazyResources.imageResourceWidthArray[index]
        var height = gdLazyResources.imageResourceHeightArray[index]
        var image = this.createImageLater(key, width, height)
        if (true) {
            _loadList.add(image)
        }
        return image
    }
    

    createImageLater(key, width, height) {
        return Image.createImageLater(key, width, height)
    }
    

    getAssociated(lazyImageRotationAnimation) {
        var list = BasicArrayListD.new()
        if (true) {
            var lazyImageRotationAnimation2 = null
            var size = _loadAfterList.size()
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index < size))) break
                lazyImageRotationAnimation2 = _loadAfterList.get(index)
                if ((lazyImageRotationAnimation2.instanceId == lazyImageRotationAnimation.instanceId)) {
                    list.add(lazyImageRotationAnimation2)
                }
                }
            }
            var size2 = list.size()
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index < size2))) break
                _loadAfterList.remove(list.get(index))
                }
            }
        }
        return list
    }
    

    add(lazyImageRotationAnimation) {
        if (true) {
            _loadAfterList.add(lazyImageRotationAnimation)
        }
    }
    

    insertFirst(lazyImageRotationAnimation) {
        if (_loadNowList.contains(lazyImageRotationAnimation)) {
        } else {
            if (true) {
                _loadNowList.add(lazyImageRotationAnimation)
                _loadAfterList.remove(lazyImageRotationAnimation)
            }
        }
        this.runTask()
    }
    

    progressEnded() {
        _progressEnded = true
    }
    

    runTask() {
        _processor.process()
    }
    

    initProgress() {
        if (_firstTime) {
            _firstTime = false
        }
    }
    

    isLazy() {
        return true
    }
}

import "../../../java/io/InputStream" for InputStream
import "../../../javax/microedition/lcdui/Image" for Image
import "../../../javax/microedition/lcdui/NullImage" for NullImage
import "../../../org/allbinary/J2MEUtil" for J2MEUtil
import "../../../org/allbinary/TsUtil" for TsUtil
import "../../../org/allbinary/animation/image/LazyImageRotationAnimation" for LazyImageRotationAnimation
import "../../../org/allbinary/canvas/GameGlobalsFactory" for GameGlobalsFactory
import "../../../org/allbinary/canvas/Processor" for Processor
import "../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../org/allbinary/data/resource/ResourceUtil" for ResourceUtil
import "../../../org/allbinary/game/canvas/ABToGBUtil" for ABToGBUtil
import "../../../org/allbinary/game/displayable/canvas/AllBinaryGameCanvas" for AllBinaryGameCanvas
import "../../../org/allbinary/game/gd/resource/GDLazyResources" for GDLazyResources
import "../../../org/allbinary/game/gd/resource/GDResources" for GDResources
import "../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvas" for ProgressCanvas
import "../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" for ProgressCanvasFactory
import "../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../org/allbinary/system/Memory" for Memory
import "../../../org/allbinary/thread/BaseImageLoadingProcessor" for BaseImageLoadingProcessor
import "../../../org/allbinary/thread/ConcurrentImageLoadingProcessor" for ConcurrentImageLoadingProcessor
import "../../../org/allbinary/thread/SynchObject" for SynchObject
import "../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../java/lang/Thread" for Thread
import "./ImageFactory" for ImageFactory

class ImageCache_NotHTMLProcessor is Processor {

  initFields_ImageCache_NotHTMLProcessor() {
  }

  construct new() {
    super()
    initFields_ImageCache_NotHTMLProcessor()
  }
        

        process() {
            _concurrentImageLoadingProcessor.runTask()
        }
}

class ImageCache_NotHTMLEndProcessor is Processor {

  initFields_ImageCache_NotHTMLEndProcessor() {
  }

  construct new() {
    super()
    initFields_ImageCache_NotHTMLEndProcessor()
  }
        

        process() {
            var progressCanvas = ProgressCanvasFactory.getInstance()
            progressCanvas.endIfPaintedSinceStart()
        }
}

class ImageCache_HTMLEndProcessor is Processor {

  initFields_ImageCache_HTMLEndProcessor() {
  }

  construct new() {
    super()
    initFields_ImageCache_HTMLEndProcessor()
  }
        

        process() {
            var size = _gdResources.currentLayoutRequiredTotal
            if ((size == 0)) {
                var progressCanvas = ProgressCanvasFactory.getInstance()
                progressCanvas.endIfPaintedSinceStart()
            } else if ((_totalLoaded > JR.idiv(size, 12))) {
                var progressCanvas = ProgressCanvasFactory.getInstance()
                progressCanvas.endIfPaintedSinceStart()
                _endProcessor = ImageCache_NotHTMLEndProcessor.new()
            }
        }
}

class ImageCache_FirstProcessor is Processor {

  initFields_ImageCache_FirstProcessor() {
  }

  construct new() {
    super()
    initFields_ImageCache_FirstProcessor()
  }
        

        process() {
            this.firstProcess()
        }
}

