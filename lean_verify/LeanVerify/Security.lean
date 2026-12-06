import LeanVerify.Invariants
namespace LeanVerify
theorem zkreg_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : zkreg_runMint st amt val = none := by
  simp [zkreg_runMint, hLock]

theorem zkreg_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * zkreg_runUnitCostWei) : zkreg_runMint st amt val = none := by
  unfold zkreg_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem zkreg_run_zero_owner_rejected (st : ContractState) :
    zkreg_runAcceptOwner st 0 = none := by
  simp [zkreg_runAcceptOwner]
end LeanVerify
