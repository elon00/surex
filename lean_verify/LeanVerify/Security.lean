import LeanVerify.Invariants
namespace LeanVerify
theorem surex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : surexMint st amt val = none := by
  simp [surexMint, hLock]

theorem surex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * surexUnitCostWei) : surexMint st amt val = none := by
  unfold surexMint
  simp [Nat.not_le_of_lt hUnder]

theorem surex_zero_owner_rejected (st : ContractState) :
    surexAcceptOwner st 0 = none := by
  simp [surexAcceptOwner]
end LeanVerify
