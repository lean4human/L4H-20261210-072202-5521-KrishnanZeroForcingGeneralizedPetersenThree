import Mathlib

/-- The two layers of P(n,3) use cyclic indices. False denotes the outer layer. -/
def KrishnanPetersenThree.graph (n : ℕ) : SimpleGraph (Bool × Fin n) :=
  SimpleGraph.fromRel fun a b =>
    (a.1 = false ∧ b.1 = false ∧ b.2.val = (a.2.val + 1) % n) ∨
    (a.1 = true ∧ b.1 = true ∧ b.2.val = (a.2.val + 3) % n) ∨
    (a.1 = false ∧ b.1 = true ∧ a.2 = b.2)

/-- Vertices in the closure of the initially black set under the color change rule. -/
inductive KrishnanPetersenThreeBlack {V : Type*} (G : SimpleGraph V) (S : Set V) : V → Prop
  | seed {v : V} : v ∈ S → KrishnanPetersenThreeBlack G S v
  | force {u w : V} : KrishnanPetersenThreeBlack G S u → G.Adj u w →
      (∀ x : V, G.Adj u x → x ≠ w → KrishnanPetersenThreeBlack G S x) → KrishnanPetersenThreeBlack G S w

def KrishnanPetersenThree.IsZeroForcing {V : Type*} (G : SimpleGraph V) (S : Set V) : Prop :=
  ∀ v : V, KrishnanPetersenThreeBlack G S v

/-- The minimum size of a zero forcing set on a finite graph. -/
noncomputable def KrishnanPetersenThree.zeroForcingNumber {V : Type*} (G : SimpleGraph V) : ℕ :=
  sInf {k : ℕ | ∃ S : Finset V, S.card = k ∧ KrishnanPetersenThree.IsZeroForcing G (S : Set V)}

/-- Krishnan's Conjecture 5 in arXiv:2607.19412v1. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 13 ≤ n → KrishnanPetersenThree.zeroForcingNumber (KrishnanPetersenThree.graph n) = 8
