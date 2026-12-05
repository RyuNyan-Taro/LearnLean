open Classical
variable (p : Prop)
#check em p

theorem dne {p : Prop} (h : ¬¬p) : p :=
  Or.elim (em p) (fun hp : p => hp) (fun hnp : ¬p => absurd hnp h)

example (h : ¬¬ p) : p :=
  byContradiction (fun h1 : ¬p =>
                       show False from h h1)
variable (q : Prop)
example (h : ¬(p ∧ q)) : ¬p ∨ ¬q :=
  Or.elim (em p)
    (fun hp : p =>
      Or.inr
        (show ¬q from
          fun hq : q =>
          h ⟨hp, hq⟩))
    (fun hp : ¬p =>
      Or.inl hp)
