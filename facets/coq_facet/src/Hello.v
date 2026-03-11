(* Coq: Hello World + доказательство *)
Require Import Coq.Strings.String.
Require Import Coq.Arith.Arith.

Record Atom : Type := {
  id : string;
  duration : nat
}.

Definition build_core : Atom :=
  {| id := "build_core"; duration := 10 |}.

Theorem duration_nonneg (a : Atom) : duration a >= 0.
Proof.
  apply Nat.le_0_l.
Qed.

Print duration_nonneg.
