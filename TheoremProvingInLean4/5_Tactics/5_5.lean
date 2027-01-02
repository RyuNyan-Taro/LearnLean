example (p q : Prop) (hp : p) : p ∨ q := by
  apply Or.inl ; assumption

example (p q : Prop) (hp : p) (hq : q) : p ∧ q := by
  constructor <;> assumption

example (p q : Prop) (hp : p) : p ∨ q := by
  first | apply Or.inl ; assumption | apply Or.inr; assumption

example (p q : Prop) (hq : q) : p ∨ q := by
  first | apply Or.inl ; assumption | apply Or.inr ; assumption

example (p q r : Prop) (hp : p): p ∨ q ∨ r := by
  repeat (first | apply Or.inl ; assumption | apply Or.inr | assumption)

example (p q r : Prop) (hq : q): p ∨ q ∨ r := by
  repeat (first | apply Or.inl ; assumption | apply Or.inr | assumption)

example (p q r : Prop) (hr : r): p ∨ q ∨ r := by
  repeat (first | apply Or.inl ; assumption | apply Or.inr | assumption)