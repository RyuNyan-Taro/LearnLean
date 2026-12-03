#check And
#check Or
#check Not

variable (p q r : Prop)

#check And p q
#check Or (And p q) r
#check ∀ (p q : Prop), p → q
#check p → q