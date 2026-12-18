obj
 var
  owner
  Gowner
  hitonce
mob
	kid
		verb
			shoot()
				set category = "Battle"
				if(usr.nopvp)
					return
				if(!usr.incd1)
					usr.incd1 = 1
					flick("shoot",usr)
					var/K = new/obj/bullet1(usr.loc)
					K:Gowner = usr
					K:dir = usr.dir
					walk(K,usr.dir)
					sleep(5)
					usr.incd1 = 0



obj
	bullet1
		icon = 'Bullet.dmi'
		icon_state = ""
		density = 1
		New()
			spawn(70)
			del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/OO = src.Gowner
				if(M == src.Gowner)
					del src
					return
				if(M.npc)
					del src
					return
				if(src.hitonce)
					M.DeathCheck(OO)
					del src
				var/mob/O = src.Gowner
				var/damage = round(O.soulp * 1.85 - M.soulp)
				if(damage < 1)
					damage = 1
				M.health -= damage
				M.damage("[damage]")
				M.DeathCheck(O)
				src.hitonce = 1
				del src
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
mob
	kid
		verb
			death_cannon()
				set category = "Battle"
				set name = "Death Cannon"
				if(usr.nopvp)
					return
				if(!usr.incd2)
					usr.incd2 = 1
					flick("shoot2",usr)
					sleep(3)
					var/K = new/obj/Cannon(usr.loc)
					K:Gowner = usr
					K:dir = usr.dir
					walk(K,usr.dir)
					sleep(35)
					usr.incd2 = 0



obj
	Cannon
		icon = 'Cannon.dmi'
		icon_state = ""
		density = 1
		New()
			spawn(30)
			del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/OO = src.Gowner
				if(M == src.Gowner)
					del src
					return
				if(M.npc)
					del src
					return
				if(src.hitonce)
					M.DeathCheck(OO)
					del src
				var/mob/O = src.Gowner
				var/damage = round(O.soulp * 2.75 - M.soulp)
				if(damage < 1)
					damage = 1
				M.health -= damage
				M.damage("[damage]")
				M.DeathCheck(O)
				src.hitonce = 1
				del src
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Move()
		 var/K = new/obj/CannonTrail(src.loc)
		 K:dir = src.dir
		 ..()

obj
	CannonTrail
		icon = 'Cannon.dmi'
		icon_state = "trail"
		layer = 4
		New()
			spawn(10)
			del src

mob
	soul
		verb
			Slash(mob/M in get_step(src,dir))
				set category = "Battle"
				if(src.slashing)
					return
				if(M.npc)
					return
				if(src.nopvp)
					src << "Noob, Dont attack in a no-pvp zone"
					return
				if(M.health <= 0)
					src << "They're already dead."
					M.DeathCheck(src)
					return
				if(!usr.slashing)
					var/damage = round(usr.str * 2.10 - M.def / 1.15)
					if(damage <= 0)
						damage = 1
					M.damage("[damage]")
					flick("punch",src)
					M.health -= damage
					if(M.client)
						M.DeathCheck(usr)
					usr.slashing = 1
					sleep(9)
					usr.slashing = 0




			sslash()
				set category = "Battle"
				set name = "Witch Hunter!"
				if(usr.nopvp)
					usr <<"<b><font color = blue>No Pvp Skills In This Area!"
					return
				if(usr.soul <= 34)
					usr <<"<b><b><font color = blue>Not Enough Soul Energy!"
					return
				if(incd3 == 1)
					usr<<"<b><b><font color = blue>Wait for cooldown!"
					return
				else
					view(8) << "<b><font color = red>[usr]: Soul Resonance, WITCH HUNTER!"
					if(usr.dir == NORTH)
						var/obj/Soul/A = new /obj/Soul/
						var/obj/Soul1/B = new /obj/Soul1/
						var/obj/Soul2/C = new /obj/Soul2/
						A.loc = locate(usr.x, usr.y, usr.z)
						B.loc = locate(usr.x+1, usr.y, usr.z)
						C.loc = locate(usr.x-1, usr.y, usr.z)
						A.dir = NORTH
						B.dir = NORTH
						C.dir = NORTH
						A.Gowner = usr
						B.Gowner = usr
						C.Gowner = usr
						walk(A,NORTH)
						walk(C,NORTH)
						walk(B,NORTH)
					if(usr.dir == SOUTH)
						var/obj/Soul/A = new /obj/Soul/
						var/obj/Soul1/B = new /obj/Soul1/
						var/obj/Soul2/C = new /obj/Soul2/
						A.loc = locate(usr.x, usr.y, usr.z)
						B.loc = locate(usr.x-1, usr.y, usr.z)
						C.loc = locate(usr.x+1, usr.y, usr.z)
						A.dir = SOUTH
						B.dir = SOUTH
						C.dir = SOUTH
						A.Gowner = usr
						B.Gowner = usr
						C.Gowner = usr
						walk(A,SOUTH)
						walk(C,SOUTH)
						walk(B,SOUTH)
					if(usr.dir == WEST)
						var/obj/Soul/A = new /obj/Soul/
						var/obj/Soul1/B = new /obj/Soul1/
						var/obj/Soul2/C = new /obj/Soul2/
						A.loc = locate(usr.x, usr.y, usr.z)
						B.loc = locate(usr.x, usr.y+1, usr.z)
						C.loc = locate(usr.x, usr.y-1, usr.z)
						A.dir = WEST
						B.dir = WEST
						C.dir = WEST
						A.Gowner = usr
						B.Gowner = usr
						C.Gowner = usr
						walk(A,WEST)
						walk(C,WEST)
						walk(B,WEST)
					if(usr.dir == EAST)
						var/obj/Soul/A = new /obj/Soul/
						var/obj/Soul1/B = new /obj/Soul1/
						var/obj/Soul2/C = new /obj/Soul2/
						A.loc = locate(usr.x, usr.y, usr.z)
						B.loc = locate(usr.x, usr.y-1, usr.z)
						C.loc = locate(usr.x, usr.y+1, usr.z)
						A.dir = EAST
						B.dir = EAST
						C.dir = EAST
						A.Gowner = usr
						B.Gowner = usr
						C.Gowner = usr
						walk(A,EAST)
						walk(C,EAST)
						walk(B,EAST)
					usr.incd3 = 1
					usr.soul -= 35
					sleep(60)
					usr.incd3 = 0

mob
	soul
		verb
			scythe_throw()
				set category = "Battle"
				set name = "Throw Scythe"
				if(usr.nopvp)
					return
				if(!usr.incd1)
					usr.incd1 = 1
					usr.overlays -= 'Scythe.dmi'
					flick("punch",usr)
					var/K = new/obj/tscythe(usr.loc)
					K:Gowner = usr
					K:dir = usr.dir
					walk(K,usr.dir)
					sleep(70)
					usr.incd1 = 0
					usr.overlays += 'Scythe.dmi'



obj
	tscythe
		icon = 'Scythe.dmi'
		icon_state = "throw"
		density = 1
		New()
			spawn(30)
			del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/OO = src.Gowner
				if(M == src.Gowner)
					del src
					return
				if(M.npc)
					del src
					return
				if(src.hitonce)
					M.DeathCheck(OO)
					del src
				var/mob/O = src.Gowner
				var/damage = round(O.str * 1.75 - M.def)
				if(damage < 1)
					damage = 1
				M.health -= damage
				M.damage("[damage]")
				M.DeathCheck(O)
				src.hitonce = 1
				del src
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

obj
	Soul
		icon = 'SoulEater2.dmi'
		icon_state = ""
		density = 1
		New()
			spawn(70)
			del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
					del src
					return
				if(M.npc)
					del src
					return
				if(src.hitonce)
					del src
					return
				src.hitonce = 1
				var/mob/O = src.Gowner
				var/damage = round(O.soulp * 2.75 - M.soulp)
				if(damage < 1)
					damage = 1
				M.health -= damage
				M.damage("[damage]")
				M.DeathCheck(O)
				del src
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)




obj
	Soul1
		icon = 'SoulEater2.dmi'
		icon_state = "1"
		density = 1
		New()
			spawn(70)
			del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
					del src
					return
				if(M.npc)
					del src
					return
				if(src.hitonce)
					del src
					return
				src.hitonce = 1
				var/mob/O = src.Gowner
				var/damage = round(O.soulp * 2.75 - M.soulp)
				if(damage < 1)
					damage = 1
				M.health -= damage
				M.damage("[damage]")
				M.DeathCheck(O)
				del src
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)



obj
	Soul2
		icon = 'SoulEater2.dmi'
		icon_state = "2"
		density = 1
		New()
			spawn(70)
			del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
					del src
					return
				if(M.npc)
					del src
					return
				if(src.hitonce)
					del src
					return
				src.hitonce = 1
				var/mob/O = src.Gowner
				var/damage = round(O.soulp * 2.75 - M.soulp)
				if(damage < 1)
					damage = 1
				M.health -= damage
				M.damage("[damage]")
				M.DeathCheck(O)
				del src
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
mob
	tsubaki
		verb
			shuriken()
				set category = "Battle"
				if(usr.nopvp)
					return
				if(!usr.incd1)
					usr.incd1 = 1
					flick("punch",usr)
					var/K = new/obj/shuriken(usr.loc)
					K:Gowner = usr
					K:dir = usr.dir
					walk(K,usr.dir)
					sleep(15)
					usr.incd1 = 0
		verb
			demon_blade()
				set category = "Battle"
				if(usr.nopvp)
					return
				if(!usr.indemon)
					usr.indemon = 1
					usr.overlays += 'demon.dmi'
					usr.overlays -= 'Ninja.dmi'
				else
					usr.indemon = 0
					usr.overlays -= 'demon.dmi'
					usr.overlays += 'Ninja.dmi'


		verb
			demon_slash(mob/M in get_step(src,dir))
				set category = "Battle"
				set name = "Slash"
				if(src.slashing)
					return
				if(M.npc)
					return
				if(src.nopvp)
					src << "Noob, Dont attack in a no-pvp zone"
					return
				if(M.health <= 0)
					src << "They're already dead."
					M.DeathCheck(src)
					return
				if(usr.slashing)
					var/damage = round(usr.str * 2.70 - M.def / 1.15)
					if(damage <= 0)
						damage = 1
					M.damage("[damage]")
					flick("slash",src)
					M.health -= damage
					if(M.client)
						M.DeathCheck(usr)
					usr.slashing = 1
					sleep(9)
					usr.slashing = 0
obj
	shuriken
		icon = 'Weapon3.dmi'
		icon_state = ""
		density = 1
		New()
			spawn(70)
			del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				var/mob/OO = src.Gowner
				if(M == src.Gowner)
					del src
					return
				if(M.npc)
					del src
					return
				if(src.hitonce)
					M.DeathCheck(OO)
					del src
				src.hitonce = 1
				var/mob/O = src.Gowner
				var/damage = round(O.str * 2.0 - M.def)
				if(damage < 1)
					damage = 1
				M.health -= damage
				M.damage("[damage]")
				M.DeathCheck(O)
				del src
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

mob
	dagger
		verb
			back_stab(mob/M in oview(3))
				set category = "Battle"
				set name = "Back Stab"
				if(usr.nopvp)
					return
				if(M.npc)
					return
				if(!usr.incd1)
					view(8) << "<b>[usr]: Back Stab!"
					usr.incd1 = 1
					if(M.dir == SOUTH)
						usr.loc=locate(M.x,M.y+1,M.z)
						flick("punch",usr)
					if(M.dir == NORTH)
						usr.loc=locate(M.x,M.y-1,M.z)
						flick("punch",usr)
					if(M.dir == WEST)
						usr.loc=locate(M.x+1,M.y,M.z)
						flick("punch",usr)
					if(M.dir == EAST)
						usr.loc=locate(M.x-1,M.y,M.z)
						flick("punch",usr)
					sleep(2)
					var/damage = usr.str * 2.15 - M.def / 1.55
					M.health -= damage
					M.damage("[damage]")
					M.DeathCheck(usr)
					sleep(30)
					usr.incd1 = 0
			multi_slash(mob/M in oview(3))
				set category = "Battle"
				set name = "Multi Slash"
				if(usr.nopvp)
					return
				if(M.npc)
					return
				if(!usr.incd2)
					view(8) << "<b>[usr]: Multi Slash!"
					usr.incd2 = 1
					usr.loc=locate(M.x,M.y+1,M.z)
					flick("punch",usr)
					sleep(1)
					var/damage = usr.str * 1.15 - M.def / 2
					M.health -= damage
					M.damage("[damage]")
					M.DeathCheck(usr)
					sleep(3)
					usr.loc=locate(M.x+1,M.y,M.z)
					flick("punch",usr)
					sleep(1)
					M.health -= damage
					M.damage("[damage]")
					M.DeathCheck(usr)
					sleep(3)
					usr.loc=locate(M.x,M.y-1,M.z)
					flick("punch",usr)
					sleep(1)
					M.health -= damage
					M.damage("[damage]")
					M.DeathCheck(usr)
					sleep(3)
					usr.loc=locate(M.x-1,M.y,M.z)
					flick("punch",usr)
					sleep(1)
					M.health -= damage
					M.damage("[damage]")
					M.DeathCheck(usr)
					sleep(30)
					usr.incd2 = 0

mob
	sword
		verb
			double_slash(mob/M in oview(3))
				set category = "Battle"
				set name = "Double Slash"
				if(usr.nopvp)
					return
				if(M.npc)
					return
				if(!usr.incd1)
					view(8) << "<b>[usr]: Double Slash!"
					usr.incd1 = 1
					usr.loc=locate(M.x,M.y+1,M.z)
					flick("punch",usr)
					var/damage = usr.str * 1.55 - M.def / 1.70
					M.health -= damage
					M.damage("[damage]")
					M.DeathCheck(usr)
					sleep(5)
					flick("slash",usr)
					M.health -= damage
					M.damage("[damage]")
					M.DeathCheck(usr)
					sleep(30)
					usr.incd1 = 0
			flying_strike(mob/M in oview(3))
				set category = "Battle"
				set name = "Flying Strike"
				if(usr.nopvp)
					return
				if(M.npc)
					return
				if(!usr.incd2)
					view(8) << "<b>[usr]: Flying Strike!"
					usr.incd2 = 1
					step_to(usr,M,1)
					flick("punch",usr)
					sleep(5)
					var/damage = usr.str * 2.15 - M.def / 2
					M.health -= damage
					M.damage("[damage]")
					M.DeathCheck(usr)
					sleep(30)
					usr.incd2 = 0