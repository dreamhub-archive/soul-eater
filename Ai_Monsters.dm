mob
    souless
        A_Goon1
            icon='Kishin1.dmi'
            name="(NPC)Weak Aranche Goon"
            class="Kishin"
            New()
                ..()
                mhealth = rand(100, 175)
                health = mhealth
                msoul = rand(100, 170)
                soul = msoul
                str = rand(12, 23)
                def = rand(7, 16)
                soulp = rand(7, 13)
                expgain = rand(13,28)
            npcenemy = 1
            iskishin = 1
            player = 0
            incd1 = 0
            New()

//this line is not neccesary
                . = ..() // lets do default operations
                spawn()AI()

            Bump(mob/M)
/*					if(M in oview (1))why check for a M in the oview(1) after the AI bumped
some already, by the way oview(1,src)) so it doesnt count the src in the oview


                        src.canattack = 0
                        Battle(M)
why sending the M to the battle proc if you arent even reciving it ?

*/
                if(ismob(M)&& TARGET == M)
                    Battle() // just that would be much better
            var
                TARGET = ""

            proc
                Battle()

                    var/mob/A=locate() in get_step(src,src.dir)
                    if(src.incd1) // == 1 is not needed
//why shouldn't attack like that >,<
                        return // no no you are attacking already
                    else
                        var/damage = src.str - A.def
                        if(damage <= 1)
                            damage = 1
                        A.health -= damage
                        flick("punch",src)
                        A.damage("[damage]")
                        A.DeathCheck(src)
                        A.UpdateHealth()
                        A.UpdateSoul()
                        src.incd1 = 1
                        sleep(7)
                        src.incd1 = 0
                AI()

                    while(src)

                        for(var/mob/M in oview(4,src))
                            if(M.client&&!TARGET)
                                TARGET = M//we got a target *YAY*
                        if(TARGET)//we got a target
//pretty bad
                            walk_towards(src,TARGET,13)//lets walk to our target
                            sleep(15)
                            src.TARGET = ""
                        else
                            walk_rand(src,35) //if we got no target lets move randomize
                        sleep(5) //that's enough to break our infinite loop

        W_Goon1
            icon='Kishin2.dmi'
            name="(NPC)Possessed Body"
            class="Kishin"
            New()
                ..()
                mhealth = rand(100, 175)
                health = mhealth
                msoul = rand(100, 170)
                soul = msoul
                str = rand(12, 23)
                def = rand(7, 16)
                soulp = rand(7, 13)
                expgain = rand(13,28)
            npcenemy = 1
            iskishin = 1
            player = 0
            incd1 = 0
            New()

//this line is not neccesary
                . = ..() // lets do default operations
                spawn()AI()

            Bump(mob/M)
/*					if(M in oview (1))why check for a M in the oview(1) after the AI bumped
some already, by the way oview(1,src)) so it doesnt count the src in the oview


                        src.canattack = 0
                        Battle(M)
why sending the M to the battle proc if you arent even reciving it ?

*/
                if(ismob(M)&& TARGET == M)
                    Battle() // just that would be much better
            var
                TARGET = ""

            proc
                Battle()

                    var/mob/A=locate() in get_step(src,src.dir)
                    if(src.incd1) // == 1 is not needed
//why shouldn't attack like that >,<
                        return // no no you are attacking already
                    else
                        var/damage = src.str - A.def
                        if(damage <= 1)
                            damage = 1
                        A.health -= damage
                        flick("punch",src)
                        A.damage("[damage]")
                        A.DeathCheck(src)
                        A.UpdateHealth()
                        A.UpdateSoul()
                        src.incd1 = 1
                        sleep(7)
                        src.incd1 = 0
                AI()

                    while(src)

                        for(var/mob/M in oview(4,src))
                            if(M.client&&!TARGET)
                                TARGET = M//we got a target *YAY*
                        if(TARGET)//we got a target
//pretty bad
                            walk_towards(src,TARGET,13)//lets walk to our target
                            sleep(15)
                            src.TARGET = ""
                        else
                            walk_rand(src,35) //if we got no target lets move randomize
                        sleep(5) //that's enough to break our infinite loop


        Sid
            icon='Sid.dmi'
            name="(NPC)Sid"
            class="Meister"
            New()
                ..()
                mhealth = rand(350, 500)
                health = mhealth
                msoul = rand(300, 450)
                soul = msoul
                str = rand(55, 85)
                def = rand(40, 70)
                soulp = rand(45, 85)
                expgain = rand(15,45)
            npcenemy = 1
            sid = 1
            player = 0
            incd1 = 0
            New()

//this line is not neccesary
                . = ..() // lets do default operations
                spawn()AI()

            Bump(mob/M)
/*					if(M in oview (1))why check for a M in the oview(1) after the AI bumped
some already, by the way oview(1,src)) so it doesnt count the src in the oview


                        src.canattack = 0
                        Battle(M)
why sending the M to the battle proc if you arent even reciving it ?

*/
                if(ismob(M)&& TARGET == M)
                    Battle() // just that would be much better
            var
                TARGET = ""

            proc
                Battle()

                    var/mob/A=locate() in get_step(src,src.dir)
                    if(src.incd1) // == 1 is not needed
//why shouldn't attack like that >,<
                        return // no no you are attacking already
                    else
                        var/damage = src.str - A.def
                        if(damage <= 1)
                            damage = 1
                        A.health -= damage
                        flick("punch",src)
                        A.damage("[damage]")
                        A.DeathCheck(src)
                        A.UpdateHealth()
                        A.UpdateSoul()
                        src.incd1 = 1
                        sleep(7)
                        src.incd1 = 0
                AI()

                    while(src)

                        for(var/mob/M in oview(4,src))
                            if(M.client&&!TARGET)
                                TARGET = M//we got a target *YAY*
                        if(TARGET)//we got a target
//pretty bad
                            walk_towards(src,TARGET,13)//lets walk to our target
                            sleep(15)
                            src.TARGET = ""
                        else
                            walk_rand(src,85) //if we got no target lets move randomize
                        sleep(5) //that's enough to break our infinite loop


        Blair
            icon='Blair.dmi'
            name="(NPC)Blair Witch"
            class="Witch"
            New()
                ..()
                mhealth = rand(650, 900)
                health = mhealth
                msoul = rand(700, 1050)
                soul = msoul
                str = rand(132, 157)
                def = rand(75, 115)
                soulp = rand(100, 150)
                expgain = rand(25,65)
            npcenemy = 1
            blair = 1
            player = 0
            incd1 = 0
            New()

//this line is not neccesary
                . = ..() // lets do default operations
                spawn()AI()

            Bump(mob/M)
/*					if(M in oview (1))why check for a M in the oview(1) after the AI bumped
some already, by the way oview(1,src)) so it doesnt count the src in the oview


                        src.canattack = 0
                        Battle(M)
why sending the M to the battle proc if you arent even reciving it ?

*/
                if(ismob(M)&& TARGET == M)
                    Battle() // just that would be much better
            var
                TARGET = ""

            proc
                Battle()

                    var/mob/A=locate() in get_step(src,src.dir)
                    if(src.incd1) // == 1 is not needed
//why shouldn't attack like that >,<
                        return // no no you are attacking already
                    else
                        var/damage = src.str - A.def
                        if(damage <= 1)
                            damage = 1
                        A.health -= damage
                        view(8) << "<b>Blair Witch: Pum-Pum ,Pumpkin Punch!"
                        flick("punch",src)
                        A.damage("[damage]")
                        A.DeathCheck(src)
                        A.UpdateHealth()
                        A.UpdateSoul()
                        src.incd1 = 1
                        sleep(7)
                        src.incd1 = 0
                AI()

                    while(src)

                        for(var/mob/M in oview(4,src))
                            if(M.client&&!TARGET)
                                TARGET = M//we got a target *YAY*
                        if(TARGET)//we got a target
//pretty bad
                            walk_towards(src,TARGET,13)//lets walk to our target
                            sleep(15)
                            src.TARGET = ""
                        else
                            walk_rand(src,140) //if we got no target lets move randomize
                        sleep(5) //that's enough to break our infinite loop


        Pharoh
            icon='Kishin3.dmi'
            name="(NPC)Pharoh"
            class="Kishin"
            New()
                ..()
                mhealth = rand(1250, 1500)
                health = mhealth
                msoul = rand(950, 1550)
                soul = msoul
                str = rand(170, 250)
                def = rand(155, 200)
                soulp = rand(170, 225)
                expgain = rand(25,65)
            npcenemy = 1
            pyramid = 1
            player = 0
            incd1 = 0
            New()

//this line is not neccesary
                . = ..() // lets do default operations
                spawn()AI()

            Bump(mob/M)
/*					if(M in oview (1))why check for a M in the oview(1) after the AI bumped
some already, by the way oview(1,src)) so it doesnt count the src in the oview


                        src.canattack = 0
                        Battle(M)
why sending the M to the battle proc if you arent even reciving it ?

*/
                if(ismob(M)&& TARGET == M)
                    Battle() // just that would be much better
            var
                TARGET = ""

            proc
                Battle()

                    var/mob/A=locate() in get_step(src,src.dir)
                    if(src.incd1) // == 1 is not needed
//why shouldn't attack like that >,<
                        return // no no you are attacking already
                    else
                        var/damage = src.str - A.def
                        if(damage <= 1)
                            damage = 1
                        A.health -= damage
                        flick("punch",src)
                        A.damage("[damage]")
                        A.DeathCheck(src)
                        A.UpdateHealth()
                        A.UpdateSoul()
                        src.incd1 = 1
                        sleep(7)
                        src.incd1 = 0
                AI()

                    while(src)

                        for(var/mob/M in oview(4,src))
                            if(M.client&&!TARGET)
                                TARGET = M//we got a target *YAY*
                        if(TARGET)//we got a target
//pretty bad
                            walk_towards(src,TARGET,13)//lets walk to our target
                            sleep(15)
                            src.TARGET = ""
                        else
                            walk_rand(src,120) //if we got no target lets move randomize
                        sleep(5) //that's enough to break our infinite loop




































