turf
	teleports
		teletohospital
			Enter(A)
				if(ismob(A))
					var/mob/M = A
					if(M.client)
						usr.loc = locate(27,62,2)
						usr.nopvp = 1
					else
						if(istype(A,/obj/)) return
		telefromhospital
			Enter(A)
				if(ismob(A))
					var/mob/M = A
					if(M.client)
						usr.loc = locate(35,23,1)
						usr.nopvp = 0
					else
						if(istype(A,/obj/)) return

		teletoshibusen
			Enter(A)
				if(ismob(A))
					var/mob/M = A
					if(M.client)
						usr.loc = locate(62,39,2)
						usr.nopvp = 1
					else
						if(istype(A,/obj/)) return
		telefromshibusen
			Enter(A)
				if(ismob(A))
					var/mob/M = A
					if(M.client)
						usr.loc = locate(44,77,1)
						usr.nopvp = 0
					else
						if(istype(A,/obj/)) return


		teletocave1
			Enter(A)
				if(ismob(A))
					var/mob/M = A
					if(M.client)
						usr.loc = locate(74,71,4)
					else
						if(istype(A,/obj/)) return
		telefromcave1
			Enter(A)
				if(ismob(A))
					var/mob/M = A
					if(M.client)
						usr.loc = locate(66,75,3)
						usr.nopvp = 0
					else
						if(istype(A,/obj/)) return

		teletocave2
			Enter(A)
				if(ismob(A))
					var/mob/M = A
					if(M.client)
						usr.loc = locate(74,71,5)
					else
						if(istype(A,/obj/)) return
		telefromcave2
			Enter(A)
				if(ismob(A))
					var/mob/M = A
					if(M.client)
						usr.loc = locate(72,32,3)
						usr.nopvp = 0
					else
						if(istype(A,/obj/)) return

		teletooutskirt1
			Enter(A)
				if(ismob(A))
					var/mob/M = A
					if(M.client)
						usr.loc = locate(28,83,3)
					else
						if(istype(A,/obj/)) return
		telefromoutskirt1
			Enter(A)
				if(ismob(A))
					var/mob/M = A
					if(M.client)
						usr.loc = locate(44,2,1)
					else
						if(istype(A,/obj/)) return

		teletooutskirt2
			Enter(A)
				if(ismob(A))
					var/mob/M = A
					if(M.client)
						usr.loc = locate(41,83,6)
					else
						if(istype(A,/obj/)) return
		telefromoutskirt2
			Enter(A)
				if(ismob(A))
					var/mob/M = A
					if(M.client)
						usr.loc = locate(29,3,3)
					else
						if(istype(A,/obj/)) return

		teletooutskirt3
			Enter(A)
				if(ismob(A))
					var/mob/M = A
					if(M.client)
						usr.loc = locate(3,50,7)
					else
						if(istype(A,/obj/)) return
		telefromoutskirt3
			Enter(A)
				if(ismob(A))
					var/mob/M = A
					if(M.client)
						usr.loc = locate(84,46,3)
					else
						if(istype(A,/obj/)) return