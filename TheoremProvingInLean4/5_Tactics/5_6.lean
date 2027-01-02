variable (k : Nat) (f : Nat → Nat)

example (h₁ : f 0 = 0) (h₂ : k = 0) : f k = 0 := by
  rw [h₂]
  rw [h₁]

example (x y : Nat) ( p : Nat → Prop) (q : Prop) (h : q → x = y) (h' : p y) (hq : q) : p x := by
  rw[h hq] ; assumption

example (h₁ : f 0 = 0) (h₂ : k = 0) : f k = 0 := by
 rw [h₂, h₁]

variable (a b : Nat) (f : Nat → Nat)
example (h₁ : a = b) (h₂ : f a = 0) : f b = 0 := by
  rw [←h₁, h₂]