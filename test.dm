obj
	healthbar
		icon='Health.dmi'
		icon_state="100"
		screen_loc="1,1"

mob/proc
	UpdateHealth()
		var/health_percent = round(src.mhealth/100,10)
		if(health_percent < 0)
			health_percent = 0
		if(health_percent > 100)
			health_percent = 100
		if(src.health == src.mhealth)
			health_percent = 100
		for(var/obj/healthbar/H in src.client.screen)
			H.icon_state = "[health_percent]"

obj
	soulbar
		icon='Soul.dmi'
		icon_state="100"
		screen_loc="2,1"

mob/proc
	UpdateSoul()
		var/soul_percent = round(src.msoul/100,10)
		if(soul_percent < 0)
			soul_percent = 0
		if(soul_percent > 100)
			soul_percent = 100
		if(src.soul == src.msoul)
			soul_percent = 100
		for(var/obj/soulbar/H in src.client.screen)
			H.icon_state = "[soul_percent]"
