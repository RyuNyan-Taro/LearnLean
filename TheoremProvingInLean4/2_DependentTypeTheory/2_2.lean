#check Nat
#check Type
#check Type 1

def α : Type := Nat
def β : Type := Bool
--def F : Type → Type := List
def G : Type -> Type -> Type := Prod

#check Prod α β
#check α × β

#check List α
#check List Nat

#check Type
#check Type 1
#check Type
#check Type 0

#check Prod α β

universe u
def F (α : Type u) : Type u := Prod α α
#check F
--def F.{u} (α : Type u) : Type u := Prod α α
#check F