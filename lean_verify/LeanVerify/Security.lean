import LeanVerify.Invariants
namespace LeanVerify
theorem remedx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : remedxMint st amt val = none := by
  simp [remedxMint, hLock]

theorem remedx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * remedxUnitCostWei) : remedxMint st amt val = none := by
  unfold remedxMint
  simp [Nat.not_le_of_lt hUnder]

theorem remedx_zero_owner_rejected (st : ContractState) :
    remedxAcceptOwner st 0 = none := by
  simp [remedxAcceptOwner]
end LeanVerify
