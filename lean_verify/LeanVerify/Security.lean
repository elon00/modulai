import LeanVerify.Invariants
namespace LeanVerify
theorem modulai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : modulaiMint st amt val = none := by
  simp [modulaiMint, hLock]

theorem modulai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * modulaiUnitCostWei) : modulaiMint st amt val = none := by
  unfold modulaiMint
  simp [Nat.not_le_of_lt hUnder]

theorem modulai_zero_owner_rejected (st : ContractState) :
    modulaiAcceptOwner st 0 = none := by
  simp [modulaiAcceptOwner]
end LeanVerify
