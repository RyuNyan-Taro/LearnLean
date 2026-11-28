#eval String.append "Hello" " type"

#eval String.append "Great " (String.append "oak " "tree")
#eval String.append "it is " (if 1 > 2 then "yes" else "no")
--the below is error of could not synthesize a `Repr` or `ToString` instance for type
--#eval String.append "it is"
#eval String.append "it is " (if 1 > 2 then "yes" else "no")
#eval 42 + 19
#eval String.append "A" (String.append "B" "C")
#eval String.append (String.append "A" "B") "C"
#eval if 3 == 3 then 5 else 7
#eval if 3 == 4 then "equal" else "not equal"