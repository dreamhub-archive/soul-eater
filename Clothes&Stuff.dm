obj
 var
  worn = 0
obj
 Shirt
		name = "Shirt"
		icon = 'Shirt.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Grab()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 Pants
		name = "Pants"
		icon = 'Pants.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Grab()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 Jacket
		name = "Jacket"
		icon = 'Jacket.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Grab()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"