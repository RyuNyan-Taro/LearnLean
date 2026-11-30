#check fun (x: Nat) => x + 5
#check λ (x: Nat) => x + 5

def f (n : Nat) : String := toString n
def g (s : String) : Bool := s.length > 0

#check fun x : Nat => true
#check fun x : Nat => g (f x)
#check fun x => g (f x)