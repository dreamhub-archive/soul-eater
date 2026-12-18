mob
	proc
		level_up()
			if(src.exp >= src.mexp)
				src << "<b><font color = purple>You gain a level!"
				src.mexp += rand(1,5)
				src.exp = 0
				src.level += 1
				src.statpoints += rand(1,3)
				src.Skillpnts += rand(0,1)
				src.skillcheck()
				src.UpdateHealth()
				src.UpdateSoul()

mob
	proc
		skillcheck()
			if(src.class == "Meister")
				if(src.level >= 10)
					if(src.gotweapon == 0)
						if(src.weapon == "Demon Guns")
							src.gotweapon = 1
							src.client.screen += new/obj/Weapon1
							src << "<b><font color = red>You can now use your weapon!"
						if(src.weapon == "Ninja")
							src.gotweapon = 1
							src.client.screen += new/obj/Weapon3
							src << "<b><font color = red>You can now use your weapon!"
						if(src.weapon == "Scythe")
							src.gotweapon = 1
							src.client.screen += new/obj/Weapon2
							src << "<b><font color = red>You can now use your weapon!"
						if(src.weapon == "Sword")
							src.gotweapon = 1
							src.client.screen += new/obj/Weapon4
							src << "<b><font color = red>You can now use your weapon!"
						if(src.weapon == "Dagger")
							src.gotweapon = 1
							src.client.screen += new/obj/Weapon5
							src << "<b><font color = red>You can now use your weapon!"
				if(src.level >= 30&&src.class == "Meister")
					if(src.rank == "One Star Technician")
						src.rank = "Two Star Technician"
						world.SetMedal("Two Star Technician", src, "Sasuke3232.SEN", "ckclan")
				if(src.level >= 60&&src.class == "Meister")
					if(src.rank == "Two Star Technician")
						src.rank = "Three Star Technician"
						world.SetMedal("Three Star Technician", src, "Sasuke3232.SEN", "ckclan")
				if(src.level >= 90&&src.class == "Meister")
					if(src.rank == "Three Star Technician")
						src.rank = "Four Star Technician"
						world.SetMedal("Four Star Technician", src, "Sasuke3232.SEN", "ckclan")
				if(src.level >= 120&&src.class == "Meister")
					if(src.rank == "Four Star Technician")
						src.rank = "Five Star Technician"
						world.SetMedal("Five Star Technician", src, "Sasuke3232.SEN", "ckclan")
				if(src.level >= 75&&src.class == "Kishin")
					if(src.rank == "Stage 1")
						src.rank = "Stage 2"
				if(src.level >= 150&&src.class == "Kishin")
					if(src.rank == "Stage 2")
						src.rank = "Stage 3"
						world.SetMedal("Kishin Stage3", src, "Sasuke3232.SEN", "ckclan")
				if(src.level >= 40&&src.class == "Witch")
					if(src.rank == "Caster")
						src.rank = "Sorceress"
				if(src.level >= 80&&src.class == "Witch")
					if(src.rank == "Sorceress")
						src.rank = "Summoner"
