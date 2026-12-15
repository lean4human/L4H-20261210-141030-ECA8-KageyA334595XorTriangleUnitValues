-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.XorTriangle.ValueOne

open D5.S3.Combinatorics.XorTriangle

private theorem differences_agree (row : List Bool) :
    KageyA334595.differences row = ValueOne.differences row := by
  induction row with
  | nil => rfl
  | cons b tail ih =>
    cases tail with
    | nil => rfl
    | cons c rest =>
      simp only [KageyA334595.differences, ValueOne.differences, ih]

private theorem leftEdge_agree (width : Nat) (row : List Bool) :
    KageyA334595.leftEdge width row = ValueOne.leftEdge width row := by
  induction width generalizing row with
  | zero => rfl
  | succ width ih =>
    simp only [KageyA334595.leftEdge, ValueOne.leftEdge, differences_agree, ih]

private theorem a_agree (n : Nat) : KageyA334595.a n = ValueOne.a n := by
  simp only [KageyA334595.a, ValueOne.a, KageyA334595.rightEdge, ValueOne.rightEdge,
    KageyA334595.sourceRow, ValueOne.sourceRow, KageyA334595.decode, ValueOne.decode,
    leftEdge_agree]

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn
  rw [a_agree n]
  exact ValueOne.result n hn
