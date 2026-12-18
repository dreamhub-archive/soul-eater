mob
	DblClick()
		..()
		if(usr.ccheck)
			return
		if(src.client)
			usr.ccheck = 1
			usr << "<center><b><font color = blue>Name:[src]"
			usr << "<center><b><font color = blue>Age [src.age]"
			usr << "<center><b><font color = blue>Level [src.level]"
			usr << "<center><b><font color = blue>Class: [src.class]"
			if(src.class == "Meister")
				usr << "<center><b><font color = blue>Rank: [src.rank]"
				usr << "<center><b><font color = blue>Tech Type: [src.Type]"
			usr << "<center><b><font color = blue>Pvp Kills: [src.pkills]"
			sleep(30)
		if(usr)
			usr.ccheck = 0


mob
 verb
  Players_Online()
   if(usr.who)
    return
  	var/tmp/C = 0
  	var/tmp/G = 0
  	usr.who = 1
  	usr << "<font size=1><b><font color=red><center>~~~~~Players Online~~~~~"
  	for(var/mob/M in world)
  		if(M.client)
  			C += 1
  			if(M.GMlevel >=10)
  			 if(M.Gender == "Male")
  			  usr << "<center><font size=1><b><font color=white>[M.name]([M.key])(GM Level-[M.GMlevel])-He is a GM"
  			  G += 1
  			 if(M.Gender == "Female")
  			  usr << "<center><font size=1><b><font color=white>[M.name]([M.key])(GM Level-[M.GMlevel])-She is a GM"
  			  G += 1
  			if(M.GMlevel <=0)
  			 if(M.Gender == "Male")
  			  usr << "<center><b><FONT FACE=Palatino Linotype><FONT COLOR=#808080>[M.name]([M.key])-Male"
  			 if(M.Gender == "Female")
  			  usr << "<center><b><FONT FACE=Palatino Linotype><FONT COLOR=#808080>[M.name]([M.key])-Female"
  	usr << "<center><b><font color = silver>[C] Players Online!"
  	usr<< "<center><b><font color = white>[G] GMs Online!"
   sleep(150)
   usr.who = 0
mob
 var
  tmp/who = 0