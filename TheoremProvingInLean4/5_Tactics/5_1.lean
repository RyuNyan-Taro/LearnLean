--theorem test (p q : Prop) (hp : p) (hq : q) : p ∧ q ∧ p := by
--  apply And.intro
--  exact hp
--  apply And.intro
--  exact hq
--  exact hp
--
--#print test

--theorem test (p q : Prop) (hp : p) (hq : q) : p ∧ q ∧ p := by
--  apply And.intro hp
--  exact And.intro hq hp

theorem test (p q : Prop) (hp : p) (hq : q) : p ∧ q ∧ p := by
  apply And.intro
  . exact hp
  . apply And.intro
    . exact hq
    . exact hp

example (p q r : Prop) : p ∧ (q ∨ r) ↔ (p ∧ q) ∨ (p ∧ r) := by
  apply Iff.intro
  . intro h
    apply Or.elim (And.right h)
    . intro hq
      apply Or.inl
      apply And.intro
      .  exact And.left h
      .  exact hq
    . intro hr
      apply Or.inr
      apply And.intro
      .  exact And.left h
      .  exact hr
  . intro h
    apply Or.elim h
    . intro hpq
      apply And.intro
      . exact And.left hpq
      . apply Or.inl
        exact And.right hpq
    . intro hpr
      apply And.intro
      . exact And.left hpr
      . apply Or.inr
        exact And.right hpr

example (α : Type) : α → α := by
  intro a
  exact a

example (α : Type) : ∀ x : α, x = x := by
  intro x
  exact Eq.refl x

example : ∀ a b c : Nat, a = b → a = c → b = c := by
  intro a b c h₁ h₂
  exact Eq.trans (Eq.symm h₁) h₂

example (p q : α → Prop) : (∃ x, p x ∧  q x) → ∃ x, q x ∧ p x := by
  intro ⟨w, hpw, hqw⟩
  exact ⟨w, hqw, hpw⟩

example (p q : α → Prop) : (∃ x, p x ∨ q x) → ∃ x, q x ∨ p x := by
  intro
  | ⟨w, Or.inl h⟩ => exact ⟨w, Or.inr h⟩
  | ⟨w, Or.inr h⟩ => exact ⟨w, Or.inl h⟩
