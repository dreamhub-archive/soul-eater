obj
	varrow
		icon = 'varrow.dmi'
		icon_state = ""
		density = 1
		New()
			spawn(50)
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
				var/mob/O = src.Gowner
				M.Arrow_Trap(O)
				del src
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Move()
		 var/K = new/obj/varrowtrail(src.loc)
		 K:dir = src.dir
		 ..()

obj
	varrowtrail
		icon = 'varrow.dmi'
		icon_state = "trail"
		layer = 4
		New()
			spawn(30)
			del src


mob
	proc
		Arrow_Trap(mob/M)
			spawn(5)
				if(src)
					var/damage = M.soulp * 2.75 - src.soulp / 2.15
					if(damage <= 1)
						damage = 1
					if(src.npc)
						return
					src.damage("[damage]")
					src.overlays += 'ArrowTrap.dmi'
					src.health -= damage
					src.frozen = 1
					sleep(35)
					src.overlays -= 'ArrowTrap.dmi'
					M.incd1 = 0
					src.frozen = 0
					src.DeathCheck(M)