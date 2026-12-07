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
// package org.allbinary.graphics.opengles

import "../../../../allbinary_java" for JObject, JException, JR, Exception

class OpenGLConfiguration is JObject {
  javaClassName { "org.allbinary.graphics.opengles.OpenGLConfiguration" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = NullUtil.getInstance().NULL_OBJECT
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  FILE { _FILE }
  FILE=(value) { _FILE = value }
  commonStrings { _commonStrings }
  commonStrings=(value) { _commonStrings = value }
  tsUtil { _tsUtil }
  tsUtil=(value) { _tsUtil = value }
  opengl { _opengl }
  opengl=(value) { _opengl = value }
  type { _type }
  type=(value) { _type = value }
  imageColor { _imageColor }
  imageColor=(value) { _imageColor = value }
  color { _color }
  color=(value) { _color = value }
  versionSelector { _versionSelector }
  versionSelector=(value) { _versionSelector = value }

  initZeroes_OpenGLConfiguration() {
    _logUtil = null
    _FILE = null
    _commonStrings = null
    _tsUtil = null
    _opengl = false
    _type = null
    _imageColor = null
    _color = null
    _versionSelector = null
  }
  initFields_OpenGLConfiguration() {
        _logUtil = LogUtil.getInstance()
        _FILE = "OpenGLConfiguration.dat"
        _commonStrings = CommonStrings.getInstance()
        _tsUtil = TsUtil.getInstance()
        _opengl = false
        _type = OpenGLFeatureFactory.getInstance().OPENGL_AS_GAME_THREAD
        _imageColor = OpenGLFeatureFactory.getInstance().IMAGE_COLOR_DEPTH_4444
        _color = OpenGLFeatureFactory.getInstance().IMAGE_COLOR_DEPTH_4444
        _versionSelector = OpenGLFeatureFactory.getInstance().OPENGL_AUTO_SELECT
  }
    

    static getInstance() {
        if ((OpenGLConfiguration.instance == NullUtil.getInstance().NULL_OBJECT)) {
            OpenGLConfiguration.instance = OpenGLConfiguration.new()
        }
        return OpenGLConfiguration.instance
    }
    
    construct new() {
    initZeroes_OpenGLConfiguration()
        super()
        initFields_OpenGLConfiguration()
        var jerror0 = Fiber.new {
            if (FileFactory.getInstance().isFile(_FILE)) {
                this.read()
            } else {
                this.write()
            }
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            _logUtil.put(_commonStrings.EXCEPTION, this, _commonStrings.CONSTRUCTOR, e)
        }
    }
    

    read() {
        var openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        var fileInputStreamFactory = FileStreamFactory.getInstance()
        var fileInputStream = fileInputStreamFactory.getFileInputStreamInstance(StringUtil.getInstance().EMPTY_STRING, _FILE)
        var dataInputStream = DataInputStream.new(fileInputStream)
        var openGLValue = dataInputStream.readInt()
        if ((openGLValue == 0)) {
            this.setOpenGL(false)
        } else if ((openGLValue == 1)) {
            this.setOpenGL(true)
        } else {
            Fiber.abort(JR.exception("Exception", "Invalid OpenGL Setting"))
        }
        var version = dataInputStream.readUTF()
        if ((_tsUtil.compareTo(version, openGLFeatureFactory.OPENGL_AUTO_SELECT.getName()) == 0)) {
            this.setVersionSelector(openGLFeatureFactory.OPENGL_AUTO_SELECT)
        } else if ((_tsUtil.compareTo(version, openGLFeatureFactory.OPENGL_MINIMUM.getName()) == 0)) {
            this.setVersionSelector(openGLFeatureFactory.OPENGL_MINIMUM)
        } else {
            Fiber.abort(JR.exception("Exception", "OpenGLConfiguration: Error reading version selector: " + JR.str(version)))
        }
        var type = dataInputStream.readUTF()
        if ((_tsUtil.compareTo(type, openGLFeatureFactory.OPENGL_AS_GAME_THREAD.getName()) == 0)) {
            this.setType(openGLFeatureFactory.OPENGL_AS_GAME_THREAD)
        } else if ((_tsUtil.compareTo(type, openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS.getName()) == 0)) {
            this.setType(openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)
        } else {
            Fiber.abort(JR.exception("Exception", "OpenGLConfiguration: Error reading image color"))
        }
        var imageColor = dataInputStream.readUTF()
        if ((_tsUtil.compareTo(imageColor, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444.getName()) == 0)) {
            this.setImageColor(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)
        } else if ((_tsUtil.compareTo(imageColor, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444.getName()) == 0)) {
            this.setImageColor(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)
        } else if ((_tsUtil.compareTo(imageColor, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444.getName()) == 0)) {
            this.setImageColor(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)
        } else {
            Fiber.abort(JR.exception("Exception", "OpenGLConfiguration: Error reading image color: " + JR.str(imageColor)))
        }
        var color = dataInputStream.readUTF()
        if ((_tsUtil.compareTo(color, openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444.getName()) == 0)) {
            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444)
        } else if ((_tsUtil.compareTo(color, openGLFeatureFactory.OPENGL_COLOR_DEPTH_565.getName()) == 0)) {
            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_565)
        } else if ((_tsUtil.compareTo(color, openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888.getName()) == 0)) {
            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888)
        } else {
            Fiber.abort(JR.exception("Exception", "OpenGLConfiguration: Error reading color: " + JR.str(color)))
        }
        PreLogUtil.put("Read Configuration: " + JR.str(JR.objectString(this)), this, "read")
    }
    

    write() {
        var closeable = NullCloseable.NULL_CLOSEABLE
        var jerror1 = Fiber.new {
            PreLogUtil.put("Write Configuration: " + JR.str(JR.objectString(this)), this, "write")
            var fileInputStreamFactory = FileStreamFactory.getInstance()
            var fileOutputStream = fileInputStreamFactory.getFileOutputStreamInstance(StringUtil.getInstance().EMPTY_STRING, _FILE)
            var dataOutputStream = AbDataOutputStream.new(fileOutputStream)
            closeable = dataOutputStream
            if (this.isOpenGL()) {
                dataOutputStream.writeInt(1)
            } else {
                dataOutputStream.writeInt(0)
            }
            dataOutputStream.writeUTF(this.getVersionSelector().getName())
            dataOutputStream.writeUTF(this.getType().getName())
            dataOutputStream.writeUTF(this.getImageColor().getName())
            dataOutputStream.writeUTF(this.getColor().getName())
            dataOutputStream.flush()
        }.try()
        if (jerror1 != null) {
            var e = JR.caught(jerror1)
            Fiber.abort(e)
        }
        if (true) {
            StreamUtil.getInstance().close(closeable)
        }
    }
    

    init() {
        var features = Features.getInstance()
        if (ChangedGameFeatureListener.getInstance().isChangedFeature(MainFeatureFactory.getInstance().STATIC)) {
            var openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
            if (this.isOpenGL()) {
                if (((features.isFeature(openGLFeatureFactory.OPENGL_2D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)) || features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D))) {
                    if (!features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) {
                        _logUtil.putF("Turning on OpenGL as Default", this, _commonStrings.INIT)
                        features.addDefault(OpenGLFeatureFactory.getInstance().OPENGL)
                        _logUtil.putF("Using OpenGL Type Feature: " + JR.str(this.getType()), this, _commonStrings.INIT)
                        features.addDefault(this.getType())
                        _logUtil.putF("Using OpenGL ImageColor Feature: " + JR.str(this.getImageColor()), this, _commonStrings.INIT)
                        features.addDefault(this.getImageColor())
                        _logUtil.putF("Using OpenGL Color Feature: " + JR.str(this.getColor()), this, _commonStrings.INIT)
                        features.addDefault(this.getColor())
                        _logUtil.putF("Using OpenGL Version Selector Feature: " + JR.str(this.getVersionSelector()), this, _commonStrings.INIT)
                        features.addDefault(this.getVersionSelector())
                    }
                } else {
                    _logUtil.putF("OpenGL is enabled, but this game does not support OpenGL (Probably from installing with the same package name from a game that had OpenGL available)", this, _commonStrings.INIT)
                }
            } else {
                _logUtil.putF("OpenGL is Off", this, _commonStrings.INIT)
            }
        } else {
            if ((this.isOpenGL() && !features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL))) {
                PreLogUtil.put("OpenGL is set but not Enabled since statics where not cleared (Reboot or Complete exit is Required)", this, _commonStrings.INIT)
            }
        }
        PreLogUtil.put(JR.objectString(this), this, _commonStrings.INIT)
    }
    

    update(gameFeature, colorLocked) {
        var features = Features.getInstance()
        var openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        var modified = false
        if ((gameFeature == openGLFeatureFactory.OPENGL)) {
            if (features.isFeature(gameFeature)) {
                if (!this.isOpenGL()) {
                    this.setOpenGL(true)
                    modified = true
                }
            } else {
                if (this.isOpenGL()) {
                    this.setOpenGL(false)
                    modified = true
                }
            }
        }
        if (((gameFeature == openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS) || (gameFeature == openGLFeatureFactory.OPENGL_AS_GAME_THREAD))) {
            if (features.isFeature(gameFeature)) {
                if ((gameFeature != this.getType())) {
                    this.setType(gameFeature)
                    modified = true
                }
            }
        }
        if ((((gameFeature == openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444) || (gameFeature == openGLFeatureFactory.IMAGE_COLOR_DEPTH_565)) || (gameFeature == openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888))) {
            if (features.isFeature(gameFeature)) {
                if ((this.getImageColor() != gameFeature)) {
                    this.setImageColor(gameFeature)
                    if (colorLocked) {
                        if ((gameFeature == openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)) {
                            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444)
                        } else if ((gameFeature == openGLFeatureFactory.IMAGE_COLOR_DEPTH_565)) {
                            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_565)
                        } else if ((gameFeature == openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888)) {
                            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888)
                        }
                    }
                    modified = true
                }
            }
        }
        if ((((gameFeature == openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444) || (gameFeature == openGLFeatureFactory.OPENGL_COLOR_DEPTH_565)) || (gameFeature == openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888))) {
            if (features.isFeature(gameFeature)) {
                if ((this.getColor() != gameFeature)) {
                    this.setColor(gameFeature)
                    modified = true
                }
            }
        }
        if (((gameFeature == openGLFeatureFactory.OPENGL_AUTO_SELECT) || (gameFeature == openGLFeatureFactory.OPENGL_MINIMUM))) {
            if (features.isFeature(gameFeature)) {
                this.setVersionSelector(gameFeature)
            }
            modified = true
        }
        if (modified) {
            this.write()
        }
    }
    

    setOpenGL(opengl) {
        _opengl = opengl
    }
    

    isOpenGL() {
        return _opengl
    }
    

    setImageColor(imageColor) {
        _imageColor = imageColor
    }
    

    getImageColor() {
        return _imageColor
    }
    

    setColor(color) {
        _color = color
    }
    

    getColor() {
        return _color
    }
    

    setVersionSelector(versionSelector) {
        _versionSelector = versionSelector
    }
    

    getVersionSelector() {
        return _versionSelector
    }
    

    setType(type) {
        _type = type
    }
    

    getType() {
        return _type
    }
    

    toString() {
        var stringBuffer = StringMaker.new()
        var stringUtil = StringUtil.getInstance()
        stringBuffer.append(" isOpenGL: ")
        stringBuffer.appendboolean(this.isOpenGL())
        stringBuffer.append(" VersionSelector: ")
        stringBuffer.append(stringUtil.toString(this.getVersionSelector()))
        stringBuffer.append(" Type: ")
        stringBuffer.append(stringUtil.toString(this.getType()))
        stringBuffer.append(" Image Color: ")
        stringBuffer.append(stringUtil.toString(this.getImageColor()))
        stringBuffer.append(" Color: ")
        stringBuffer.append(stringUtil.toString(this.getColor()))
        return JR.objectString(stringBuffer)
    }
}

import "../../../../java/io/DataInputStream" for DataInputStream
import "../../../../org/allbinary/TsUtil" for TsUtil
import "../../../../org/allbinary/logic/io/AbDataOutputStream" for AbDataOutputStream
import "../../../../org/allbinary/logic/io/FileStreamFactory" for FileStreamFactory
import "../../../../org/allbinary/logic/io/StreamUtil" for StreamUtil
import "../../../../org/allbinary/logic/io/file/FileFactory" for FileFactory
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/logic/communication/log/PreLogUtil" for PreLogUtil
import "../../../../org/allbinary/game/configuration/event/ChangedGameFeatureListener" for ChangedGameFeatureListener
import "../../../../org/allbinary/game/configuration/feature/Feature" for Feature
import "../../../../org/allbinary/game/configuration/feature/Features" for Features
import "../../../../org/allbinary/game/configuration/feature/MainFeatureFactory" for MainFeatureFactory
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../org/allbinary/logic/io/NullCloseable" for NullCloseable
import "./OpenGLFeatureFactory" for OpenGLFeatureFactory

