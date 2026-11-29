/-
Copyright 2026 Eonwoo Yoo.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
module

public import Green5Gowers.Defs
public import Green5Gowers.Proof

@[expose] public section

open scoped MatrixGroups

local notation "SL₂" p => SL(2, ZMod p)

namespace Green5

/-- Gowers's (2008) quasirandom-group upper bound $|S| = O(|\mathrm{SL}_2(\mathbb{F}_p)|^{8/9})$
for product-free subsets of $\mathrm{SL}_2(\mathbb{F}_p)$. -/
theorem green_5.variants.gowers_sl_two :
    ∃ C > (0 : ℝ), ∀ (p : ℕ) [Fact p.Prime], ∀ S : Finset (SL₂ p),
      IsProductFree (S : Set (SL₂ p)) →
      (S.card : ℝ) ≤ C * (Fintype.card (SL₂ p) : ℝ) ^ ((8 : ℝ) / 9) :=
  Green5GowersSL2.gowers_sl_two_proof

end Green5
