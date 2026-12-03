--namespace Foo
--  def a : Nat := 5
--  def f (x : Nat) : Nat := x + 7
--  def fa : Nat := f a
--  def ffa : Nat := f (f a)
--
--  #check a
--  #check f
--  #check fa
--  #check ffa
--end Foo

--#check a -- error
--#check f -- error

--#check Foo.a
--#check Foo.ffa
--#check Foo.a
--
--open Foo
--
--#check a
--#check ffa
--#check fa
--#check Foo.a

#check List.nil
#check List.cons
#check List.map

open List

#check nil
#check cons
#check map

--namespace Foo
--  def a : Nat := 5
--  def f (x : Nat) : Nat := x + 7
--  def fa : Nat := f a
--
--  namespace Bar
--    def ffa : Nat := f (f a)
--
--    #check fa
--    #check ffa
--  end Bar
--
--  #check fa
--  #check Bar.ffa
--end Foo
--
--#check Foo.fa
--#check Foo.Bar.ffa
--
--open Foo
--
--#check fa
--#check a
--#check Bar.ffa

namespace Foo
  def a : Nat := 5
  def f (x : Nat) : Nat := x + 7
  def fa : Nat := f a

end Foo

#check Foo.a
#check Foo.fa
--#check Foo.ffa -- error

namespace Foo
  def ffa : Nat := f (f a)
end Foo

#check Foo.ffa