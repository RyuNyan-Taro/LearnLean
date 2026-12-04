variable (p q : Prop)

#check p → q → p ∧ q
#check ¬p → q ↔ false
#check p ∨ q → q ∨ p

example (hp : p) (hq : q) : p ∧ q :=
  And.intro hp hq


theorem test (hp : p) (hq : q) : p ∧ q :=
  And.intro hp hq

example (h : p ∧ q) : p := And.left h
example (h : p ∧ q) : q := And.right h

example (h : p ∧ q) : q ∧ p := And.intro (And.right h) (And.left h)

variable (hp : p) (hq : q)

#check (⟨hp, hq⟩ : p ∧ q)

variable (xs : List Nat)

#check List.length xs

#check xs.length

example (h : p ∧ q) : p ∧ q :=
  ⟨h.left, h.right⟩

example (h : p ∧ q) : q ∧ p ∧ q :=
  ⟨h.right, ⟨h.left, h.right⟩⟩

example (h : p ∧ q) : q ∧ p ∧ q :=
  ⟨h.right, h.left, h.right⟩


