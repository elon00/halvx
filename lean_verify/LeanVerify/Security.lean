import LeanVerify.Invariants
namespace LeanVerify
theorem halvx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : halvxMint st amt val = none := by
  simp [halvxMint, hLock]

theorem halvx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * halvxUnitCostWei) : halvxMint st amt val = none := by
  unfold halvxMint
  simp [Nat.not_le_of_lt hUnder]

theorem halvx_zero_owner_rejected (st : ContractState) :
    halvxAcceptOwner st 0 = none := by
  simp [halvxAcceptOwner]
end LeanVerify
