import LeanVerify.Invariants
namespace LeanVerify
theorem custodix_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : custodix_kitMint st amt val = none := by
  simp [custodix_kitMint, hLock]

theorem custodix_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * custodix_kitUnitCostWei) : custodix_kitMint st amt val = none := by
  unfold custodix_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem custodix_kit_zero_owner_rejected (st : ContractState) :
    custodix_kitAcceptOwner st 0 = none := by
  simp [custodix_kitAcceptOwner]
end LeanVerify
