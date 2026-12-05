import LeanVerify.Invariants
namespace LeanVerify
theorem tunnelx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tunnelxMint st amt val = none := by
  simp [tunnelxMint, hLock]

theorem tunnelx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tunnelxUnitCostWei) : tunnelxMint st amt val = none := by
  unfold tunnelxMint
  simp [Nat.not_le_of_lt hUnder]

theorem tunnelx_zero_owner_rejected (st : ContractState) :
    tunnelxAcceptOwner st 0 = none := by
  simp [tunnelxAcceptOwner]
end LeanVerify
