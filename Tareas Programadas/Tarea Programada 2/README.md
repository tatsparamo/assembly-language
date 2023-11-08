# *BOMB LAB*
- *Autor:* Tatiana Paramo 
- *Carnet:* C25795
---
## EXPLOSIONES DURANTE EL PROCESO
#### La bomba nunca exploto ya que siempre se corrio el programa usango el debbuger, y siempre se puso un break point en explode_bomb, de la siguiente forma: 

#### Iniciamos con gdb:

gdb C25795.out

#### Ponemos un break point en explode_bomb:

(gdb) b explode_bomb

#### Corremos el programa con solutions.txt:


(gdb) run solutions.txt

#### Despues nada mas probamos las entradas esperadas, en caso de no se introduzca la clave esperada, unicamente al llegar al break point del que se ve de esta forma:

Breakpoint 1, 0x0000000000401a7d in explode_bomb ()

#### Para evitar que explote solo podemos retornar o podemos finalizar el debbuger de esta forma: 

(gdb) quit

A debugging session is active.

	Inferior 1 [process 10219] will be killed.

Quit anyway? (y or n) y

#### De esa forma no explota la bomba. 
---

## CLAVES DE LA BOMBA

Aut Viam Inveniam Aut Faciam
4 5 7 10 14 19
7 a 1659
10 30 9
zpmbms
2 5 1 6 4 3

