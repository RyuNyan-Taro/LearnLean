def double (x : Nat) : Nat :=
  x + x

#check double

#eval double 3

def pi := 3.141592654

def add (x y : Nat) := x + y
#check add

#eval add 1 3

def greater (x y : Nat) :=
  if x > y then x
  else y

#eval greater 1 0

def doTwice (f : Nat → Nat) (x : Nat) :=
  f (f x)

#eval doTwice double 3
#eval doTwice double 2

def compose (α β γ : Type) (g : β → γ) (f : α → β) (x : α) : γ :=
  g (f x)

def square (x : Nat) :=
  x * x

#eval compose Nat Nat Nat double square 3
#check compose Nat Nat Nat double

