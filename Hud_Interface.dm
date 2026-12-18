obj
	Interface1
		name = "Interface"
		icon = 'Hud.dmi'
		screen_loc = "3,1"
		icon_state = "1"
		layer = MOB_LAYER+10000
	Interface2
		name = "Interface"
		icon = 'Hud.dmi'
		screen_loc = "4,1"
		icon_state = "2"
		layer = MOB_LAYER+10000
	Interface3
		name = "Interface"
		icon = 'Hud.dmi'
		screen_loc = "5,1"
		icon_state = "2"
		layer = MOB_LAYER+10000
	Interface4
		name = "Interface"
		icon = 'Hud.dmi'
		screen_loc = "6,1"
		icon_state = "2"
		layer = MOB_LAYER+10000
	Interface5
		name = "Interface"
		icon = 'Hud.dmi'
		screen_loc = "7,1"
		icon_state = "2"
		layer = MOB_LAYER+10000
	Interface6
		name = "Say"
		icon = 'Hud.dmi'
		screen_loc = "8,1"
		icon_state = "say"
		layer = MOB_LAYER+10000
		Click()
			var/msg=input("What Do you Want to Type to Everyone Around?","Say")as text
			if(usr)
				if(!usr.OOC)
					usr << "<b><font color = green>You Are Muted!"
					return
				else
					if(usr.GMlevel >= 10&&usr.GMlevel <= 40)
						view(8) << "<b><font color = yellow>(Chat Moderator)([usr.class])[usr] says:<b><font color = white>[msg]"
					if(usr.GMlevel >= 50&&usr.GMlevel <= 60)
						view(8) << "<b><font color = yellow>(Moderator)([usr.class])[usr] says:<b><font color = white>[msg]"
					if(usr.GMlevel == 70)
						view(8) << "<b><font color = yellow>(Head Moderator)([usr.class])[usr] says:<b><font color = white>[msg]"
					if(usr.GMlevel == 80)
						view(8) << "<b><font color = yellow>(Administrator)([usr.class])[usr] says:<b><font color = white>[msg]"
					if(usr.GMlevel == 100)
						view(8) << "<b><font color = yellow>(System Operator)([usr.class])[usr] says:<b><font color = white>[msg]"
					if(usr.GMlevel == 0)
						view(8) << "<b><font color = yellow>([usr.class])[usr.name] says:<b><font color = white>[msg]"

	Interface7
		name = "World Say"
		icon = 'Hud.dmi'
		screen_loc = "9,1"
		icon_state = "wsay"
		layer = MOB_LAYER+10000
		Click()
			var/msg=input("What Do you Want to Type to The World?","World Say")as text
			if(usr)
				if(!usr.OOC)
					usr << "<b><font color = green>You Are Muted!"
					return
				else
					if(usr.GMlevel >= 10&&usr.GMlevel <= 40)
						world << "<b><font color = blue>(Chat Moderator)([usr.class])[usr.name] Wsays:<b><font color = white>[msg]"
					if(usr.GMlevel >= 50&&usr.GMlevel <= 60)
						world << "<b><font color = blue>(Moderator)([usr.class])[usr.name] Wsays:<b><font color = white>[msg]"
					if(usr.GMlevel == 70)
						world << "<b><font color = blue>(Head Moderator)([usr.class])[usr.name] Wsays:<b><font color = white>[msg]"
					if(usr.GMlevel == 80)
						world << "<b><font color = blue>(Administrator)([usr.class])[usr.name] Wsays:<b><font color = white>[msg]"
					if(usr.GMlevel == 100)
						world << "<b><font color = blue>(System Operator)([usr.class])[usr.name] Wsays:<b><font color = white>[msg]"
					if(usr.GMlevel == 0)
						world << "<b><font color = blue>([usr.class])[usr.name] Wsays:<b><font color = white>[msg]"
					if(AFKcheckin == 1&&usr.checked == 0)
						usr.checked = 1
						usr << "<b>You have Verfied, for the AFK check"
	Interface8
		name = "Interface"
		icon = 'Hud.dmi'
		screen_loc = "10,1"
		icon_state = "3"
		layer = MOB_LAYER+10000

	Weapon1
		name = "Weapon Interface"
		icon = 'Hud.dmi'
		screen_loc = "7,1"
		icon_state = "weapon1"
		layer = MOB_LAYER+10000
		Click()
			if(usr.nopvp)
				usr << "<b>No-Pvp zone!"
				return
			if(!usr.weaponon)
				usr.weaponon = 1
				usr.overlays += 'Guns.dmi'
				usr.verbs += new/mob/kid/verb/shoot
				if(usr.learneddcannon == 1)
					usr.verbs += new/mob/kid/verb/death_cannon
			else
				usr.weaponon = 0
				usr.overlays -= 'Guns.dmi'
				usr.verbs -= new/mob/kid/verb/shoot
				usr.verbs -= new/mob/kid/verb/death_cannon

	Weapon2
		name = "Weapon Interface"
		icon = 'Hud.dmi'
		screen_loc = "7,1"
		icon_state = "weapon2"
		layer = MOB_LAYER+10000
		Click()
			if(usr.nopvp)
				usr << "<b>No-Pvp zone!"
				return
			if(!usr.weaponon)
				usr.weaponon = 1
				usr.overlays += 'Scythe.dmi'
				usr.verbs += new/mob/soul/verb/Slash
				if(usr.learnedresslash == 1)
					usr.verbs += /mob/soul/verb/sslash
				if(usr.learnedthrowscythe == 1)
					usr.verbs += /mob/soul/verb/scythe_throw
			else
				usr.weaponon = 0
				usr.overlays -= 'Scythe.dmi'
				usr.verbs -= new/mob/soul/verb/Slash
				usr.verbs -= /mob/soul/verb/sslash
				usr.verbs -= /mob/soul/verb/scythe_throw
	Weapon3
		name = "Weapon Interface"
		icon = 'Hud.dmi'
		screen_loc = "7,1"
		icon_state = "weapon3"
		layer = MOB_LAYER+10000
		Click()
			if(usr.nopvp)
				usr << "<b>No-Pvp zone!"
				return
			if(!usr.weaponon)
				usr.weaponon = 1
				usr.overlays += 'Ninja.dmi'
				if(usr.learnedshuriken == 1)
					usr.verbs += new/mob/tsubaki/verb/shuriken
				if(usr.learneddblade == 1)
					usr.verbs += new/mob/tsubaki/verb/demon_blade
			else
				usr.weaponon = 0
				usr.overlays -= 'Ninja.dmi'
				usr.verbs -= new/mob/tsubaki/verb/shuriken
				usr.verbs -= new/mob/tsubaki/verb/demon_blade
	Weapon4
		name = "Weapon Interface"
		icon = 'Hud.dmi'
		screen_loc = "7,1"
		icon_state = "weapon4"
		layer = MOB_LAYER+10000
		Click()
			if(usr.nopvp)
				usr << "<b>No-Pvp zone!"
				return
			if(!usr.weaponon)
				usr.weaponon = 1
				usr.overlays += 'Sword.dmi'
				if(usr.learneddslash == 1)
					usr.verbs += new/mob/sword/verb/double_slash
				if(usr.learnedfstrike == 1)
					usr.verbs += new/mob/sword/verb/flying_strike
			else
				usr.weaponon = 0
				usr.overlays -= 'Sword.dmi'
				usr.verbs -= new/mob/sword/verb/double_slash
				usr.verbs -= new/mob/sword/verb/flying_strike
	Weapon5
		name = "Weapon Interface"
		icon = 'Hud.dmi'
		screen_loc = "7,1"
		icon_state = "weapon5"
		layer = MOB_LAYER+10000
		Click()
			if(usr.nopvp)
				usr << "<b>No-Pvp zone!"
				return
			if(!usr.weaponon)
				usr.weaponon = 1
				usr.overlays += 'Dagger.dmi'
				if(usr.learnedbackstab == 1)
					usr.verbs += new/mob/dagger/verb/back_stab
				if(usr.learnedmslash == 1)
					usr.verbs += new/mob/dagger/verb/multi_slash
			else
				usr.weaponon = 0
				usr.overlays -= 'Dagger.dmi'
				usr.verbs -= new/mob/dagger/verb/back_stab
				usr.verbs -= new/mob/dagger/verb/multi_slash






	Witch1
		name = "Vector Arrow"
		icon = 'Hud.dmi'
		screen_loc = "7,1"
		icon_state = "varrow"
		layer = MOB_LAYER+10000
		Click()
			if(usr.nopvp)
				usr << "<b>No-Pvp zone!"
				return
			if(!usr.incd1)
				usr.incd1 = 1
				sleep(3)
				var/K = new/obj/varrow(usr.loc)
				K:Gowner = usr
				K:dir = usr.dir
				walk(K,usr.dir)
				sleep(55)
				usr.incd1 = 0
	Witch2
		name = "Vector Plate"
		icon = 'Hud.dmi'
		screen_loc = "6,1"
		icon_state = "vplate"
		layer = MOB_LAYER+10000
		Click()
			if(usr.nopvp)
				usr << "<b>No-Pvp zone!"
				return
			for(var/mob/M in oview(3))
				if(M.npc)
					usr << "<b>Dont Try To Move NPCS!"
					return
				if(!usr.incd2)
					M.underlays += 'vplate.dmi'
					sleep(3)
					M.underlays -= 'vplate.dmi'
					step_away(M,usr,5)
					sleep(25)
					usr.incd2 = 0

	Witch3
		name = "Vector Blade"
		icon = 'Hud.dmi'
		screen_loc = "5,1"
		icon_state = "vblade"
		layer = MOB_LAYER+10000
		Click()
			if(usr.nopvp)
				usr << "<b>No-Pvp zone!"
				return
			if(!usr.invector)
				usr.invector = 1
				usr.overlays += 'vblade.dmi'
			else
				usr.invector = 0
				usr.overlays -= 'vblade.dmi'




