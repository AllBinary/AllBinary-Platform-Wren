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

class Aggression is JObject {
  ram { _ram }
  ram=(value) { _ram = value }
  projectile { _projectile }
  projectile=(value) { _projectile = value }
  drops { _drops }
  drops=(value) { _drops = value }

  initFields_Aggression() {
    _ram = null
    _projectile = null
    _drops = null
        _ram = SmallIntegerSingletonFactory.getInstance().getAt(0)
        _projectile = SmallIntegerSingletonFactory.getInstance().getAt(0)
        _drops = SmallIntegerSingletonFactory.getInstance().getAt(0)
  }
    

    construct new(ram, projectile, drops) {
    super()
    initFields_Aggression()
        this.setRam(ram)
        this.setProjectile(projectile)
        this.setDrops(drops)
    }
    

    getRam() {
        return _ram
    }
    

    setRam(ram) {
        _ram = ram
    }
    

    getProjectile() {
        return _projectile
    }
    

    setProjectile(projectile) {
        _projectile = projectile
    }
    

    getDrops() {
        return _drops
    }
    

    setDrops(drops) {
        _drops = drops
    }
}

import "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../java/lang/Integer" for Integer

