import LeanVerify.Invariants
namespace LeanVerify
theorem fiber_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fiberMint st amt val = none := by
  simp [fiberMint, hLock]

theorem fiber_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fiberUnitCostWei) : fiberMint st amt val = none := by
  unfold fiberMint
  simp [Nat.not_le_of_lt hUnder]

theorem fiber_zero_owner_rejected (st : ContractState) :
    fiberAcceptOwner st 0 = none := by
  simp [fiberAcceptOwner]
end LeanVerify
