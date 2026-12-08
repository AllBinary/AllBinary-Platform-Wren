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
// package org.allbinary.logic.system.security.crypt.jcehelper

import "../../../../../../../allbinary_java" for JObject, JException, JR, Exception

class AbCrypt is JObject {
  javaClassName { "org.allbinary.logic.system.security.crypt.jcehelper.AbCrypt" }

  tsUtil { _tsUtil }
  tsUtil=(value) { _tsUtil = value }
  secretComposite { _secretComposite }
  secretComposite=(value) { _secretComposite = value }
  algorithm { _algorithm }
  algorithm=(value) { _algorithm = value }

  initZeroes_AbCrypt() {
    _tsUtil = null
    _secretComposite = null
    _algorithm = null
  }
  initFields_AbCrypt() {
        _tsUtil = TsUtil.getInstance()
        _secretComposite = BaseSecretComposite.NULL_SECRET_COMPOSITE
        
  }
    
    construct new(algorithm) {
    initZeroes_AbCrypt()
        super()
        initFields_AbCrypt()
        _algorithm = algorithm
    }
    

    init(keyAsString) {
        var commonStrings = CommonStrings.getInstance()
        var jerror0 = Fiber.new {
            var jerror1 = Fiber.new {
                Security.addProvider(BouncyCastleProvider.new())
            }.try()
            if (jerror1 != null) {
                var e = JR.caught(jerror1)
                PreLogUtil.putOE(commonStrings.EXCEPTION, this, commonStrings.INIT, e)
            }
            var key = _tsUtil.getByteArray(keyAsString)
            var keySpec = KeySpecFactory.getInstance().getInstance(_algorithm, key)
            var keyFactory = SecretKeyFactory.getInstance(_algorithm)
            var secretKey = keyFactory.generateSecret(keySpec)
            var cipher = Cipher.getInstance(_algorithm)
            _secretComposite = SecretComposite.new(secretKey, cipher, key)
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            PreLogUtil.putOE("init Failed", this, commonStrings.INIT, e)
        }
    }
    

    encrypt(array) {
        var jerror2 = Fiber.new {
            return JR.methodReturn(_secretComposite.encrypt(array))
        }.try()
        if (jerror2 != null && !JR.isMethodReturn(jerror2)) {
            var e = JR.caught(jerror2)
            PreLogUtil.putOE("Encrypt Failed", this, "encrypt", e)
            return NullUtil.getInstance().NULL_BYTE_ARRAY
        }
        if (JR.isMethodReturn(jerror2)) return jerror2.value
    }
    

    decrypt(array) {
        var jerror3 = Fiber.new {
            return JR.methodReturn(_secretComposite.decrypt(array))
        }.try()
        if (jerror3 != null && !JR.isMethodReturn(jerror3)) {
            var e = JR.caught(jerror3)
            PreLogUtil.putOE("decrypt Failed", this, "decrypt", e)
            return NullUtil.getInstance().NULL_BYTE_ARRAY
        }
        if (JR.isMethodReturn(jerror3)) return jerror3.value
    }
}

import "../../../../../../../java/security/Security" for Security
import "../../../../../../../javax/crypto/Cipher" for Cipher
import "../../../../../../../javax/crypto/SecretKeyFactory" for SecretKeyFactory
import "../../../../../../../org/allbinary/TsUtil" for TsUtil
import "../../../../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../../../../org/allbinary/logic/communication/log/PreLogUtil" for PreLogUtil
import "../../../../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../../../../org/bouncycastle/jce/provider/BouncyCastleProvider" for BouncyCastleProvider
import "./BaseSecretComposite" for BaseSecretComposite
import "./KeySpecFactory" for KeySpecFactory
import "./SecretComposite" for SecretComposite

