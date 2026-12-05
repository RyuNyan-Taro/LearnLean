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

example (hp : p) : p ∨ q := Or.intro_left q hp
example (hq : q) : p ∨ q := Or.intro_right p hq

variable (r : Prop)

example (h : p ∨ q) : q ∨ p :=
  Or.elim h
    (fun hp: p => show q ∨ p from Or.intro_right q hp)
    (fun hq: q => show q ∨ p from Or.intro_left p hq)

example (h : p ∨ q) : q ∨ p :=
  Or.elim h
    (fun hp: p => Or.inr hp)
    (fun hq: q => Or.inl hq)

example (h : p ∨ q) : q ∨ p :=
  h.elim
    (fun hp: p => Or.inr hp)
    (fun hq: q => Or.inl hq)

example (hp : p) (hnp : ¬p) : q := False.elim (hnp hp)

variable (r : Prop)

example (hnp : ¬p) (hq : q) (hqp : q → p) : r :=
  absurd (hqp hq) hnp

theorem and_swap : p ∧ q ↔ q ∧ p :=
  Iff.intro
  (fun h : p ∧ q => show q ∧ p from And.intro (And.right h) (And.left h))
  (fun h : q ∧ p => show p ∧ q from And.intro (And.right h) (And.left h))



