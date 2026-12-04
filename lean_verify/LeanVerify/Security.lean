import LeanVerify.Invariants
namespace LeanVerify
theorem dirham_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dirhamMint st amt val = none := by
  simp [dirhamMint, hLock]

theorem dirham_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dirhamUnitCostWei) : dirhamMint st amt val = none := by
  unfold dirhamMint
  simp [Nat.not_le_of_lt hUnder]

theorem dirham_zero_owner_rejected (st : ContractState) :
    dirhamAcceptOwner st 0 = none := by
  simp [dirhamAcceptOwner]
end LeanVerify
