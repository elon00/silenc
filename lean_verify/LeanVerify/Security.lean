import LeanVerify.Invariants
namespace LeanVerify
theorem silenc_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : silencMint st amt val = none := by
  simp [silencMint, hLock]

theorem silenc_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * silencUnitCostWei) : silencMint st amt val = none := by
  unfold silencMint
  simp [Nat.not_le_of_lt hUnder]

theorem silenc_zero_owner_rejected (st : ContractState) :
    silencAcceptOwner st 0 = none := by
  simp [silencAcceptOwner]
end LeanVerify
