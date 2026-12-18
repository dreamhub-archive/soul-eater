mob
	Clothing_Seller
		icon = 'npcs.dmi'
		icon_state = "clothing"
		name = "{NPC}Clothes Shop Employee"
		npc = 1
		verb
			Talk()
				set category = "NPC's"
				set src in oview(2)
				switch(input("Yo sup, wanna buy some clothes?", text) in list ("Yes","No"))
					if("Yes")
						switch(input("What do you want to buy?", text) in list ("Shirt","Pants","Jacket"))
							if("Shirt")
								if(usr.money <= 50)
									usr << "<b>Not enough money come back when you have $50"
									return
								else
									var/K = new/obj/Shirt
									var/cloth = input("Input a Red Ammount of Color") as num
									var/clothb = input("Input a Blue Ammount of Color?") as num
									var/clothg = input("Input a Green Ammount of Color?") as num
									K:icon += rgb(cloth,clothg,clothb)
									K:loc = usr
									usr << "<b>Thanks and come again!!"
									usr.money -= 50
							if("Pants")
								if(usr.money <= 50)
									usr << "<b>Not enough money come back when you have $50"
									return
								else
									var/K = new/obj/Pants
									var/cloth = input("Input a Red Ammount of Color") as num
									var/clothb = input("Input a Blue Ammount of Color?") as num
									var/clothg = input("Input a Green Ammount of Color?") as num
									K:icon += rgb(cloth,clothg,clothb)
									K:loc = usr
									usr << "<b>Thanks and come again!!"
									usr.money -= 50
							if("Jacket")
								if(usr.money <= 50)
									usr << "<b>Not enough money come back when you have $50"
									return
								else
									var/K = new/obj/Jacket
									var/cloth = input("Input a Red Ammount of Color") as num
									var/clothb = input("Input a Blue Ammount of Color?") as num
									var/clothg = input("Input a Green Ammount of Color?") as num
									K:icon += rgb(cloth,clothg,clothb)
									K:loc = usr
									usr << "<b>Thanks and come again!!"
									usr.money -= 50
mob
	Barber
		icon = 'npcs.dmi'
		icon_state = "barber"
		name = "{NPC}Barber"
		npc = 1
		verb
			Talk()
				set category = "NPC's"
				set src in oview(2)
				if(usr.Gender == "Male")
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
				if(usr.Gender == "Female")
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
mob
	Stein
		icon = 'npcs.dmi'
		icon_state = "stein"
		name = "{NPC}Professor Stein"
		npc = 1
		verb
			Talk()
				set category = "NPC's"
				set src in oview(2)
				alert("You should study for your tests!")
				if(usr.inquest2 == 1)
					usr << "<b><font color = yellow>Stein: Thanks for these reports let me train you a bit."
					usr.statpoints += rand(1,3)
					usr.exp += rand(10,26)
					usr.level_up()
					usr.questing = 0
					usr.inquest2 = 0



mob
	shinigami1
		icon = 'Shinigami.png'
		name = "{NPC}Shinigami-Sama"
		npc = 1
		verb
			Talk()
				set category = "NPC's"
				set src in oview(2)
				switch(input("Aoi Hello! [src] need a Quest?", text) in list ("Yes","No"))
					if("Yes")
						switch(input("Which Rank Quest?", text) in list ("One Star","Two Star","Three Star","Four Star","Five Star"))
							if("One Star")
								if(usr.questing == 1&&usr.questfin == 0)
									usr << "<b>Finish the quest you already have ^_^"
									return
								else
									switch(input("Pick a Quest?", text) in list ("Collect 10 Kishin Souls","Deliver Reports To Stein","Defeat Sid in a Spar"))
										if("Collect 10 Kishin Souls")
											usr.questing = 1
											usr.questfin = 0
											usr.inquest1 = 1
											usr << "<b>You have accepted this quest and now need to collect 10 kishin souls"
											usr.questsouls = 0
										if("Deliver Reports To Stein")
											usr.questing = 1
											usr.questfin = 0
											usr.inquest2 = 1
											usr << "<b>You have accepted this quest and now need to Deliver a report to stein, he should be near the bottom left of death city"
										if("Defeat Sid in a Spar")
											usr.questing = 1
											usr.questfin = 0
											usr.inquest3 = 1
											usr << "<b>You have accepted this quest and now need to Defeat Sid he should be in the graveyard near the top left of death city by the mountain bottom"
							if("Two Star")
								if(usr.rank == "One Star Technician")
									usr << "<b>Sorry your only a One Star Tech, you need to be a Two star to accept this quest"
									return
								if(usr.questing == 1&&usr.questfin == 0)
									usr << "<b>Finish the quest you already have ^_^"
									return
								else
									switch(input("Pick a Quest?", text) in list ("Collect 30 Kishin Souls","Defeat Blair Witch"))
										if("Collect 30 Kishin Souls")
											usr.questing = 1
											usr.questfin = 0
											usr.inquest4 = 1
											usr << "<b>You have accepted this quest and now need to collect 30 kishin souls"
											usr.questsouls = 0
										if("Defeat Blair Witch")
											usr.questing = 1
											usr.questfin = 0
											usr.inquest5 = 1
											usr << "<b>You have accepted this quest and now need to Defeat Blair Witch she should be near the middle right of Death city!"
							if("Three Star")
								if(usr.rank == "One Star Technician")
									usr << "<b>Sorry your only a One Star Tech, you need to be a Three star to accept this quest"
									return
								if(usr.rank == "Two Star Technician")
									usr << "<b>Sorry your only a Two Star Tech, you need to be a Three star to accept this quest"
									return
								if(usr.questing == 1&&usr.questfin == 0)
									usr << "<b>Finish the quest you already have ^_^"
									return
								else
									switch(input("Pick a Quest?", text) in list ("Collect 50 Kishin Souls","Pyramid Raid"))
										if("Collect 50 Kishin Souls")
											usr.questing = 1
											usr.questfin = 0
											usr.inquest6 = 1
											usr << "<b>You have accepted this quest and now need to collect 50 kishin souls"
											usr.questsouls = 0
										if("Pyramid Raid")
											usr.questing = 1
											usr.questfin = 0
											usr.inquest7 = 1
											usr << "<b>You have accepted this quest and now need to inspect the pyramids south of death city, though they look morel ike mountains but im sure you will find them, dont forget to beat the pharoh!"


