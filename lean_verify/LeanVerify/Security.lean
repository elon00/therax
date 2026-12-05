import LeanVerify.Invariants
namespace LeanVerify
theorem therax_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : theraxMint st amt val = none := by
  simp [theraxMint, hLock]

theorem therax_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * theraxUnitCostWei) : theraxMint st amt val = none := by
  unfold theraxMint
  simp [Nat.not_le_of_lt hUnder]

theorem therax_zero_owner_rejected (st : ContractState) :
    theraxAcceptOwner st 0 = none := by
  simp [theraxAcceptOwner]
end LeanVerify
