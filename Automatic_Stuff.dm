world
	proc
		AutoExp()
			set background = 1
			aexp
				spawn(1000)
					for(var/mob/M in world)
						if(M.client)
							if(M.level >= 1&&M.level <= 20)
								M.exp += rand(7,14)
								M.level_up()
							if(M.level >= 21&&M.level <= 50)
								M.exp += rand(14,28)
								M.level_up()
							if(M.level >= 51&&M.level <= 75)
								M.exp += rand(28,56)
								M.level_up()
							if(M.level >= 76&&M.level <= 100)
								M.exp += rand(56,112)
								M.level_up()
							if(M.level >= 101)
								M.exp += rand(75,155)
								M.level_up()

			spawn(500)
			goto aexp


world
	proc
		Age()
			set background = 1
			Age
				spawn(89000)
					for(var/mob/M in world)
						if(M.client)
							M.age += 1
							M << "<b><font color = white>You get older!"
							if(M.age >= 101)
								M << "<b><font color = white>Your Character Has Died of Old Age!"
								if(M.saveslot == "One")
									fdel("saves/[M.key].sav1")
								if(M.saveslot == "Two")
									fdel("saves/[M.key].sav2")
								if(M.saveslot == "Three")
									fdel("saves/[M.key].sav3")
								del M
			spawn(1000)
			goto Age







world
	proc
		AFKcheck()
			set background = 1
			vara4
				spawn(15000)
					AFKcheckin = 1
					world << "<center><b><font size = 2><font color = yellow>AutoMatic AFK Check, Type to Verify Yourself!"
					for(var/mob/M in world)
						if(M.client)
							M.checkin = 0
					spawn(500)
						world << "<center><b><font size = 2><font color = yellow>10 Seconds left to verify!"
					spawn(375)
						AFKcheckin = 0
						for(var/mob/M in world)
							if(M.checkin == 0)
								del M.client
					spawn(10)
					goto vara4












