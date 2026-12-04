/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.layer.unit

import "../../../../../allbinary_java" for JObject, JException, JR

class UnitWaypointStrings is JObject {
    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = UnitWaypointStrings.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  PATHING { _PATHING }
  PATHING=(value) { _PATHING = value }
  WANDERING { _WANDERING }
  WANDERING=(value) { _WANDERING = value }
  THINKING { _THINKING }
  THINKING=(value) { _THINKING = value }
  THINKING_ABOUT_TARGET { _THINKING_ABOUT_TARGET }
  THINKING_ABOUT_TARGET=(value) { _THINKING_ABOUT_TARGET = value }
  TARGET { _TARGET }
  TARGET=(value) { _TARGET = value }
  KILL { _KILL }
  KILL=(value) { _KILL = value }
  STOP { _STOP }
  STOP=(value) { _STOP = value }
  WAYPOINT_DESTROYED_SHORT { _WAYPOINT_DESTROYED_SHORT }
  WAYPOINT_DESTROYED_SHORT=(value) { _WAYPOINT_DESTROYED_SHORT = value }
  WAYPOINT_DESTROYED { _WAYPOINT_DESTROYED }
  WAYPOINT_DESTROYED=(value) { _WAYPOINT_DESTROYED = value }
  ALL_VISITED_SHORT { _ALL_VISITED_SHORT }
  ALL_VISITED_SHORT=(value) { _ALL_VISITED_SHORT = value }
  ALL_VISITED { _ALL_VISITED }
  ALL_VISITED=(value) { _ALL_VISITED = value }
  ALREADY_THERE_SHORT { _ALREADY_THERE_SHORT }
  ALREADY_THERE_SHORT=(value) { _ALREADY_THERE_SHORT = value }
  ALREADY_THERE { _ALREADY_THERE }
  ALREADY_THERE=(value) { _ALREADY_THERE = value }
  NEXT_PATH_NODE { _NEXT_PATH_NODE }
  NEXT_PATH_NODE=(value) { _NEXT_PATH_NODE = value }
  u_ALL_VISITED_SHORT { _u_ALL_VISITED_SHORT }
  u_ALL_VISITED_SHORT=(value) { _u_ALL_VISITED_SHORT = value }
  u_ALREADY_THERE_SHORT { _u_ALREADY_THERE_SHORT }
  u_ALREADY_THERE_SHORT=(value) { _u_ALREADY_THERE_SHORT = value }
  VISITED_MOST_OF_THE_PATH { _VISITED_MOST_OF_THE_PATH }
  VISITED_MOST_OF_THE_PATH=(value) { _VISITED_MOST_OF_THE_PATH = value }
  RETURNING_AS_WAYPOINT_PATH_LIST { _RETURNING_AS_WAYPOINT_PATH_LIST }
  RETURNING_AS_WAYPOINT_PATH_LIST=(value) { _RETURNING_AS_WAYPOINT_PATH_LIST = value }

  initFields_UnitWaypointStrings() {
    _PATHING = null
    _WANDERING = null
    _THINKING = null
    _THINKING_ABOUT_TARGET = null
    _TARGET = null
    _KILL = null
    _STOP = null
    _WAYPOINT_DESTROYED_SHORT = null
    _WAYPOINT_DESTROYED = null
    _ALL_VISITED_SHORT = null
    _ALL_VISITED = null
    _ALREADY_THERE_SHORT = null
    _ALREADY_THERE = null
    _NEXT_PATH_NODE = null
    _u_ALL_VISITED_SHORT = null
    _u_ALREADY_THERE_SHORT = null
    _VISITED_MOST_OF_THE_PATH = null
    _RETURNING_AS_WAYPOINT_PATH_LIST = null
        _PATHING = "Pathing"
        _WANDERING = "Order?"
        _THINKING = "Thinking"
        _THINKING_ABOUT_TARGET = "Hmmm"
        _TARGET = "Target"
        _KILL = "Kill!"
        _STOP = "Stop"
        _WAYPOINT_DESTROYED_SHORT = "Uh Oh"
        _WAYPOINT_DESTROYED = "Waypoint Destroyed"
        _ALL_VISITED_SHORT = "Arrived"
        _ALL_VISITED = "All Visited"
        _ALREADY_THERE_SHORT = "Again?"
        _ALREADY_THERE = "Already There"
        _NEXT_PATH_NODE = JR.str(CommonLabels.getInstance().NEXT) + " Path Node"
        _u_ALL_VISITED_SHORT = " Arrived"
        _u_ALREADY_THERE_SHORT = " Again?"
        _VISITED_MOST_OF_THE_PATH = " visited most of the path"
        _RETURNING_AS_WAYPOINT_PATH_LIST = " returning as waypointPathsList was runningWaypointPathList"
  }

  construct new() {
    super()
    initFields_UnitWaypointStrings()
  }
    

    static getInstance() {
        return UnitWaypointStrings.instance
    }
}

import "../../../../../org/allbinary/string/CommonLabels" for CommonLabels

