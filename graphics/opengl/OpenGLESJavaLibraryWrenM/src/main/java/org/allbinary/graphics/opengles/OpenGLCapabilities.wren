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

class OpenGLCapabilities is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = OpenGLCapabilities.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  CUSTOM_GL_SURFACE_VIEW { _CUSTOM_GL_SURFACE_VIEW }
  CUSTOM_GL_SURFACE_VIEW=(value) { _CUSTOM_GL_SURFACE_VIEW = value }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  initialized { _initialized }
  initialized=(value) { _initialized = value }
  glVersionString { _glVersionString }
  glVersionString=(value) { _glVersionString = value }
  glShaderVersionString { _glShaderVersionString }
  glShaderVersionString=(value) { _glShaderVersionString = value }
  shaderVersion { _shaderVersion }
  shaderVersion=(value) { _shaderVersion = value }
  glRenderer { _glRenderer }
  glRenderer=(value) { _glRenderer = value }
  glVendor { _glVendor }
  glVendor=(value) { _glVendor = value }
  glExtensions { _glExtensions }
  glExtensions=(value) { _glExtensions = value }
  possiblyAccelerated { _possiblyAccelerated }
  possiblyAccelerated=(value) { _possiblyAccelerated = value }
  acceleratedString { _acceleratedString }
  acceleratedString=(value) { _acceleratedString = value }
  maxTextureSize { _maxTextureSize }
  maxTextureSize=(value) { _maxTextureSize = value }
  VERSION_1_0 { _VERSION_1_0 }
  VERSION_1_0=(value) { _VERSION_1_0 = value }
  VERSION_1_1 { _VERSION_1_1 }
  VERSION_1_1=(value) { _VERSION_1_1 = value }
  VERSION_2_0 { _VERSION_2_0 }
  VERSION_2_0=(value) { _VERSION_2_0 = value }
  VERSION_3_0 { _VERSION_3_0 }
  VERSION_3_0=(value) { _VERSION_3_0 = value }
  VERSION_3_1 { _VERSION_3_1 }
  VERSION_3_1=(value) { _VERSION_3_1 = value }
  VERSION_3_2 { _VERSION_3_2 }
  VERSION_3_2=(value) { _VERSION_3_2 = value }
  VERSION_HIGHER_THAN_EXISTS { _VERSION_HIGHER_THAN_EXISTS }
  VERSION_HIGHER_THAN_EXISTS=(value) { _VERSION_HIGHER_THAN_EXISTS = value }
  VERSION_UNK { _VERSION_UNK }
  VERSION_UNK=(value) { _VERSION_UNK = value }
  GL_EXT_GPU_SHADER_100 { _GL_EXT_GPU_SHADER_100 }
  GL_EXT_GPU_SHADER_100=(value) { _GL_EXT_GPU_SHADER_100 = value }
  GL_EXT_GPU_SHADER4 { _GL_EXT_GPU_SHADER4 }
  GL_EXT_GPU_SHADER4=(value) { _GL_EXT_GPU_SHADER4 = value }
  glVersion { _glVersion }
  glVersion=(value) { _glVersion = value }
  glInstanceVersion { _glInstanceVersion }
  glInstanceVersion=(value) { _glInstanceVersion = value }
  glExtensionDrawTexture { _glExtensionDrawTexture }
  glExtensionDrawTexture=(value) { _glExtensionDrawTexture = value }
  glThreedDrawTexture { _glThreedDrawTexture }
  glThreedDrawTexture=(value) { _glThreedDrawTexture = value }
  glExtensionGPUShader4 { _glExtensionGPUShader4 }
  glExtensionGPUShader4=(value) { _glExtensionGPUShader4 = value }
  glExtensionGPUShader100 { _glExtensionGPUShader100 }
  glExtensionGPUShader100=(value) { _glExtensionGPUShader100 = value }
  vertexBufferObjectSupport { _vertexBufferObjectSupport }
  vertexBufferObjectSupport=(value) { _vertexBufferObjectSupport = value }

  initFields_OpenGLCapabilities() {
    _logUtil = null
    _CUSTOM_GL_SURFACE_VIEW = false
    _stringUtil = null
    _initialized = false
    _glVersionString = null
    _glShaderVersionString = null
    _shaderVersion = 0
    _glRenderer = null
    _glVendor = null
    _glExtensions = null
    _possiblyAccelerated = false
    _acceleratedString = null
    _maxTextureSize = 0
    _VERSION_1_0 = null
    _VERSION_1_1 = null
    _VERSION_2_0 = null
    _VERSION_3_0 = null
    _VERSION_3_1 = null
    _VERSION_3_2 = null
    _VERSION_HIGHER_THAN_EXISTS = null
    _VERSION_UNK = null
    _GL_EXT_GPU_SHADER_100 = null
    _GL_EXT_GPU_SHADER4 = null
    _glVersion = null
    _glInstanceVersion = null
    _glExtensionDrawTexture = false
    _glThreedDrawTexture = false
    _glExtensionGPUShader4 = false
    _glExtensionGPUShader100 = false
    _vertexBufferObjectSupport = false
        _logUtil = LogUtil.getInstance()
        _CUSTOM_GL_SURFACE_VIEW = true
        _stringUtil = StringUtil.getInstance()
        _initialized = false
        _glVersionString = _stringUtil.EMPTY_STRING
        _glShaderVersionString = _stringUtil.EMPTY_STRING
        _shaderVersion = 0
        _glRenderer = _stringUtil.EMPTY_STRING
        _glVendor = _stringUtil.EMPTY_STRING
        _glExtensions = _stringUtil.EMPTY_STRING
        _possiblyAccelerated = false
        _acceleratedString = _stringUtil.EMPTY_STRING
        _maxTextureSize = 64
        _VERSION_1_0 = "1.0"
        _VERSION_1_1 = "1.1"
        _VERSION_2_0 = "2.0"
        _VERSION_3_0 = "3.0"
        _VERSION_3_1 = "3.1"
        _VERSION_3_2 = "3.2"
        _VERSION_HIGHER_THAN_EXISTS = "999.999"
        _VERSION_UNK = "Unk"
        _GL_EXT_GPU_SHADER_100 = "GL_ARB_shading_language_100"
        _GL_EXT_GPU_SHADER4 = "GL_EXT_gpu_shader4"
        _glVersion = _glVersionString
        _glInstanceVersion = _VERSION_UNK
        _glExtensionDrawTexture = false
        _glThreedDrawTexture = false
        _glExtensionGPUShader4 = false
        _glExtensionGPUShader100 = false
        _vertexBufferObjectSupport = false
  }
    

    static getInstance() {
        return OpenGLCapabilities.instance
    }
    

    construct new() {
    super()
    initFields_OpenGLCapabilities()
    }
    

    isInitialized() {
        return _initialized
    }
    

    requireInitialization() {
    }
    

    initCapabilities(gl) {
        var METHOD_NAME = "initGLCapabilities"
        var jerror0 = Fiber.new {
            var features = Features.getInstance()
            var openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
            var openGLImageSpecificFactory = OpenGLImageSpecificFactory.getInstance()
            var stringBuffer = StringMaker.new()
            _glVersionString = gl.glGetString(GL10.GL_VERSION)
            var GL_SHADING_LANGUAGE_VERSION = 0x8b8c
            _glShaderVersionString = gl.glGetString(GL_SHADING_LANGUAGE_VERSION)
            if ((_glShaderVersionString == null)) {
                _glShaderVersionString = _stringUtil.EMPTY_STRING
            }
            var jerror1 = Fiber.new {
                if (((_glShaderVersionString != null) && (JR.indexOf(_glShaderVersionString, ".".bytes[0]) >= 0))) {
                    var startIndex = JR.lastIndexOf(_glShaderVersionString, " ".bytes[0])
                    if ((startIndex >= 0)) {
                        _glShaderVersionString = JR.substring(_glShaderVersionString, JR.i32(startIndex + 1))
                    }
                    _shaderVersion = Num.fromString(JR.replace(_glShaderVersionString, CommonSeps.getInstance().PERIOD, StringUtil.getInstance().EMPTY_STRING))
                }
            }.try()
            if (jerror1 != null) {
                var e = jerror1
                var commonStrings = CommonStrings.getInstance()
                _logUtil.put(commonStrings.EXCEPTION, this, METHOD_NAME, e)
            }
            _glRenderer = gl.glGetString(GL10.GL_RENDERER)
            _glVendor = gl.glGetString(GL10.GL_VENDOR)
            _glExtensions = gl.glGetString(GL10.GL_EXTENSIONS)
            if ((JR.indexOf(_glExtensions, _GL_EXT_GPU_SHADER_100) >= 0)) {
                _glExtensionGPUShader100 = true
            } else {
                _glExtensionGPUShader100 = false
            }
            if ((JR.indexOf(_glExtensions, _GL_EXT_GPU_SHADER4) >= 0)) {
                _glExtensionGPUShader4 = true
            } else {
                _glExtensionGPUShader4 = false
            }
            if ((_glRenderer == null)) {
                _glRenderer = _stringUtil.EMPTY_STRING
            }
            if ((JR.indexOf(JR.toLowerCase(_glRenderer), "pixelflinger") >= 0)) {
                _acceleratedString = "Probably Not for " + _glRenderer
                _possiblyAccelerated = false
            } else {
                _acceleratedString = "Probably for " + _glRenderer
                _possiblyAccelerated = true
            }
            _glExtensionDrawTexture = false
            if ((_glVersionString == null)) {
                _glVersionString = _stringUtil.EMPTY_STRING
                _glVersion = _VERSION_UNK
            } else if ((JR.indexOf(_glVersionString, " 1.0") >= 0)) {
                _glVersion = _VERSION_1_0
            } else if ((JR.indexOf(_glVersionString, " 1.1") >= 0)) {
                _glVersion = _VERSION_1_1
            } else {
                _glVersion = _VERSION_UNK
            }
            if ((gl is GL11)) {
                _glInstanceVersion = _VERSION_1_1
            } else if ((gl is GL10)) {
                _glInstanceVersion = _VERSION_1_0
            }
            if ((_glVendor == null)) {
                _glVendor = _stringUtil.EMPTY_STRING
            }
            if ((_glExtensions == null)) {
                _glExtensions = _stringUtil.EMPTY_STRING
            }
            if (_possiblyAccelerated) {
                PreLogUtil.put(StringMaker.new().append("VBO:?").appendboolean(((_glInstanceVersion == _VERSION_1_1))).append("||").appendboolean(this.isExtension(openGLFeatureFactory.OPENGL_VERTEX_BUFFER_OBJECT)).toString(), this, METHOD_NAME)
                if ((((_glInstanceVersion == _VERSION_1_1) || this.isExtension(openGLFeatureFactory.OPENGL_VERTEX_BUFFER_OBJECT)))) {
                    if (AndroidUtil.isAndroid()) {
                        PreLogUtil.put("VBO implementation was detected, but disabled by default for Android", this, METHOD_NAME)
                    } else {
                        PreLogUtil.put("VBO implementation was detected, but disabled for now", this, METHOD_NAME)
                    }
                }
            }
            var stringUtil = StringUtil.getInstance()
            if (features.isDefault(openGLFeatureFactory.OPENGL_AUTO_SELECT)) {
                if (_vertexBufferObjectSupport) {
                    openGLImageSpecificFactory.setImageFactory(OpenGLESGL11VBOImageFactory.new())
                } else {
                    stringBuffer.append("OpenGL is on but ")
                    stringBuffer.append(stringUtil.toString(openGLFeatureFactory.OPENGL_DRAW_TEXTURE))
                    stringBuffer.append(" was not available")
                    PreLogUtil.put(stringBuffer.toString(), this, METHOD_NAME)
                    openGLImageSpecificFactory.setImageFactory(OpenGLESGL10ImageFactory.new())
                }
            } else {
                stringBuffer.append(stringUtil.toString(openGLFeatureFactory.OPENGL_AUTO_SELECT))
                stringBuffer.append(" is not on")
                PreLogUtil.put(stringBuffer.toString(), this, METHOD_NAME)
                openGLImageSpecificFactory.setImageFactory(OpenGLESGL10ImageFactory.new())
            }
            var maxTextureSizeArray = List.filled(1, 0)
            gl.glGetIntegerv(GL10.GL_MAX_TEXTURE_SIZE, maxTextureSizeArray, 0)
            _maxTextureSize = maxTextureSizeArray[0]
            _initialized = true
        }.try()
        if (jerror0 != null) {
            var e = jerror0
            var commonStrings = CommonStrings.getInstance()
            _logUtil.put(commonStrings.EXCEPTION, this, METHOD_NAME, e)
        }
    }
    

    isExtension(gameFeature) {
        var index = JR.indexOf(_glExtensions, gameFeature.getName())
        if ((index >= 0)) {
            return true
        } else {
            return false
        }
    }
    

    isGlExtensionDrawTexture() {
        this.requireInitialization()
        return _glExtensionDrawTexture
    }
    

    isGlExtensionGPUShader100() {
        return _glExtensionGPUShader100
    }
    

    isGlExtensionGPUShader4() {
        this.requireInitialization()
        return _glExtensionGPUShader4
    }
    

    getGlVersion() {
        this.requireInitialization()
        return _glVersion
    }
    

    getGlVersionString() {
        this.requireInitialization()
        return _glVersionString
    }
    

    getGlShaderVersion() {
        this.requireInitialization()
        return _glShaderVersionString
    }
    

    isGlThreedDrawTexture() {
        this.requireInitialization()
        return _glThreedDrawTexture
    }
    

    getGlRenderer() {
        this.requireInitialization()
        return _glRenderer
    }
    

    isVertexBufferObjectSupport() {
        this.requireInitialization()
        return _vertexBufferObjectSupport
    }
    

    isTextureSizeValid(widthAndHeight) {
        this.requireInitialization()
        if ((_maxTextureSize >= widthAndHeight)) {
            return true
        }
        return false
    }
    

    toString() {
        var commonSeps = CommonSeps.getInstance()
        var stringBuffer = StringMaker.new()
        stringBuffer.append("GL_VERSION: ")
        stringBuffer.append(_glVersionString)
        stringBuffer.append(" GL_SHADING_LANGUAGE_VERSION: ")
        stringBuffer.append(_glShaderVersionString)
        stringBuffer.append(" GL_RENDERER: ")
        stringBuffer.append(_glRenderer)
        stringBuffer.append(" GL_VENDOR: ")
        stringBuffer.append(_glVendor)
        stringBuffer.append(commonSeps.NEW_LINE)
        stringBuffer.append(" Is Accelerated: ")
        stringBuffer.append(_acceleratedString)
        stringBuffer.append(commonSeps.NEW_LINE)
        stringBuffer.append(" VBO Support: ")
        stringBuffer.appendboolean(this.isVertexBufferObjectSupport())
        stringBuffer.append(commonSeps.NEW_LINE)
        stringBuffer.append(" Max Texture Size: ")
        stringBuffer.appendint(_maxTextureSize)
        stringBuffer.append(commonSeps.NEW_LINE)
        stringBuffer.append(" GL_EXTENSIONS: ")
        var jerror2 = Fiber.new {
            var tokenizer = Tokenizer.new(commonSeps.SPACE)
            var list = tokenizer.getTokensFromString(_glExtensions, BasicArrayListD.new())
            var size = list.size()
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index < size))) break
                stringBuffer.append(commonSeps.NEW_LINE)
                stringBuffer.append(_stringUtil.toString(list.objectArray[index]))
                }
            }
        }.try()
        if (jerror2 != null) {
            var e = jerror2
            var commonStrings = CommonStrings.getInstance()
            PreLogUtil.putOE(commonStrings.EXCEPTION, this, commonStrings.TOSTRING, e)
        }
        return stringBuffer.toString()
    }
}

import "../../../../javax/microedition/khronos/opengles/GL10" for GL10
import "../../../../javax/microedition/khronos/opengles/GL11" for GL11
import "../../../../org/allbinary/AndroidUtil" for AndroidUtil
import "../../../../org/allbinary/image/opengles/OpenGLESGL10ImageFactory" for OpenGLESGL10ImageFactory
import "../../../../org/allbinary/image/opengles/OpenGLESGL11VBOImageFactory" for OpenGLESGL11VBOImageFactory
import "../../../../org/allbinary/image/opengles/OpenGLImageSpecificFactory" for OpenGLImageSpecificFactory
import "../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/logic/string/tokens/Tokenizer" for Tokenizer
import "../../../../org/allbinary/logic/communication/log/PreLogUtil" for PreLogUtil
import "../../../../org/allbinary/game/configuration/feature/Features" for Features
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../java/lang/Integer" for Integer
import "./OpenGLFeatureFactory" for OpenGLFeatureFactory
import "./OpenGLFeature" for OpenGLFeature

