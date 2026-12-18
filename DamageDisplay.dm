mob/proc
    damage(var/text)
        sleep(1)
        var/CX=round((length(text)/2)*-3.65)
        for(var/i=1,i<=length(text),i++)
            src.overlays -= typesof(/obj/damage)
            var/obj/N=new/obj/damage
            N.pixel_x=CX
            N.pixel_y=1
            N.icon_state="[copytext(text,i,i+1)]"
            src.overlays+=N
            CX+=8
            spawn(7)
            src.overlays -= N


obj
	damage
		icon='Arial7pt2.dmi'
		layer=9999