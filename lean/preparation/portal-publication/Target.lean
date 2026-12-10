import Mathlib.Data.Nat.Bits
import Mathlib.Data.Nat.Digits.Lemmas

def KageyA334595.differences : List Bool → List Bool
  | [] => []
  | [_] => []
  | b :: c :: xs => (b ^^ c) :: KageyA334595.differences (c :: xs)

def KageyA334595.leftEdge : Nat → List Bool → List Bool
  | 0, _ => []
  | k + 1, xs => xs.headD false :: KageyA334595.leftEdge k (KageyA334595.differences xs)

def KageyA334595.sourceRow (n : Nat) : List Bool := n.bits.reverse

def KageyA334595.rightEdge (row : List Bool) : List Bool := KageyA334595.leftEdge row.length row.reverse

def KageyA334595.decode (row : List Bool) : Nat := Nat.ofDigits 2 (row.reverse.map Bool.toNat)

def KageyA334595.a (n : Nat) : Nat := KageyA334595.decode (KageyA334595.rightEdge (KageyA334595.sourceRow n))

def wishpool_target_prop : Prop :=
  ∀ n : Nat, 1 ≤ n → (KageyA334595.a n = 1 ↔ ∃ k : Nat, n = 2 ^ k)
