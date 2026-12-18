mob
	verb
		Say(msg as text)
			set category = "Chat"
			if(!usr.OOC)
				usr << "<b><font color = green>You Are Muted!"
				return
			if(usr.GMlevel >= 10&&usr.GMlevel <= 40)
				view(8) << "<b><font color = yellow>(Chat Moderator)([usr.class])[usr] says:<b><font color = white>[msg]"
			if(usr.GMlevel >= 50&&usr.GMlevel <= 60)
				view(8) << "<b><font color = yellow>(Moderator)([usr.class])[usr] says:<b><font color = white>[msg]"
			if(usr.GMlevel == 70)
				view(8) << "<b><font color = yellow>(Head Moderator)([usr.class])[usr] says:<b><font color = white>[msg]"
			if(usr.GMlevel == 80)
				view(8) << "<b><font color = yellow>(Administrator)([usr.class])[usr] says:<b><font color = white>[msg]"
			if(usr.GMlevel == 100)
				view(8) << "<b><font color = yellow>(System Operator)([usr.class])[usr] says:<b><font color = white>[msg]"
			if(usr.GMlevel == 0)
				view(8) << "<b><font color = yellow>([usr.class])[usr.name] says:<b><font color = white>[msg]"
		Wsay(msg as text)
			set category = "Chat"
			if(!usr.OOC)
				usr << "<b><font color = green>You Are Muted!"
				return
			else
				if(usr.GMlevel >= 10&&usr.GMlevel <= 40)
					world << "<b><font color = blue>(Chat Moderator)([usr.class])[usr.name] Wsays:<b><font color = white>[msg]"
				if(usr.GMlevel >= 50&&usr.GMlevel <= 60)
					world << "<b><font color = blue>(Moderator)([usr.class])[usr.name] Wsays:<b><font color = white>[msg]"
				if(usr.GMlevel == 70)
					world << "<b><font color = blue>(Head Moderator)([usr.class])[usr.name] Wsays:<b><font color = white>[msg]"
				if(usr.GMlevel == 80)
					world << "<b><font color = blue>(Administrator)([usr.class])[usr.name] Wsays:<b><font color = white>[msg]"
				if(usr.GMlevel == 100)
					world << "<b><font color = blue>(System Operator)([usr.class])[usr.name] Wsays:<b><font color = white>[msg]"
				if(usr.GMlevel == 0)
					world << "<b><font color = blue>([usr.class])[usr.name] Wsays:<b><font color = white>[msg]"
				if(AFKcheckin == 1&&usr.checked == 0)
					usr.checked = 1
					usr << "<b>You have Verfied, for the AFK check"
		Whisper(M as mob in world, msg as text)
			set category = "Chat"
			if(!usr.OOC)
				usr << "<b><font color = green>You Are Muted!"
				return
			M << "<b><font color = red>[usr] whispers:<b><font color = white>[msg]"
		Emote(msg as text)
			set category = "Chat"
			if(!usr.OOC)
				usr << "<b><font color = green>You Are Muted!"
				return
			world << "<b><font color = red>*[usr] [msg]*"

