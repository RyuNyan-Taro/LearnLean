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