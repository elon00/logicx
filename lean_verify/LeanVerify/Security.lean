import LeanVerify.Invariants
namespace LeanVerify
theorem logicx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : logicxMint st amt val = none := by
  simp [logicxMint, hLock]

theorem logicx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * logicxUnitCostWei) : logicxMint st amt val = none := by
  unfold logicxMint
  simp [Nat.not_le_of_lt hUnder]

theorem logicx_zero_owner_rejected (st : ContractState) :
    logicxAcceptOwner st 0 = none := by
  simp [logicxAcceptOwner]
end LeanVerify
