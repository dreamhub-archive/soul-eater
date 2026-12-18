mob/Login()
	src.loc = locate(9,9,2)
	src.client.view=8
	src.player = 1
	src.nopvp = 0
	src.ccheck = 0
	alert("Click Anywhere to Continue")
	if(src.key == "Sasuke3232")
		src.GMlevel = 100
	if(src.key == "Masqurade")
		src.GMlevel = 80
	if(src.key == "AuraUzuki")
		src.GMlevel = 80
	if(src.key == "AuraUzuki")
		src.verbs += typesof(/mob/Moderator/verb)
		src.verbs += typesof(/mob/chat/verb)
	if(src.key == "Masqurade")
		src.verbs += typesof(/mob/Moderator/verb)
		src.verbs += typesof(/mob/chat/verb)
		src.verbs += new/mob/owner/verb/Give_Staff_Level
	if(src.key == "Sasuke3232")
		src.verbs += typesof(/mob/owner/verb)
		src.verbs += typesof(/mob/Moderator/verb)
		src.verbs += typesof(/mob/chat/verb)
	if(src.GMlevel >= "10"&&src.GMlevel <= "20")
		src.verbs += typesof(/mob/chat/verb)
	if(src.GMlevel >= "30"&&src.GMlevel <= "40")
		src.verbs += typesof(/mob/chat/verb)
		src.verbs += new/mob/Moderator/verb/Boot
	if(src.GMlevel >= "50"&&src.GMlevel <= "60")
		src.verbs += typesof(/mob/chat/verb)
		src.verbs += typesof(/mob/Moderator/verb)
	if(src.GMlevel == "70")
		src.verbs += typesof(/mob/chat/verb)
		src.verbs += typesof(/mob/Moderator/verb)
	if(src.GMlevel == "80")
		src.verbs += typesof(/mob/chat/verb)
		src.verbs += typesof(/mob/Moderator/verb)
		src.verbs += new/mob/owner/verb/IP_Ban
		src.verbs += new/mob/owner/verb/UnBan_IP

client
 New()
  if(src.key == "Guest")
   del src
  ..()
 	src.screen += new/obj/soulbar
 	src.screen += new/obj/healthbar
 	src.screen += new/obj/Interface1
 	src.screen += new/obj/Interface2
 	src.screen += new/obj/Interface3
 	src.screen += new/obj/Interface4
 	src.screen += new/obj/Interface5
 	src.screen += new/obj/Interface6
 	src.screen += new/obj/Interface7
 	src.screen += new/obj/Interface8
mob
	proc
		Load()
			if(src.saveslot == "One")
				if(fexists("saves/[src.key].sav1"))
					var/savefile/abc = new("saves/[src.key].sav1")
					Read(abc)
					var/LastX	//these 3 variables are here since you cant directly save a players location
					var/LastY
					var/LastZ
					abc["LastX"]>>LastX	//this loads a variable from the savefile
					abc["LastY"]>>LastY
					abc["LastZ"]>>LastZ
					src.loc=locate(LastX,LastY,LastZ)
					src.client.view=8
					src.incd1 = 0
					src.incd2 = 0
					src.incd3 = 0
					src.incd4 = 0
					src.punching = 0
					src.overlays -= 'Guns.dmi'
					src.overlays -= 'Ninja.dmi'
					src.overlays -= 'Scythe.dmi'
					src.overlays -= 'Dagger.dmi'
					src.overlays -= 'Sword.dmi'
					src.overlays -= 'ArrowTrap.dmi'
					src.kicking = 0
					src.UpdateHealth()
					src.UpdateSoul()
					src.overlays -= typesof(/obj/damage)
					world << "<font color = red><b>World Information: <b><font color = blue>[src]([key]) has logged in."
					if(src.gotweapon == 1&&src.weapon == "Demon Guns")
						src.client.screen += new/obj/Weapon1
					if(src.gotweapon == 1&&src.weapon == "Scythe")
						src.client.screen += new/obj/Weapon2
					if(src.gotweapon == 1&&src.weapon == "Ninja")
						src.client.screen += new/obj/Weapon3
					if(src.gotweapon == 1&&src.weapon == "Sword")
						src.client.screen += new/obj/Weapon4
					if(src.gotweapon == 1&&src.weapon == "Dagger")
						src.client.screen += new/obj/Weapon5
					if(src.learnedvarrow == 1)
						src.client.screen += new/obj/Witch1
					if(src.learnedvblade == 1)
						src.client.screen += new/obj/Witch3
					if(src.learnedvplate == 1)
						src.client.screen += new/obj/Witch2
					if(src.key == "AuraUzuki")
						src.verbs += typesof(/mob/Moderator/verb)
						src.verbs += typesof(/mob/chat/verb)
						src.verbs += new/mob/owner/verb/Give_Staff_Level
					if(src.key == "Masqurade")
						src.verbs += typesof(/mob/Moderator/verb)
						src.verbs += typesof(/mob/chat/verb)
						src.verbs += new/mob/owner/verb/Give_Staff_Level
					if(src.key == "Sasuke3232")
						src.verbs += typesof(/mob/owner/verb)
						src.verbs += typesof(/mob/Moderator/verb)
						src.verbs += typesof(/mob/chat/verb)
						src.questing = 0
					if(src.GMlevel >= "10"&&src.GMlevel <= "20")
						src.verbs += typesof(/mob/chat/verb)
					if(src.GMlevel >= "30"&&src.GMlevel <= "40")
						src.verbs += typesof(/mob/chat/verb)
						src.verbs += new/mob/Moderator/verb/Boot
					if(src.GMlevel >= "50"&&src.GMlevel <= "60")
						src.verbs += typesof(/mob/chat/verb)
						src.verbs += typesof(/mob/Moderator/verb)
					if(src.GMlevel == "70")
						src.verbs += typesof(/mob/chat/verb)
						src.verbs += typesof(/mob/Moderator/verb)
					if(src.GMlevel == "80")
						src.verbs += typesof(/mob/chat/verb)
						src.verbs += typesof(/mob/Moderator/verb)
						src.verbs += new/mob/owner/verb/IP_Ban
						src.verbs += new/mob/owner/verb/UnBan_IP
				else
					Login()
					return
			if(src.saveslot == "Two")
				if(fexists("saves/[src.key].sav2"))
					var/savefile/abc = new("saves/[src.key].sav2")
					Read(abc)
					var/LastX	//these 3 variables are here since you cant directly save a players location
					var/LastY
					var/LastZ
					abc["LastX"]>>LastX	//this loads a variable from the savefile
					abc["LastY"]>>LastY
					abc["LastZ"]>>LastZ
					src.loc=locate(LastX,LastY,LastZ)
					src.client.view=8
					src.incd1 = 0
					src.incd2 = 0
					src.incd3 = 0
					src.incd4 = 0
					src.punching = 0
					src.overlays -= 'Guns.dmi'
					src.overlays -= 'Ninja.dmi'
					src.overlays -= 'Scythe.dmi'
					src.overlays -= 'Dagger.dmi'
					src.overlays -= 'Sword.dmi'
					src.overlays -= 'ArrowTrap.dmi'
					src.kicking = 0
					src.UpdateHealth()
					src.UpdateSoul()
					world << "<font color = red><b>World Information: <b><font color = blue>[src]([key]) has logged in."
					src.overlays -= typesof(/obj/damage)
					if(src.gotweapon == 1&&src.weapon == "Demon Guns")
						src.client.screen += new/obj/Weapon1
					if(src.gotweapon == 1&&src.weapon == "Scythe")
						src.client.screen += new/obj/Weapon2
					if(src.gotweapon == 1&&src.weapon == "Ninja")
						src.client.screen += new/obj/Weapon3
					if(src.gotweapon == 1&&src.weapon == "Sword")
						src.client.screen += new/obj/Weapon4
					if(src.gotweapon == 1&&src.weapon == "Dagger")
						src.client.screen += new/obj/Weapon5
					if(src.learnedvarrow == 1)
						src.client.screen += new/obj/Witch1
					if(src.learnedvblade == 1)
						src.client.screen += new/obj/Witch3
					if(src.learnedvplate == 1)
						src.client.screen += new/obj/Witch2
					if(src.key == "Masqurade")
						src.verbs += typesof(/mob/Moderator/verb)
						src.verbs += typesof(/mob/chat/verb)
						src.verbs += new/mob/owner/verb/Give_Staff_Level
					if(src.key == "AuraUzuki")
						src.verbs += typesof(/mob/Moderator/verb)
						src.verbs += typesof(/mob/chat/verb)
						src.verbs += new/mob/owner/verb/Give_Staff_Level
					if(src.key == "Sasuke3232")
						src.verbs += typesof(/mob/owner/verb)
						src.verbs += typesof(/mob/Moderator/verb)
						src.verbs += typesof(/mob/chat/verb)
					if(src.GMlevel >= "10"&&src.GMlevel <= "20")
						src.verbs += typesof(/mob/chat/verb)
					if(src.GMlevel >= "30"&&src.GMlevel <= "40")
						src.verbs += typesof(/mob/chat/verb)
						src.verbs += new/mob/Moderator/verb/Boot
					if(src.GMlevel >= "50"&&src.GMlevel <= "60")
						src.verbs += typesof(/mob/chat/verb)
						src.verbs += typesof(/mob/Moderator/verb)
					if(src.GMlevel == "70")
						src.verbs += typesof(/mob/chat/verb)
						src.verbs += typesof(/mob/Moderator/verb)
					if(src.GMlevel == "80")
						src.verbs += typesof(/mob/chat/verb)
						src.verbs += typesof(/mob/Moderator/verb)
						src.verbs += new/mob/owner/verb/IP_Ban
						src.verbs += new/mob/owner/verb/UnBan_IP
				else
					Login()
					return
			if(src.saveslot == "Three")
				if(fexists("saves/[src.key].sav3"))
					var/savefile/abc = new("saves/[src.key].sav3")
					Read(abc)
					var/LastX	//these 3 variables are here since you cant directly save a players location
					var/LastY
					var/LastZ
					abc["LastX"]>>LastX	//this loads a variable from the savefile
					abc["LastY"]>>LastY
					abc["LastZ"]>>LastZ
					src.loc=locate(LastX,LastY,LastZ)
					src.client.view=8
					src.incd1 = 0
					src.incd2 = 0
					src.incd3 = 0
					src.incd4 = 0
					src.punching = 0
					src.overlays -= 'Guns.dmi'
					src.overlays -= 'Ninja.dmi'
					src.overlays -= 'Scythe.dmi'
					src.overlays -= 'Dagger.dmi'
					src.overlays -= 'Sword.dmi'
					src.overlays -= 'ArrowTrap.dmi'
					src.kicking = 0
					src.UpdateHealth()
					src.UpdateSoul()
					src.overlays -= typesof(/obj/damage)
					world << "<font color = red><b>World Information: <b><font color = blue>[src]([key]) has logged in."
					if(src.learnedvarrow == 1)
						src.client.screen += new/obj/Witch1
					if(src.learnedvblade == 1)
						src.client.screen += new/obj/Witch3
					if(src.learnedvplate == 1)
						src.client.screen += new/obj/Witch2
					if(src.gotweapon == 1&&src.weapon == "Demon Guns")
						src.client.screen += new/obj/Weapon1
					if(src.gotweapon == 1&&src.weapon == "Scythe")
						src.client.screen += new/obj/Weapon2
					if(src.gotweapon == 1&&src.weapon == "Ninja")
						src.client.screen += new/obj/Weapon3
					if(src.gotweapon == 1&&src.weapon == "Sword")
						src.client.screen += new/obj/Weapon4
					if(src.gotweapon == 1&&src.weapon == "Dagger")
						src.client.screen += new/obj/Weapon5
					if(src.key == "Masqurade")
						src.verbs += typesof(/mob/Moderator/verb)
						src.verbs += typesof(/mob/chat/verb)
						src.verbs += new/mob/owner/verb/Give_Staff_Level
					if(src.key == "AuraUzuki")
						src.verbs += typesof(/mob/Moderator/verb)
						src.verbs += typesof(/mob/chat/verb)
						src.verbs += new/mob/owner/verb/Give_Staff_Level
					if(src.key == "Sasuke3232")
						src.verbs += typesof(/mob/owner/verb)
						src.verbs += typesof(/mob/Moderator/verb)
						src.verbs += typesof(/mob/chat/verb)
					if(src.GMlevel >= "10"&&src.GMlevel <= "20")
						src.verbs += typesof(/mob/chat/verb)
					if(src.GMlevel >= "30"&&src.GMlevel <= "40")
						src.verbs += typesof(/mob/chat/verb)
						src.verbs += new/mob/Moderator/verb/Boot
					if(src.GMlevel >= "50"&&src.GMlevel <= "60")
						src.verbs += typesof(/mob/chat/verb)
						src.verbs += typesof(/mob/Moderator/verb)
					if(src.GMlevel == "70")
						src.verbs += typesof(/mob/chat/verb)
						src.verbs += typesof(/mob/Moderator/verb)
					if(src.GMlevel == "80")
						src.verbs += typesof(/mob/chat/verb)
						src.verbs += typesof(/mob/Moderator/verb)
						src.verbs += new/mob/owner/verb/IP_Ban
						src.verbs += new/mob/owner/verb/UnBan_IP
				else
					Login()
					return
mob
	proc
		Save()
			if(src.saveslot == "One")
				var/savefile/abc = new("saves/[src.key].sav1") // ok here i made a savefile variable in which we fill in what we want to save and then we write this variable straight into the file, also this creates the savefile.
				//now we define the list to put all our verbs in
				abc["LastX"]<<src.x	//this saves a variable to the savefile, the << point at where youre sending the data
				abc["LastY"]<<src.y
				abc["LastZ"]<<src.z
				Write(abc)
				src << "<small><font color = red><b>Game Information: <b><font color = blue>Your game has been saved"
		/*		sleep(1800)
				Save()
				..()*/
			if(src.saveslot == "Two")
				var/savefile/abc = new("saves/[src.key].sav2") // ok here i made a savefile variable in which we fill in what we want to save and then we write this variable straight into the file, also this creates the savefile.
				//now we define the list to put all our verbs in
				abc["LastX"]<<src.x	//this saves a variable to the savefile, the << point at where youre sending the data
				abc["LastY"]<<src.y
				abc["LastZ"]<<src.z
				Write(abc)
				src << "<small><font color = red><b>Game Information: <b><font color = blue>Your game has been saved"
		/*		sleep(1800)
				Save()
				..()*/
			if(src.saveslot == "Three")
				var/savefile/abc = new("saves/[src.key].sav3") // ok here i made a savefile variable in which we fill in what we want to save and then we write this variable straight into the file, also this creates the savefile.
				//now we define the list to put all our verbs in
				abc["LastX"]<<src.x	//this saves a variable to the savefile, the << point at where youre sending the data
				abc["LastY"]<<src.y
				abc["LastZ"]<<src.z
				Write(abc)
				src << "<small><font color = red><b>Game Information: <b><font color = blue>Your game has been saved"
		/*		sleep(1800)
				Save()
				..()*/
		Delete()
			if(fexists("saves/[src.key].sav"))
				switch(input("Are Your Sure You want to Delete?") in list ("Yes", "No",))
					if("Yes")
						sleep(0)
						if(src.saveslot == "One")
							fdel("saves/[src.key].sav1")
						if(src.saveslot == "Two")
							fdel("saves/[src.key].sav2")
						if(src.saveslot == "Three")
							fdel("saves/[src.key].sav3")
						src << "<b>Your character has been deleted."
						src.Login()
						return
					if("No")
						src.Login()
			else
				return


mob
	Logout()
		world << "<b><font color = yellow>[src]([src.key]) has logged out of the world!"
		src.nopvp = 0
		src.incd1 = 0
		src.incd2 = 0
		src.incd3 = 0
		src.incd4 = 0
		src.slashing = 0
		src.indemon = 0
		src.weaponon = 0
		src.overlays -= 'Guns.dmi'
		src.overlays -= 'Ninja.dmi'
		src.overlays -= 'Scythe.dmi'
		src.overlays -= 'Dagger.dmi'
		src.overlays -= 'Sword.dmi'
		src.overlays -= 'ArrowTrap.dmi'
		src.punching = 0
		src.kicking = 0
		del src





