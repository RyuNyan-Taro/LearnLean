--it is youtube doc

example (n : Nat) :
  n + 0 = n := by
  rfl

example (n : Nat) :
    n + 0 = 0 + n := by
  simp

example (n : Int) :
    n + 0 = 0 + n := by
  simp

example (x : Nat)
    (h : x + 3 = 5) :
    x = 2 := by
  omega

--example (x : Nat)
--    (h : x + 3 = 5) :
--    x = 3 := by
--  omega

def shipping (price : Nat) :=
  if price >= 1000 then 0
--  if price >= 1000 then 0
  else 500

example : shipping 1000 = 0 := by
 rfl

example : shipping 999 = 500 := by
 rfl

theorem free (a : Nat)
    (h : 1000 <= a) :
    shipping a = 0 := by
    simp [shipping, h]