def m : Nat := 1
def n : Nat := 0
def b1 : Bool := true
def b2 : Bool := false

#check m
#check n
#check b1
#check b2
#check n + 0
#check m * (n + 0)
#check m + 0
#check b1
#check b1 && b2
#check b1 || b2
#check true
#eval 5 * 4
#eval m + 2

#check Nat → Nat
#check Nat -> Nat
#check Nat × Nat
#check Prod Nat Nat
#check (Nat × Nat) -> Nat
#check Nat.succ
#check (0, 1)
#check Nat.add
#check Nat.succ 3
#check Nat.add 3 4
#check (4, 7).1
#check (4, 7).2
#eval Nat.succ 4
#eval Nat.add 5 4
#eval (3, 5).1
#eval (3, 5).2
#eval (3, 5)