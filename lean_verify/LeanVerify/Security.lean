import LeanVerify.Invariants
namespace LeanVerify
theorem hyperai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hyperaiMint st amt val = none := by
  simp [hyperaiMint, hLock]

theorem hyperai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hyperaiUnitCostWei) : hyperaiMint st amt val = none := by
  unfold hyperaiMint
  simp [Nat.not_le_of_lt hUnder]

theorem hyperai_zero_owner_rejected (st : ContractState) :
    hyperaiAcceptOwner st 0 = none := by
  simp [hyperaiAcceptOwner]
end LeanVerify
