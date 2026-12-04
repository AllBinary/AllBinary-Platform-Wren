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
// package org.allbinary.logic.util.event.handler

import "../../../../../../allbinary_java" for JObject, JException, JR, Exception

class BasicEventHandlerInterface is JObject {
    

    addListenerInterface(eventListenerInterface) {
        Fiber.abort(JR.exception("AbstractMethodError", "addListenerInterface"))
    }
    

    addListeners(basicArrayList) {
        Fiber.abort(JR.exception("AbstractMethodError", "addListeners"))
    }
    

    fireEvent(eventObject) {
        Fiber.abort(JR.exception("AbstractMethodError", "fireEvent"))
    }
    

    removeAllListeners() {
        Fiber.abort(JR.exception("AbstractMethodError", "removeAllListeners"))
    }
    

    removeListener(eventListenerInterface) {
        Fiber.abort(JR.exception("AbstractMethodError", "removeListener"))
    }
}

import "../../../../../../org/allbinary/logic/util/event/AllBinaryEventObject" for AllBinaryEventObject
import "../../../../../../org/allbinary/logic/util/event/EventListenerInterface" for EventListenerInterface
import "../../../../../../org/allbinary/util/BasicArrayList" for BasicArrayList

