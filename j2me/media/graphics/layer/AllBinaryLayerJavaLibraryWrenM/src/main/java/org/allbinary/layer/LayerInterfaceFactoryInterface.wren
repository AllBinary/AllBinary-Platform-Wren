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
// package org.allbinary.layer

import "../../../allbinary_java" for JObject, JException, JR, Exception

class LayerInterfaceFactoryInterface is JObject {
    

    getNextInstance(hashtable, x, y, z) {
        Fiber.abort(JR.exception("AbstractMethodError", "getNextInstance"))
    }
}

import "../../../org/allbinary/util/ABHashtable" for ABHashtable
import "./AllBinaryLayer" for AllBinaryLayer

