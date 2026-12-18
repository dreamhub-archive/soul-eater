world
	hub = "Sasuke3232.SEN" // edit this if you need to
	hub_password = "ckclan"
	name = "Soul Eater Nightmare"
	status = "<font size=2><font face=verdana><font color=Blue>Soul Eater: Nightmare Pre-Alpha Server V0.1</font>"
	view=8


turf
	sand
		icon = 'Turfs.dmi'
		icon_state = "sand"
	water
		icon = 'Turfs.dmi'
		icon_state = "water"
		density = 1
	water1
		icon = 'Turfs.dmi'
		icon_state = "water1"
	water2
		icon = 'Turfs.dmi'
		icon_state = "water2"
	water3
		icon = 'Turfs.dmi'
		icon_state = "water3"
	water4
		icon = 'Turfs.dmi'
		icon_state = "water4"
	grass
		icon = 'Turfs.dmi'
		icon_state = "grass"
	grass1
		icon = 'Turfs.dmi'
		icon_state = "gs1"
	grass2
		icon = 'Turfs.dmi'
		icon_state = "gs2"
	grass3
		icon = 'Turfs.dmi'
		icon_state = "gs3"
	grass4
		icon = 'Turfs.dmi'
		icon_state = "gs4"
	spath
		icon = 'Turfs.dmi'
		icon_state = "spath"
	cliff1
		icon = 'Turfs.dmi'
		icon_state = "c1"
		density = 1
	cliff2
		icon = 'Turfs.dmi'
		icon_state = "c2"
		density = 1
	cliff3
		icon = 'Turfs.dmi'
		icon_state = "c3"
		density = 1
	sstairs
		icon = 'Turfs.dmi'
		icon_state = "sstair"
	Dense
		density = 1
	Darkness
		icon = 'Turfs.dmi'
		icon_state = "black"
		density = 1



turf
	login_stuff
		login_screen1
			icon = 'SENlogin2.png'
			density = 1
			layer = 9999

		login_click
			name = "Click Anywhere to Continue"
			layer = 99999
			density = 1
			Click()
				switch(input("Which Save Slot?") in list ("Save Slot 1", "Save Slot 2", "Save Slot 3"))
					if("Save Slot 1")
						usr.saveslot = "One"
						switch(input("Would you like to create a New Character, Or Load a Current One?") in list ("New", "Load", "Delete"))
							if("New")
								rename
								var/name = input("","What name would you like?") as text|null
								if(!usr)
									return
								if(length(name) < 2)
									alert("Your name must be longer than two characters!")
									goto rename
									return
								usr.name="[name]"
								switch(alert(usr, "What is your Gender?", "Gender", "Male","Female"))
									if("Male")
										usr.Gender = "Male"
										usr.icon = 'Base.dmi'
										switch(input("Which Class Do You Want To Play As?", text) in list ("Meister","Witch","Immortal(Kenshin Etc)"))
											if("Meister")
												var/R = rand (1,5)
												if(R == 1)
													usr.weapon = "Scythe"
												if(R == 2)
													usr.weapon = "Ninja"
												if(R == 3)
													usr.weapon = "Demon Guns"
												if(R == 4)
													usr.weapon = "Dagger"
												if(R == 5)
													usr.weapon = "Sword"
												if(R == 6)
													usr.weapon = "Spear"
												if(R == 7)
													usr.weapon = "Fists"
												if(R == 8)
													usr.weapon = "Lantern"
												usr.class = "Meister"
												usr.rank = "One Star Technician"
												usr.msoul += 50
												usr.mhealth += 50
												usr.soul = usr.msoul
												usr.health = usr.mhealth
												usr.mstr += 10
												usr.mdef += 5
												usr.msoulp += 5
												usr.loc = locate(26,66,2)
											if("Witch")
												usr.class = "Witch"
												usr.msoul += 150
												usr.mhealth += 150
												usr.soul = usr.msoul
												usr.health = usr.mhealth
												usr.mstr += 5
												usr.rank = "Caster"
												usr.mdef += 10
												usr.msoulp += 15
												usr.loc = locate(26,66,2)
											if("Black Blood User")
												usr.class = "Black Blood User"
												usr.msoul += 150
												usr.mhealth += 150
												usr.soul = usr.msoul
												usr.health = usr.mhealth
												usr.mstr += 15
												usr.mdef += 15
												usr.msoulp += 15
												usr.loc = locate(26,66,2)
											if("Immortal(Kenshin Etc)")
												var/R = rand (1,900)
												if(R >= 895)
													usr.class = "Kishin"
													usr.msoul += 350
													usr.mhealth += 350
													usr.rank = "Stage 1"
													usr.soul = usr.msoul
													usr.health = usr.mhealth
													usr.mstr += 55
													usr.mdef += 55
													usr.msoulp += 55
													usr.loc = locate(26,66,2)
												else
													usr.class = "Immortal"
													usr.msoul += 150
													usr.mhealth += 150
													usr.soul = usr.msoul
													usr.health = usr.mhealth
													usr.mstr += 35
													usr.mdef += 25
													usr.msoulp += 15
													usr.loc = locate(26,66,2)
													var/B = rand(1,2)
													if(B == 1)
														usr.rank = "Vampire"
													if(B == 2)
														usr.rank = "Werewolf"
										switch(input("What Hair Style Would You Like?", text) in list ("Soul","Kid","Black Star"))
											if("Soul")
												usr.overlays -= usr.hair
												var/hairred = input("How much red do you want to put into your hair?") as num
												var/hairblue = input("How much blue do you want to put into your hair?") as num
												var/hairgreen = input("How much green do you want to put into your hair?") as num
												var/hairover = 'SoulHair.dmi'
												hairover += rgb(hairred,hairgreen,hairblue)
												usr.hair = hairover
												usr.overlays += usr.hair
											if("Kid")
												usr.overlays -= usr.hair
												var/hairred = input("How much red do you want to put into your hair?") as num
												var/hairblue = input("How much blue do you want to put into your hair?") as num
												var/hairgreen = input("How much green do you want to put into your hair?") as num
												var/hairover = 'KidHair.dmi'
												hairover += rgb(hairred,hairgreen,hairblue)
												usr.hair = hairover
												usr.overlays += usr.hair
											if("Black Star")
												usr.overlays -= usr.hair
												var/hairred = input("How much red do you want to put into your hair?") as num
												var/hairblue = input("How much blue do you want to put into your hair?") as num
												var/hairgreen = input("How much green do you want to put into your hair?") as num
												var/hairover = 'StarHair.dmi'
												hairover += rgb(hairred,hairgreen,hairblue)
												usr.hair = hairover
												usr.overlays += usr.hair
									if("Female")
										usr.Gender = "Female"
										usr.icon = 'Base2.dmi'
										switch(input("Which Class Do You Want To Play As?", text) in list ("Meister","Witch","Immortal(Kenshin Etc)"))
											if("Meister")
												var/R = rand (1,5)
												if(R == 1)
													usr.weapon = "Scythe"
												if(R == 2)
													usr.weapon = "Ninja"
												if(R == 3)
													usr.weapon = "Demon Guns"
												if(R == 4)
													usr.weapon = "Dagger"
												if(R == 5)
													usr.weapon = "Sword"
												if(R == 6)
													usr.weapon = "Spear"
												if(R == 7)
													usr.weapon = "Fists"
												if(R == 8)
													usr.weapon = "Lantern"
												usr.rank = "One Star Technician"
												usr.class = "Meister"
												usr.msoul += 55
												usr.mhealth += 25
												usr.soul = usr.msoul
												usr.health = usr.mhealth
												usr.mstr += 10
												usr.mdef += 5
												usr.msoulp += 5
												usr.loc = locate(26,66,2)
											if("Witch")
												usr.class = "Witch"
												usr.msoul += 75
												usr.mhealth += 75
												usr.soul = usr.msoul
												usr.health = usr.mhealth
												usr.mstr += 5
												usr.mdef += 10
												usr.msoulp += 15
												usr.rank = "Caster"
												usr.loc = locate(26,66,2)
											if("Black Blood User")
												usr.class = "Black Blood User"
												usr.msoul += 150
												usr.mhealth += 150
												usr.soul = usr.msoul
												usr.health = usr.mhealth
												usr.mstr += 15
												usr.mdef += 15
												usr.msoulp += 15
												usr.loc = locate(26,66,2)
											if("Immortal(Kenshin Etc)")
												var/R = rand (1,900)
												if(R >= 895)
													usr.class = "Kishin"
													usr.msoul += 225
													usr.mhealth += 225
													usr.rank = "Stage 1"
													usr.soul = usr.msoul
													usr.health = usr.mhealth
													usr.mstr += 55
													usr.mdef += 55
													usr.msoulp += 55
													usr.loc = locate(26,66,2)
												else
													usr.class = "Immortal"
													usr.msoul += 155
													usr.mhealth += 155
													usr.soul = usr.msoul
													usr.health = usr.mhealth
													usr.mstr += 35
													usr.mdef += 25
													usr.msoulp += 15
													usr.loc = locate(26,66,2)
													var/B = rand(1,2)
													if(B == 1)
														usr.rank = "Succubus"
													if(B == 2)
														usr.rank = "Shape Shifter"
										switch(input("What Hair Style Would You Like?", text) in list ("Maka","Tsubaki"))
											if("Maka")
												usr.overlays -= usr.hair
												var/hairred = input("How much red do you want to put into your hair?") as num
												var/hairblue = input("How much blue do you want to put into your hair?") as num
												var/hairgreen = input("How much green do you want to put into your hair?") as num
												var/hairover = 'MakaHair.dmi'
												hairover += rgb(hairred,hairgreen,hairblue)
												usr.hair = hairover
												usr.overlays += usr.hair
											if("Tsubaki")
												usr.overlays -= usr.hair
												var/hairred = input("How much red do you want to put into your hair?") as num
												var/hairblue = input("How much blue do you want to put into your hair?") as num
												var/hairgreen = input("How much green do you want to put into your hair?") as num
												var/hairover = 'TsubakiHair.dmi'
												hairover += rgb(hairred,hairgreen,hairblue)
												usr.hair = hairover
												usr.overlays += usr.hair
											if("Black Star")
												usr.overlays -= usr.hair
												var/hairred = input("How much red do you want to put into your hair?") as num
												var/hairblue = input("How much blue do you want to put into your hair?") as num
												var/hairgreen = input("How much green do you want to put into your hair?") as num
												var/hairover = 'StarHair.dmi'
												hairover += rgb(hairred,hairgreen,hairblue)
												usr.hair = hairover
												usr.overlays += usr.hair
							if("Load")
								usr.Load()
							if("Delete")
								usr.Delete()
					if("Save Slot 2")
						usr.saveslot = "Two"
						switch(input("Would you like to create a New Character, Or Load a Current One?") in list ("New", "Load", "Delete"))
							if("New")
								rename
								var/name = input("","What name would you like?") as text|null
								if(!usr)
									return
								if(length(name) < 2)
									alert("Your name must be longer than two characters!")
									goto rename
									return
								usr.name="[name]"
								switch(alert(usr, "What is your Gender?", "Gender", "Male","Female"))
									if("Male")
										usr.Gender = "Male"
										usr.icon = 'Base.dmi'
										switch(input("Which Class Do You Want To Play As?", text) in list ("Meister","Witch","Immortal(Kenshin Etc)"))
											if("Meister")
												var/R = rand (1,5)
												if(R == 1)
													usr.weapon = "Scythe"
												if(R == 2)
													usr.weapon = "Ninja"
												if(R == 3)
													usr.weapon = "Demon Guns"
												if(R == 4)
													usr.weapon = "Dagger"
												if(R == 5)
													usr.weapon = "Sword"
												if(R == 6)
													usr.weapon = "Spear"
												if(R == 7)
													usr.weapon = "Fists"
												if(R == 8)
													usr.weapon = "Lantern"
												usr.class = "Meister"
												usr.rank = "One Star Technician"
												usr.msoul += 50
												usr.mhealth += 50
												usr.soul = usr.msoul
												usr.health = usr.mhealth
												usr.mstr += 10
												usr.mdef += 5
												usr.msoulp += 5
												usr.loc = locate(26,66,2)
											if("Witch")
												usr.class = "Witch"
												usr.msoul += 150
												usr.mhealth += 150
												usr.soul = usr.msoul
												usr.health = usr.mhealth
												usr.mstr += 5
												usr.rank = "Caster"
												usr.mdef += 10
												usr.msoulp += 15
												usr.loc = locate(26,66,2)
											if("Black Blood User")
												usr.class = "Black Blood User"
												usr.msoul += 150
												usr.mhealth += 150
												usr.soul = usr.msoul
												usr.health = usr.mhealth
												usr.mstr += 15
												usr.mdef += 15
												usr.msoulp += 15
												usr.loc = locate(26,66,2)
											if("Immortal(Kenshin Etc)")
												var/R = rand (1,900)
												if(R >= 895)
													usr.class = "Kishin"
													usr.msoul += 350
													usr.mhealth += 350
													usr.rank = "Stage 1"
													usr.soul = usr.msoul
													usr.health = usr.mhealth
													usr.mstr += 55
													usr.mdef += 55
													usr.msoulp += 55
													usr.loc = locate(26,66,2)
												else
													usr.class = "Immortal"
													usr.msoul += 150
													usr.mhealth += 150
													usr.soul = usr.msoul
													usr.health = usr.mhealth
													usr.mstr += 35
													usr.mdef += 25
													usr.msoulp += 15
													usr.loc = locate(26,66,2)
													var/B = rand(1,2)
													if(B == 1)
														usr.rank = "Vampire"
													if(B == 2)
														usr.rank = "Werewolf"
										switch(input("What Hair Style Would You Like?", text) in list ("Soul","Kid","Black Star"))
											if("Soul")
												usr.overlays -= usr.hair
												var/hairred = input("How much red do you want to put into your hair?") as num
												var/hairblue = input("How much blue do you want to put into your hair?") as num
												var/hairgreen = input("How much green do you want to put into your hair?") as num
												var/hairover = 'SoulHair.dmi'
												hairover += rgb(hairred,hairgreen,hairblue)
												usr.hair = hairover
												usr.overlays += usr.hair
											if("Kid")
												usr.overlays -= usr.hair
												var/hairred = input("How much red do you want to put into your hair?") as num
												var/hairblue = input("How much blue do you want to put into your hair?") as num
												var/hairgreen = input("How much green do you want to put into your hair?") as num
												var/hairover = 'KidHair.dmi'
												hairover += rgb(hairred,hairgreen,hairblue)
												usr.hair = hairover
												usr.overlays += usr.hair
											if("Black Star")
												usr.overlays -= usr.hair
												var/hairred = input("How much red do you want to put into your hair?") as num
												var/hairblue = input("How much blue do you want to put into your hair?") as num
												var/hairgreen = input("How much green do you want to put into your hair?") as num
												var/hairover = 'StarHair.dmi'
												hairover += rgb(hairred,hairgreen,hairblue)
												usr.hair = hairover
												usr.overlays += usr.hair
									if("Female")
										usr.Gender = "Female"
										usr.icon = 'Base2.dmi'
										switch(input("Which Class Do You Want To Play As?", text) in list ("Meister","Witch","Immortal(Kenshin Etc)"))
											if("Meister")
												var/R = rand (1,5)
												if(R == 1)
													usr.weapon = "Scythe"
												if(R == 2)
													usr.weapon = "Ninja"
												if(R == 3)
													usr.weapon = "Demon Guns"
												if(R == 4)
													usr.weapon = "Dagger"
												if(R == 5)
													usr.weapon = "Sword"
												if(R == 6)
													usr.weapon = "Spear"
												if(R == 7)
													usr.weapon = "Fists"
												if(R == 8)
													usr.weapon = "Lantern"
												usr.rank = "One Star Technician"
												usr.class = "Meister"
												usr.msoul += 55
												usr.mhealth += 25
												usr.soul = usr.msoul
												usr.health = usr.mhealth
												usr.mstr += 10
												usr.mdef += 5
												usr.msoulp += 5
												usr.loc = locate(26,66,2)
											if("Witch")
												usr.class = "Witch"
												usr.msoul += 75
												usr.mhealth += 75
												usr.soul = usr.msoul
												usr.health = usr.mhealth
												usr.mstr += 5
												usr.mdef += 10
												usr.msoulp += 15
												usr.rank = "Caster"
												usr.loc = locate(26,66,2)
											if("Black Blood User")
												usr.class = "Black Blood User"
												usr.msoul += 150
												usr.mhealth += 150
												usr.soul = usr.msoul
												usr.health = usr.mhealth
												usr.mstr += 15
												usr.mdef += 15
												usr.msoulp += 15
												usr.loc = locate(26,66,2)
											if("Immortal(Kenshin Etc)")
												var/R = rand (1,900)
												if(R >= 895)
													usr.class = "Kishin"
													usr.msoul += 225
													usr.mhealth += 225
													usr.rank = "Stage 1"
													usr.soul = usr.msoul
													usr.health = usr.mhealth
													usr.mstr += 55
													usr.mdef += 55
													usr.msoulp += 55
													usr.loc = locate(26,66,2)
												else
													usr.class = "Immortal"
													usr.msoul += 155
													usr.mhealth += 155
													usr.soul = usr.msoul
													usr.health = usr.mhealth
													usr.mstr += 35
													usr.mdef += 25
													usr.msoulp += 15
													usr.loc = locate(26,66,2)
													var/B = rand(1,2)
													if(B == 1)
														usr.rank = "Succubus"
													if(B == 2)
														usr.rank = "Shape Shifter"
										switch(input("What Hair Style Would You Like?", text) in list ("Maka","Tsubaki"))
											if("Maka")
												usr.overlays -= usr.hair
												var/hairred = input("How much red do you want to put into your hair?") as num
												var/hairblue = input("How much blue do you want to put into your hair?") as num
												var/hairgreen = input("How much green do you want to put into your hair?") as num
												var/hairover = 'MakaHair.dmi'
												hairover += rgb(hairred,hairgreen,hairblue)
												usr.hair = hairover
												usr.overlays += usr.hair
											if("Tsubaki")
												usr.overlays -= usr.hair
												var/hairred = input("How much red do you want to put into your hair?") as num
												var/hairblue = input("How much blue do you want to put into your hair?") as num
												var/hairgreen = input("How much green do you want to put into your hair?") as num
												var/hairover = 'TsubakiHair.dmi'
												hairover += rgb(hairred,hairgreen,hairblue)
												usr.hair = hairover
												usr.overlays += usr.hair
											if("Black Star")
												usr.overlays -= usr.hair
												var/hairred = input("How much red do you want to put into your hair?") as num
												var/hairblue = input("How much blue do you want to put into your hair?") as num
												var/hairgreen = input("How much green do you want to put into your hair?") as num
												var/hairover = 'StarHair.dmi'
												hairover += rgb(hairred,hairgreen,hairblue)
												usr.hair = hairover
												usr.overlays += usr.hair
							if("Load")
								usr.Load()
							if("Delete")
								usr.Delete()
					if("Save Slot 3")
						usr.saveslot = "Three"
						switch(input("Would you like to create a New Character, Or Load a Current One?") in list ("New", "Load", "Delete"))
							if("New")
								rename
								var/name = input("","What name would you like?") as text|null
								if(!usr)
									return
								if(length(name) < 2)
									alert("Your name must be longer than two characters!")
									goto rename
									return
								usr.name="[name]"
								switch(alert(usr, "What is your Gender?", "Gender", "Male","Female"))
									if("Male")
										usr.Gender = "Male"
										usr.icon = 'Base.dmi'
										switch(input("Which Class Do You Want To Play As?", text) in list ("Meister","Witch","Immortal(Kenshin Etc)"))
											if("Meister")
												var/R = rand (1,5)
												if(R == 1)
													usr.weapon = "Scythe"
												if(R == 2)
													usr.weapon = "Ninja"
												if(R == 3)
													usr.weapon = "Demon Guns"
												if(R == 4)
													usr.weapon = "Dagger"
												if(R == 5)
													usr.weapon = "Sword"
												if(R == 6)
													usr.weapon = "Spear"
												if(R == 7)
													usr.weapon = "Fists"
												if(R == 8)
													usr.weapon = "Lantern"
												usr.class = "Meister"
												usr.rank = "One Star Technician"
												usr.msoul += 50
												usr.mhealth += 50
												usr.soul = usr.msoul
												usr.health = usr.mhealth
												usr.mstr += 10
												usr.mdef += 5
												usr.msoulp += 5
												usr.loc = locate(26,66,2)
											if("Witch")
												usr.class = "Witch"
												usr.msoul += 150
												usr.mhealth += 150
												usr.soul = usr.msoul
												usr.health = usr.mhealth
												usr.mstr += 5
												usr.rank = "Caster"
												usr.mdef += 10
												usr.msoulp += 15
												usr.loc = locate(26,66,2)
											if("Black Blood User")
												usr.class = "Black Blood User"
												usr.msoul += 150
												usr.mhealth += 150
												usr.soul = usr.msoul
												usr.health = usr.mhealth
												usr.mstr += 15
												usr.mdef += 15
												usr.msoulp += 15
												usr.loc = locate(26,66,2)
											if("Immortal(Kenshin Etc)")
												var/R = rand (1,900)
												if(R >= 895)
													usr.class = "Kishin"
													usr.msoul += 350
													usr.mhealth += 350
													usr.rank = "Stage 1"
													usr.soul = usr.msoul
													usr.health = usr.mhealth
													usr.mstr += 55
													usr.mdef += 55
													usr.msoulp += 55
													usr.loc = locate(26,66,2)
												else
													usr.class = "Immortal"
													usr.msoul += 150
													usr.mhealth += 150
													usr.soul = usr.msoul
													usr.health = usr.mhealth
													usr.mstr += 35
													usr.mdef += 25
													usr.msoulp += 15
													usr.loc = locate(26,66,2)
													var/B = rand(1,2)
													if(B == 1)
														usr.rank = "Vampire"
													if(B == 2)
														usr.rank = "Werewolf"
										switch(input("What Hair Style Would You Like?", text) in list ("Soul","Kid","Black Star"))
											if("Soul")
												usr.overlays -= usr.hair
												var/hairred = input("How much red do you want to put into your hair?") as num
												var/hairblue = input("How much blue do you want to put into your hair?") as num
												var/hairgreen = input("How much green do you want to put into your hair?") as num
												var/hairover = 'SoulHair.dmi'
												hairover += rgb(hairred,hairgreen,hairblue)
												usr.hair = hairover
												usr.overlays += usr.hair
											if("Kid")
												usr.overlays -= usr.hair
												var/hairred = input("How much red do you want to put into your hair?") as num
												var/hairblue = input("How much blue do you want to put into your hair?") as num
												var/hairgreen = input("How much green do you want to put into your hair?") as num
												var/hairover = 'KidHair.dmi'
												hairover += rgb(hairred,hairgreen,hairblue)
												usr.hair = hairover
												usr.overlays += usr.hair
											if("Black Star")
												usr.overlays -= usr.hair
												var/hairred = input("How much red do you want to put into your hair?") as num
												var/hairblue = input("How much blue do you want to put into your hair?") as num
												var/hairgreen = input("How much green do you want to put into your hair?") as num
												var/hairover = 'StarHair.dmi'
												hairover += rgb(hairred,hairgreen,hairblue)
												usr.hair = hairover
												usr.overlays += usr.hair
									if("Female")
										usr.Gender = "Female"
										usr.icon = 'Base2.dmi'
										switch(input("Which Class Do You Want To Play As?", text) in list ("Meister","Witch","Immortal(Kenshin Etc)"))
											if("Meister")
												var/R = rand (1,5)
												if(R == 1)
													usr.weapon = "Scythe"
												if(R == 2)
													usr.weapon = "Ninja"
												if(R == 3)
													usr.weapon = "Demon Guns"
												if(R == 4)
													usr.weapon = "Dagger"
												if(R == 5)
													usr.weapon = "Sword"
												if(R == 6)
													usr.weapon = "Spear"
												if(R == 7)
													usr.weapon = "Fists"
												if(R == 8)
													usr.weapon = "Lantern"
												usr.rank = "One Star Technician"
												usr.class = "Meister"
												usr.msoul += 55
												usr.mhealth += 25
												usr.soul = usr.msoul
												usr.health = usr.mhealth
												usr.mstr += 10
												usr.mdef += 5
												usr.msoulp += 5
												usr.loc = locate(26,66,2)
											if("Witch")
												usr.class = "Witch"
												usr.msoul += 75
												usr.mhealth += 75
												usr.soul = usr.msoul
												usr.health = usr.mhealth
												usr.mstr += 5
												usr.mdef += 10
												usr.msoulp += 15
												usr.rank = "Caster"
												usr.loc = locate(26,66,2)
											if("Black Blood User")
												usr.class = "Black Blood User"
												usr.msoul += 150
												usr.mhealth += 150
												usr.soul = usr.msoul
												usr.health = usr.mhealth
												usr.mstr += 15
												usr.mdef += 15
												usr.msoulp += 15
												usr.loc = locate(26,66,2)
											if("Immortal(Kenshin Etc)")
												var/R = rand (1,900)
												if(R >= 895)
													usr.class = "Kishin"
													usr.msoul += 225
													usr.mhealth += 225
													usr.rank = "Stage 1"
													usr.soul = usr.msoul
													usr.health = usr.mhealth
													usr.mstr += 55
													usr.mdef += 55
													usr.msoulp += 55
													usr.loc = locate(26,66,2)
												else
													usr.class = "Immortal"
													usr.msoul += 155
													usr.mhealth += 155
													usr.soul = usr.msoul
													usr.health = usr.mhealth
													usr.mstr += 35
													usr.mdef += 25
													usr.msoulp += 15
													usr.loc = locate(26,66,2)
													var/B = rand(1,2)
													if(B == 1)
														usr.rank = "Succubus"
													if(B == 2)
														usr.rank = "Shape Shifter"
										switch(input("What Hair Style Would You Like?", text) in list ("Maka","Tsubaki"))
											if("Maka")
												usr.overlays -= usr.hair
												var/hairred = input("How much red do you want to put into your hair?") as num
												var/hairblue = input("How much blue do you want to put into your hair?") as num
												var/hairgreen = input("How much green do you want to put into your hair?") as num
												var/hairover = 'MakaHair.dmi'
												hairover += rgb(hairred,hairgreen,hairblue)
												usr.hair = hairover
												usr.overlays += usr.hair
											if("Tsubaki")
												usr.overlays -= usr.hair
												var/hairred = input("How much red do you want to put into your hair?") as num
												var/hairblue = input("How much blue do you want to put into your hair?") as num
												var/hairgreen = input("How much green do you want to put into your hair?") as num
												var/hairover = 'TsubakiHair.dmi'
												hairover += rgb(hairred,hairgreen,hairblue)
												usr.hair = hairover
												usr.overlays += usr.hair
											if("Black Star")
												usr.overlays -= usr.hair
												var/hairred = input("How much red do you want to put into your hair?") as num
												var/hairblue = input("How much blue do you want to put into your hair?") as num
												var/hairgreen = input("How much green do you want to put into your hair?") as num
												var/hairover = 'StarHair.dmi'
												hairover += rgb(hairred,hairgreen,hairblue)
												usr.hair = hairover
												usr.overlays += usr.hair
							if("Load")
								usr.Load()
							if("Delete")
								usr.Delete()




turf/Shibusen
	cliff
		icon = 'Shibusen.dmi'
		icon_state = "cliff"
		density = 1
	floor
		icon = 'Shibusen.dmi'
		icon_state = "floor"
	path
		icon = 'Shibusen.dmi'
		icon_state = "path"
	path2
		icon = 'Shibusen.dmi'
		icon_state = "path2"
	Side_Walk1
		icon = 'Shibusen.dmi'
		icon_state = "s1"
	Side_Walk2
		icon = 'Shibusen.dmi'
		icon_state = "s2"
	Side_Walk3
		icon = 'Shibusen.dmi'
		icon_state = "s3"
	Side_Walk4
		icon = 'Shibusen.dmi'
		icon_state = "s4"
	Side_Walk5
		icon = 'Shibusen.dmi'
		icon_state = "s5"
	Side_Walk6
		icon = 'Shibusen.dmi'
		icon_state = "s6"
	Stairs1
		icon = 'Shibusen.dmi'
		icon_state = "stairs1"
	Stairs2
		icon = 'Shibusen.dmi'
		icon_state = "stairs2"
	House
		icon = 'House.png'
		layer = 999
	Blair
		icon = 'Blair.png'
		layer = 999
	Hospital
		icon = 'Hosp.png'
		layer = 999
	Shibusen
		icon = 'Shibusen.png'
		layer = 999
	wall1
		icon = 'Shibusen.dmi'
		icon_state = "wall1"
		density = 1
	wall2
		icon = 'Shibusen.dmi'
		icon_state = "wall2"
		density = 1
	wall3
		icon = 'Shibusen.dmi'
		icon_state = "wall3"
		density = 1


turf/Graveyard
	Grave_1
		icon = 'Graveyard.dmi'
		icon_state = "2"
		density = 1
	Grave_2
		icon = 'Graveyard.dmi'
		icon_state = "3"
		density = 1
	Grave_3
		icon = 'Graveyard.dmi'
		icon_state = "1"
		density = 1
	Grave_Dirt
		icon = 'Graveyard.dmi'
		icon_state = "4"
	Ground
		icon = 'Graveyard.dmi'
		icon_state = "ground"
	Fence_1
		icon = 'Graveyard.dmi'
		icon_state = "fence1"
		density = 1
	Fence_2
		icon = 'Graveyard.dmi'
		icon_state = "fence2"
		density = 1
	Fence_3
		icon = 'Graveyard.dmi'
		icon_state = "fence3"
		density = 1


















