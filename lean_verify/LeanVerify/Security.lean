import LeanVerify.Invariants
namespace LeanVerify
theorem billz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : billzMint st amt val = none := by
  simp [billzMint, hLock]

theorem billz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * billzUnitCostWei) : billzMint st amt val = none := by
  unfold billzMint
  simp [Nat.not_le_of_lt hUnder]

theorem billz_zero_owner_rejected (st : ContractState) :
    billzAcceptOwner st 0 = none := by
  simp [billzAcceptOwner]
end LeanVerify
