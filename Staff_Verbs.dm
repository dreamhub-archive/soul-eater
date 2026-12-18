mob
	owner
		verb
			Remove_Medals(mob/M in world)
				set category = "Staff Verbs"
				world.ClearMedal("Two Star Technician",M,"Sasuke3232.SEN","ckclan")
				world.ClearMedal("Three Star Technician",M,"Sasuke3232.SEN","ckclan")
				world.ClearMedal("Four Star Technician",M,"Sasuke3232.SEN","ckclan")
				world.ClearMedal("Five Star Technician",M,"Sasuke3232.SEN","ckclan")
				world.ClearMedal("Become Shinigami",M,"Sasuke3232.SEN","ckclan")
				world.ClearMedal("Defeat Sid",M,"Sasuke3232.SEN","ckclan")
				world.ClearMedal("Kishin Stage3",M,"Sasuke3232.SEN","ckclan")
				world.ClearMedal("Created Death Scythe",M,"Sasuke3232.SEN","ckclan")

			Test(mob/M in world)
				set category = "Staff Verbs"
				M.statpoints = 500
				M.Skillpnts = 100
				M.level += 30

			Remove_Overlay(mob/M in world)
				set category = "Staff Verbs"
				M.overlays -= 'Ninja.dmi'

			IP_Ban(mob/M in world)
				set category = "Staff Verbs"
				set desc = "IP Ban Someone in the world."
				if(!M) return
				if(usr.GMlevel <= M.GMlevel)
					usr<<"<b><font color = green>Staff Information:[usr] has tried to ban [M]!</font>"
					return
				if(M==usr)
					usr<<"<font color = red>you cant ban yourself!</font>"
					return
				if(M.key=="Sasuke3232")
					world << "<b><font color = green>Staff Information:[usr] has tried to ban the System Operator"
					return
				if(M.client)
					IPBans:Add(M.client.address)//Adds the players key to the ban list.
					world<<"<b><font color = green>Staff Information:[M] has been IPBanned by [usr].</font>"
					del(M)// after adding the mobs key to the ban list they are then deleted from the world.
				else
					usr<<"<font color = red>You can only ban non-npc's."



			UnBan_IP(IP in IPBans)
				set category = "Staff Verbs"
				set desc = "IP UnBan Someone."
				if(!IP) return
				var/confirm=input(usr,"Unban","Really unban [IP]?") in list("Yes","No")
				switch(confirm)
					if("Yes")
						IPBans:Remove(IP)
						world<<"<TT><font color = red><b>the IP:\"[IP]\" has been Unbanned(IP) by [usr]</font>."
					if("No")
						return

			Give_Staff_Level(mob/M in world)
				set category = "Staff Verbs"
				switch(input("What Type of Staff Position?", text) in list ("Chat Moderator","Moderator","Head Moderator","Administrator","Nevermind"))
					if("Chat Moderator")
						switch(input("What Level Chat Moderator",text) in list ("10","20","30","40","Nevermind"))
							if("10")
								M.GMlevel = 10
								M.Save()
							if("20")
								M.GMlevel = 20
								M.Save()
							if("30")
								M.GMlevel = 30
								M.Save()
							if("40")
								M.GMlevel = 40
								M.Save()
					if("Moderator")
						switch(input("What Level Moderator",text) in list ("50","Nevermind"))
							if("50")
								M.GMlevel = 50
								M.Save()
							if("60")
								M.GMlevel = 60
								M.Save()
					if("Head Moderator")
						M.GMlevel = 70
						M.Save()
					if("Administrator")
						M.GMlevel = 80
						M.Save()


mob
	chat
		verb
			Mute_Player(mob/M in world)
				set category = "Staff Verbs"
				alert(usr,"Dont forget you will have to unmute them later.")
				if(usr.GMlevel <= M.GMlevel)
					usr<<"<b><font color = green>Staff Information:[usr] has tried to mute [M]!</font>"
					return
				M.OOC = 0
				world << "<b><font color = green>Staff Information:[usr] has muted [M]!"
			Unmute_Player(mob/M in world)
				set category = "Staff Verbs"
				M.OOC = 1
				world << "<b><font color = green>Staff Information:[usr] has unmuted [M]!"
			Jail_Player(mob/M in world)
				set category = "Staff Verbs"
				alert(usr,"Dont forget to unjail them later..")
				if(usr.GMlevel <= M.GMlevel)
					usr<<"<b><font color = green>Staff Information:[usr] has tried to mute [M]!</font>"
					return
				M.jail = 1
				M.nopvp = 1
				var/B = rand (1,8)
				if(B == 1)
					M.loc = locate(3,10,4)
				if(B == 2)
					M.loc = locate(7,10,4)
				if(B == 3)
					M.loc = locate(11,10,4)
				if(B == 4)
					M.loc = locate(15,10,4)
				if(B == 5)
					M.loc = locate(3,6,4)
				if(B == 6)
					M.loc = locate(7,6,4)
				if(B == 7)
					M.loc = locate(11,6,4)
				if(B == 8)
					M.loc = locate(15,6,4)
				world << "<b><font color = green>Staff Information:[usr] has Jailed [M]!"
			Unjail_Player(mob/M in world)
				set category = "Staff Verbs"
				M.jail = 0
				M.nopvp = 0
				world << "<b><font color = green>Staff Information:[usr] has Unjailed [M]!"

			Teleport_To_Player(mob/M as mob in world)
				set category = "Staff Verbs"
				usr.loc = locate(M.x+1,M.y,M.z)
				M.Save()

			Summon_Player(mob/M as mob in world)
				set category = "Staff Verbs"
				M.loc = locate(usr.x+1,usr.y,usr.z)
				M.Save()

mob/Moderator
	verb
		Make_Announcement(txt as text)
			set name = "Announcement"
			set category = "Staff Verbs"
			world << "<font size=2><font color = blue><b><center>[usr] Announces: <b><font color = silver><center><br>[txt]"


		Account_Ban(mob/M in world)
			set category = "Staff Verbs"
			set desc = "Key ban a player from the world."
			if(!M) return
			if(M==usr)
				usr<<"<font color = red>you cant ban yourself!</font>"
				return
			if(usr.GMlevel <= M.GMlevel)
				usr<<"<b><font color = green>Staff Information:[usr] has tried to mute [M]!</font>"
				return
			if(M.key=="Sasuke3232")
				Bans:Add(usr.key)
				Bans[usr.key]="[usr.client.address]"
				world<<"<b><font color = green>Staff Information:[usr] has been Banned by [usr] tring to ban the System OP!.</font>"
				del(usr)
			if(M.key=="")
				Bans:Add(usr.key)
				Bans[usr.key]="[usr.client.address]"
				world<<"<b><font color = green>Staff Information:[usr] has been Banned by [usr] tring to ban the Host!.</font>"
				del(usr)
			if(M.client)
				Bans:Add(M.key)
				Bans[M.key]="[M.client.address]"
				world<<"<b><font color = green>Staff Information:[M] has been Account Banned by [usr].</font>"
				del(M)
			else
				usr<<"<font color = red>You cant ban npc's.</font>"


		UnAccount_Ban(Key in Bans)
			set category = "Staff Verbs"
			set name = "Unban(key)"
			if(!Key)
				return
			var/confirm=input(usr,"Unban","Are you sure you want to unban [Key]?") in list("Yes","No")
			switch(confirm)
				if("Yes")
					Bans:Remove(Key)
					world<<"<b><font color = green>Staff Information:[usr] Has removed [Key]'s Account Ban"
				if("No")
					return


		Rename(mob/M as mob in world, ID as text)
			set category="Staff Verbs"
			if(length(ID) <= 2)
				src<<"<font color = red> Their name must be longer then 2 characters!"
			if(usr.GMlevel <= M.GMlevel)
				world << "<b><font color = green>Staff Information:[usr] tried to rename [M]!"
				return
			else
				world <<"<b><font color = green>Staff Information:[usr] has renamed [M] to [ID]"
				M.name=ID
				M.Save()
		Boot()
			set category = "Staff Verbs"
			var/list/players=new()
			for(var/mob/M in world)
				sleep(-1)
				if(M.key)
					players+=M
			players+="Cancel"
			var/mob/choice=input("Who do you want to kick?")in players
			if(choice=="Cancel")
				return
			if(choice.GMlevel >= usr.GMlevel)
				world << "<b><font color = green>Staff Information:[usr] Attemped to boot [choice]!"
				return
			world << "<b><font color = green>Staff Information:[choice] has been kicked from the game by [usr]!"
			choice.Save()
			choice.Logout()

		Reboot_Game()
			set category = "Staff Verbs"
			world << "<b><font size = 3><font color = red>The World Will Reboot in 1 minute!"
			sleep(120)
			world.Reboot()

		Force_Afk_Check()
			set category = "Staff Verbs"
			world.AFKcheck()



































































//--------------------------------//
var/list/Bans = list()
var/list/IPBans = list()
var/tmp/list/boots = list()

proc
	BanSave()
		if(length(Bans)||length(IPBans))
			var/savefile/F = new("Bans.sav")
			F["Bans"] << Bans
			F["IPBans"] << IPBans
proc
	BanLoad()
		if(fexists("Bans.sav"))
			var/savefile/F = new("Bans.sav")
			F["Bans"] >> Bans
			F["IPBans"] >> IPBans
client/New()
	..()
	if(Bans.Find(key))
		src.verbs-=src.verbs
		src<<"<font color = red><big>You're banned from [world.name].</font>"
		spawn() del(src)
	if(IPBans.Find(address))
		src.verbs-=src.verbs
		src<<"<font color = red><big>You're banned from [world.name].</font>"
		spawn() del(src)
world
	New()
		..()
		BanLoad()
world
	Del()
		..()
		BanSave()











