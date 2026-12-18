
mob
	Move()
		if(src.frozen)
			return
		src.frozen = 1
		..()
		src.frozen = 0