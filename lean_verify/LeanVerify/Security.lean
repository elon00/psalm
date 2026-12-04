import LeanVerify.Invariants
namespace LeanVerify
theorem psalm_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : psalmMint st amt val = none := by
  simp [psalmMint, hLock]

theorem psalm_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * psalmUnitCostWei) : psalmMint st amt val = none := by
  unfold psalmMint
  simp [Nat.not_le_of_lt hUnder]

theorem psalm_zero_owner_rejected (st : ContractState) :
    psalmAcceptOwner st 0 = none := by
  simp [psalmAcceptOwner]
end LeanVerify
