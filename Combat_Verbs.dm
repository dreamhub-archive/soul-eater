mob
	verb
		Punch(mob/M in get_step(src,dir))
			set category = "Battle"
			if(src.punching)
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
			if(!usr.punching)
				if(usr.indemon)
					var/damage = round(usr.str * 3.65 - M.def / 1.35)
					if(damage <= 0)
						damage = 1
					M.damage("[damage]")
					flick("punch",src)
					M.health -= damage
					if(M.client)
						M.DeathCheck(usr)
					usr.punching = 1
					sleep(9)
					usr.punching = 0
				if(usr.invector)
					var/damage = round(usr.str * 2.55 - M.def / 1.35)
					if(damage <= 0)
						damage = 1
					M.damage("[damage]")
					flick("punch",src)
					M.health -= damage
					if(M.client)
						M.DeathCheck(usr)
					usr.punching = 1
					sleep(9)
					usr.punching = 0
				if(!usr.indemon&&!usr.invector)
					var/damage = round(usr.str * 1.65 - M.def / 1.35)
					if(damage <= 0)
						damage = 1
					M.damage("[damage]")
					flick("punch",src)
					M.health -= damage
					if(M.client)
						M.DeathCheck(usr)
					usr.punching = 1
					sleep(9)
					usr.punching = 0
mob
	verb
		Kick(mob/M in get_step(src,dir))
			set category = "Battle"
			if(src.kicking)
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
			if(!usr.kicking)
				if(usr.indemon)
					var/damage = round(usr.str * 3.65 - M.def / 1.35)
					if(damage <= 0)
						damage = 1
					M.damage("[damage]")
					flick("kick",src)
					M.health -= damage
					if(M.client)
						M.DeathCheck(usr)
					usr.kicking = 1
					sleep(9)
					usr.kicking = 0
				if(usr.invector)
					var/damage = round(usr.str * 2.55 - M.def / 1.35)
					if(damage <= 0)
						damage = 1
					M.damage("[damage]")
					flick("kick",src)
					M.health -= damage
					if(M.client)
						M.DeathCheck(usr)
					usr.kicking = 1
					sleep(9)
					usr.kicking = 0
				if(!usr.indemon&&!usr.invector)
					var/damage = round(usr.str * 1.65 - M.def / 1.35)
					if(damage <= 0)
						damage = 1
					M.damage("[damage]")
					flick("kick",src)
					M.health -= damage
					if(M.client)
						M.DeathCheck(usr)
					usr.kicking  = 1
					sleep(9)
					usr.kicking = 0






mob
	proc/DeathCheck(mob/M as mob)
		if(src.health <= 0)
			M <<"<b><font color = blue>You killed [src]!"
			if(src.npcenemy)
				M.exp += src.expgain
				M.level_up()
				if(src.iskishin)
					var/obj/A = new/obj/kishin_soul
					A.loc = M
				if(src.sid == 1&&M.inquest3 == 1)
					M << "<b><font color = red>Youve Defeated Sid and completed the quest you gain some exp and statpoints!"
					M.exp += rand(10,32)
					world.SetMedal("Defeat Sid", M, "Sasuke3232.SEN", "ckclan")
					M.statpoints += rand(1,5)
					M.inquest3 = 0
					M.questing = 0
					M.level_up()
				if(src.blair == 1&&M.inquest5 == 1)
					M << "<b><font color = red>Youve Defeated Blair and completed the quest you gain some exp and statpoints!"
					M.exp += rand(26,67)
					M.statpoints += rand(6,9)
					M.inquest5 = 0
					M.questing = 0
					var/obj/A = new/obj/cat_soul
					A.loc = M
					M.level_up()
				if(src.pyramid == 1&&M.inquest7 == 1)
					M << "<b><font color = red>Youve Defeated The Pharoh and completed the quest you gain some exp and statpoints!"
					M.exp += rand(37,135)
					M.statpoints += rand(9,13)
					M.inquest7 = 0
					M.questing = 0
					M.level_up()
				del src
			if(src && src.player)
				world <<"<b><font color = blue>[M] has killed [src]!"
				src.deaths += 1
				M.pkills += 1
				src.weaponon = 0
				src.health = src.mhealth
				src.soul = src.msoul
				src.UpdateHealth()
				src.UpdateSoul()
				src.overlays -= 'ArrowTrap.dmi'
				src.frozen = 0
				M.incd1 = 0
				M.incd2 = 0
				M.incd3 = 0
				M.incd4 = 0
				src.incd1 = 0
				src.frozen = 0
				src.incd2 = 0
				src.incd3 = 0
				src.incd4 = 0
				src.slashing = 0
				src.indemon = 0
				src.weaponon = 0
				src.overlays -= 'demon.dmi'
				src.overlays -= 'Guns.dmi'
				src.overlays -= 'Ninja.dmi'
				src.overlays -= 'Scythe.dmi'
				src.overlays -= 'vblade.dmi'
				src.overlays -= 'Dagger.dmi'
				src.overlays -= 'Sword.dmi'
				src.punching = 0
				src.kicking = 0
				src.verbs -= new/mob/kid/verb/shoot
				src.verbs -= new/mob/tsubaki/verb/shuriken
				src.verbs -= new/mob/kid/verb/death_cannon
				src.verbs -= new/mob/tsubaki/verb/demon_blade
				src.verbs -= new/mob/tsubaki/verb/demon_slash
				src.verbs -= new/mob/soul/verb/sslash
				src.verbs -= new/mob/soul/verb/scythe_throw
				src.verbs -= new/mob/soul/verb/sslash
				src.verbs -= new/mob/soul/verb/scythe_throw
				if(src.class == "Meister"||src.class == "Weapon"||src.class == "Kishin"||src.class == "Immortal"||src.class == "Witch"||src.class == "Black Blood User")
					src.loc = locate(27,65,2)
			else
				src <<"<b><font color = blue>You have been killed by [M]!"
				del(src)


















mob
	verb
		Help()
			winshow(usr, "Help", 1)//Shows the Skill Tree Window

mob
	verb
		Save_Game()
			usr.Save()

		Rest()
			set category = "Combat"
			if(usr.kicking)
				return
			if(usr.slashing)
				usr << "<b><font color = blue>In Cooldown!"
				return
			if(usr.punching)
				usr << "<b><font color = blue>In Cooldown!"
				return
			if(!usr.resting)
				if(usr.health >= usr.mhealth&&usr.soul >= usr.msoul)
					usr << "<b><font color = blue>No Need to Rest"
					return
			else
				usr<<"<b><font color = blue>You begin to rest."
				usr.resting=1
				usr.frozen = 1
				usr.kicking = 1
				usr.slashing = 1
				usr.incd1 = 1
				usr.incd2 = 1
				usr.incd3 = 1
				usr.incd4 = 1
				usr.icon_state = "rest"
				sleep(70)
				if(usr.resting == 1)
					if(usr.health < usr.mhealth)
						usr.health = usr.mhealth
					if(usr.soul < usr.msoul)
						usr.soul = usr.msoul
					usr << "<b><font color = blue>You have finished resting."
					usr.resting=1
					usr.frozen = 0
					usr.kicking = 0
					usr.slashing = 0
					usr.incd1 = 0
					usr.incd2 = 0
					usr.incd3 = 0
					usr.incd4 = 0
					usr.icon_state = ""
					return