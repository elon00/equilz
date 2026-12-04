import LeanVerify.Invariants
namespace LeanVerify
theorem equilz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : equilzMint st amt val = none := by
  simp [equilzMint, hLock]

theorem equilz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * equilzUnitCostWei) : equilzMint st amt val = none := by
  unfold equilzMint
  simp [Nat.not_le_of_lt hUnder]

theorem equilz_zero_owner_rejected (st : ContractState) :
    equilzAcceptOwner st 0 = none := by
  simp [equilzAcceptOwner]
end LeanVerify
