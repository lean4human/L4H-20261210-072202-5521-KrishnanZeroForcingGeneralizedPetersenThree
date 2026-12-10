-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.GeneralizedPetersen.ZeroForcingThree

open D5.S3.Combinatorics.GeneralizedPetersen

private theorem black_iff {V : Type*} (G : SimpleGraph V) (S : Set V) (v : V) :
    KrishnanPetersenThreeBlack G S v ↔ ZeroForcingThree.Black G S v := by
  constructor
  · intro h
    induction h with
    | seed hv =>
        constructor
        exact hv
    | force hu huw hall ihu ihall => exact .force ihu huw ihall
  · intro h
    induction h
    next hv => exact .seed hv
    case force hu huw hall ihu ihall => exact .force ihu huw ihall

private theorem zeroForcingNumber_eq {V : Type*} (G : SimpleGraph V) :
    KrishnanPetersenThree.zeroForcingNumber G = ZeroForcingThree.zeroForcingNumber G := by
  unfold KrishnanPetersenThree.zeroForcingNumber ZeroForcingThree.zeroForcingNumber
  simp only [KrishnanPetersenThree.IsZeroForcing, ZeroForcingThree.IsZeroForcing, black_iff]

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn
  change KrishnanPetersenThree.zeroForcingNumber (ParityRefutation.gp n 3) = 8
  rw [zeroForcingNumber_eq]
  exact ZeroForcingThree.result n hn
