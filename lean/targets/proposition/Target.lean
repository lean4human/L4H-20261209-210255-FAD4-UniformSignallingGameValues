import Mathlib

open scoped BigOperators ComplexOrder Kronecker

/-- Conditional probabilities, indexed by the two answers and then the two questions. -/
def UniformSignallingGame.IsNoSignalling {m n : ℕ}
    (p : Fin n → Fin m → Fin m → Fin n → ℝ) : Prop :=
  (∀ a b x y, 0 ≤ p a b x y) ∧
  (∀ x y, ∑ a, ∑ b, p a b x y = 1) ∧
  (∀ a x y z, ∑ b, p a b x y = ∑ b, p a b x z) ∧
  (∀ b x z y, ∑ a, p a b x y = ∑ a, p a b z y)

/-- The uniform average of the probabilities that both players guess correctly. -/
noncomputable def UniformSignallingGame.winProb {m n : ℕ}
    (p : Fin n → Fin m → Fin m → Fin n → ℝ) : ℝ :=
  (1 / ((m : ℝ) * n)) * ∑ x, ∑ y, p y x x y

noncomputable def UniformSignallingGame.answerIndicator {m n : ℕ}
    (f : Fin m → Fin n) (x : Fin m) (a : Fin n) : ℝ :=
  if f x = a then 1 else 0

noncomputable def UniformSignallingGame.deterministicBox {m n : ℕ}
    (fa : Fin m → Fin n) (fb : Fin n → Fin m)
    (a : Fin n) (b : Fin m) (x : Fin m) (y : Fin n) : ℝ :=
  UniformSignallingGame.answerIndicator fa x a * UniformSignallingGame.answerIndicator fb y b

/-- Deterministic local responses suffice for the classical optimum in this game. -/
def UniformSignallingGame.classicalValues (m n : ℕ) : Set ℝ :=
  {v | ∃ (fa : Fin m → Fin n) (fb : Fin n → Fin m),
    UniformSignallingGame.winProb (UniformSignallingGame.deterministicBox fa fb) = v}

def UniformSignallingGame.IsDensity {d : Type*} [Fintype d] [DecidableEq d]
    (rho : Matrix d d ℂ) : Prop :=
  rho.PosSemidef ∧ Matrix.trace rho = 1

def UniformSignallingGame.IsPOVM {d o : Type*} [Fintype d] [DecidableEq d] [Fintype o]
    (effects : o → Matrix d d ℂ) : Prop :=
  (∀ outcome, (effects outcome).PosSemidef) ∧ (∑ outcome, effects outcome) = 1

/-- The shared state and one local measurement for each question. -/
def UniformSignallingGame.IsQuantumStrategy {m n da db : ℕ}
    (rho : Matrix (Fin da × Fin db) (Fin da × Fin db) ℂ)
    (a : Fin m → Fin n → Matrix (Fin da) (Fin da) ℂ)
    (b : Fin n → Fin m → Matrix (Fin db) (Fin db) ℂ) : Prop :=
  UniformSignallingGame.IsDensity rho ∧
    (∀ x, UniformSignallingGame.IsPOVM (a x)) ∧
    (∀ y, UniformSignallingGame.IsPOVM (b y))

noncomputable def UniformSignallingGame.quantumBox {m n da db : ℕ}
    (rho : Matrix (Fin da × Fin db) (Fin da × Fin db) ℂ)
    (a : Fin m → Fin n → Matrix (Fin da) (Fin da) ℂ)
    (b : Fin n → Fin m → Matrix (Fin db) (Fin db) ℂ)
    (u : Fin n) (v : Fin m) (x : Fin m) (y : Fin n) : ℝ :=
  (Matrix.trace (rho * (a x u ⊗ₖ b y v))).re

/-- Winning probabilities over all finite local dimensions. -/
def UniformSignallingGame.quantumValues (m n : ℕ) : Set ℝ :=
  {v | ∃ (da db : ℕ) (rho : Matrix (Fin da × Fin db) (Fin da × Fin db) ℂ)
    (a : Fin m → Fin n → Matrix (Fin da) (Fin da) ℂ)
    (b : Fin n → Fin m → Matrix (Fin db) (Fin db) ℂ),
    UniformSignallingGame.IsQuantumStrategy rho a b ∧
      UniformSignallingGame.winProb (UniformSignallingGame.quantumBox rho a b) = v}

def UniformSignallingGame.noSignallingValues (m n : ℕ) : Set ℝ :=
  {v | ∃ p : Fin n → Fin m → Fin m → Fin n → ℝ,
    UniformSignallingGame.IsNoSignalling p ∧ UniformSignallingGame.winProb p = v}

/-- The common value is attained in each strategy class and bounds it from above. -/
def wishpool_target_prop : Prop :=
  ∀ m n : ℕ, 1 ≤ m → 1 ≤ n →
    IsGreatest (UniformSignallingGame.noSignallingValues m n) (1 / (max m n : ℝ)) ∧
    IsGreatest (UniformSignallingGame.quantumValues m n) (1 / (max m n : ℝ)) ∧
    IsGreatest (UniformSignallingGame.classicalValues m n) (1 / (max m n : ℝ))
