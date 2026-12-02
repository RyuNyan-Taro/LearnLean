variable (α β γ : Type)
def compose (g : β → γ) (f : α → β) (x : α) : γ :=
               g (f x)