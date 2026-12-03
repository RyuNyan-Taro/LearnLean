variable (α β γ : Type)
--def compose (g : β → γ) (f : α → β) (x : α) : γ :=
--               g (f x)

section useful
  variable (α β γ : Type)
  variable (g : β → γ) (f : α → β) (h : α → α)
  variable (x : α)

  def compose := g (f x)
  def doTwice := h (h x)
  def doThrice := h (h (h x))
end useful