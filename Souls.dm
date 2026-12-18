obj
	kishin_soul
		name = "Kishins Soul"
		icon = 'Souls.dmi'
		icon_state = "kishin"
		verb
			Eat()
				switch(input("Do you want to eat the Soul?", text) in list ("Yes","No"))
					if("Yes")
						usr.kishinsouls += 1
						if(usr.inquest1 == 1)
							usr.questsouls += 1
						if(usr.inquest4 == 1)
							usr.questsouls += 1
						if(usr.inquest6 == 1)
							usr.questsouls += 1
						if(usr.questsouls >= 10&&usr.inquest1 == 1)
							usr.questsouls = 0
							usr.inquest1 = 0
							usr.statpoints += rand(1,5)
							usr.exp += 75
							usr.level_up()
							usr.questing = 0
							usr << "<b>You have completed the 10 Kishin Soul Collection Quest you have received stat points and exp!"
						if(usr.questsouls >= 30&&usr.inquest4 == 1)
							usr.questsouls = 0
							usr.inquest4 = 0
							usr.statpoints += rand(10,15)
							usr.exp += 125
							usr.level_up()
							usr.questing = 0
							usr << "<b>You have completed the 30 Kishin Soul Collection Quest you have received stat points and exp!"
						if(usr.questsouls >= 50&&usr.inquest6 == 1)
							usr.questsouls = 0
							usr.inquest6 = 0
							usr.statpoints += rand(20,30)
							usr.exp += 175
							usr.level_up()
							usr.questing = 0
							usr << "<b>You have completed the 50 Kishin Soul Collection Quest you have received stat points and exp!"
						del src
					if("No")
						return
			Destroy()
				del src
obj
	human_soul
		name = "Humans Soul"
		icon = 'Souls.dmi'
		icon_state = "human"
		verb
			Eat()
				switch(input("Do you want to eat the Soul?", text) in list ("Yes","No"))
					if("Yes")
						usr.humansouls += 1
						if(usr.kishinsouls >= 1)
							usr.kishinsouls = 0
							usr << "<b><font color = red>You Have Lost all your Kishin Souls!!!"
						del src
					if("No")
						return
			Destroy()
				del src
obj
	witch_soul
		name = "Witches Soul"
		icon = 'Souls.dmi'
		icon_state = "witch"
		verb
			Eat()
				switch(input("Do you want to eat the Soul(Make sure you have exactly 99 kishin souls first)?", text) in list ("Yes","No"))
					if("Yes")
						usr.witchsouls += 1
						if(usr.kishinsouls <= 98)
							usr.kishinsouls = 0
							usr.witchsouls = 0
							usr << "<b><font color = red>You Have Lost all your Kishin Souls!!!"
						del src
					if("No")
						return
			Destroy()
				del src
obj
	cat_soul
		name = "Witches Soul"
		icon = 'Souls.dmi'
		icon_state = "witch"
		verb
			Eat()
				switch(input("Do you want to eat the Soul(Make sure you have exactly 99 kishin souls first)?", text) in list ("Yes","No"))
					if("Yes")
						usr.catsouls += 1
						usr.kishinsouls = 0
						usr.witchsouls = 0
						usr << "<b><font color = red>BAKA this was A CAT SOUL! You Have Lost all your Kishin Souls!!!"
						del src
					if("No")
						return
			Destroy()
				del src