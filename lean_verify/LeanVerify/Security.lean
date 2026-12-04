import LeanVerify.Invariants
namespace LeanVerify
theorem corex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : corexMint st amt val = none := by
  simp [corexMint, hLock]

theorem corex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * corexUnitCostWei) : corexMint st amt val = none := by
  unfold corexMint
  simp [Nat.not_le_of_lt hUnder]

theorem corex_zero_owner_rejected (st : ContractState) :
    corexAcceptOwner st 0 = none := by
  simp [corexAcceptOwner]
end LeanVerify
