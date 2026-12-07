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
// package org.allbinary.business.user.role

import "../../../../../allbinary_java" for JObject, JException, JR

class BasicUserRole is JObject {
  javaClassName { "org.allbinary.business.user.role.BasicUserRole" }

  m_int_RoleId { _m_int_RoleId }
  m_int_RoleId=(value) { _m_int_RoleId = value }
  role { _role }
  role=(value) { _role = value }
  displayValue { _displayValue }
  displayValue=(value) { _displayValue = value }
  sessionTimeout { _sessionTimeout }
  sessionTimeout=(value) { _sessionTimeout = value }
  sessionInactivityTimeout { _sessionInactivityTimeout }
  sessionInactivityTimeout=(value) { _sessionInactivityTimeout = value }

  initDefaults_BasicUserRole() {
    _m_int_RoleId = 0
    _role = null
    _displayValue = null
    _sessionTimeout = 0
    _sessionInactivityTimeout = 0
  }
  initFields_BasicUserRole() {
        
        
        
        
        
  }
    
    construct new(aRole, a_int_RoleId, aSessionTimeout, aSessionInactivityTimeout) {
    initDefaults_BasicUserRole()
        if (true) {
        var jdelegated = [aRole, aRole, a_int_RoleId, aSessionTimeout, aSessionInactivityTimeout]
        var aRole = jdelegated[0]
        var aDisplayValue = jdelegated[1]
        var a_int_RoleId = jdelegated[2]
        var aSessionTimeout = jdelegated[3]
        var aSessionInactivityTimeout = jdelegated[4]
        super()
        initFields_BasicUserRole()
        _m_int_RoleId = a_int_RoleId
        _role = aRole
        _displayValue = aDisplayValue
        _sessionTimeout = aSessionTimeout
        _sessionInactivityTimeout = aSessionInactivityTimeout
        BasicUserRoles.getInstance().roleVector.add(this)
    }
    }
    
    construct new(aRole, aDisplayValue, a_int_RoleId, aSessionTimeout, aSessionInactivityTimeout) {
    initDefaults_BasicUserRole()
        super()
        initFields_BasicUserRole()
        _m_int_RoleId = a_int_RoleId
        _role = aRole
        _displayValue = aDisplayValue
        _sessionTimeout = aSessionTimeout
        _sessionInactivityTimeout = aSessionInactivityTimeout
        BasicUserRoles.getInstance().roleVector.add(this)
    }
    

    getRoleId() {
        return _m_int_RoleId
    }
    

    getRole() {
        return _role
    }
    

    getSessionTimeout() {
        return _sessionTimeout
    }
    

    getSessionInactivityTimeout() {
        return _sessionInactivityTimeout
    }
    

    equals(basicUserRole) {
        if ((this.getRoleId() == basicUserRole.getRoleId())) {
            return true
        }
        return false
    }
    

    toString() {
        return this.getRole()
    }
}

import "./BasicUserRoles" for BasicUserRoles

