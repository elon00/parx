import LeanVerify.Invariants
namespace LeanVerify
theorem parx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : parxMint st amt val = none := by
  simp [parxMint, hLock]

theorem parx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * parxUnitCostWei) : parxMint st amt val = none := by
  unfold parxMint
  simp [Nat.not_le_of_lt hUnder]

theorem parx_zero_owner_rejected (st : ContractState) :
    parxAcceptOwner st 0 = none := by
  simp [parxAcceptOwner]
end LeanVerify
