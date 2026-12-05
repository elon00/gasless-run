import LeanVerify.Invariants
namespace LeanVerify
theorem gasless_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gasless_runMint st amt val = none := by
  simp [gasless_runMint, hLock]

theorem gasless_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gasless_runUnitCostWei) : gasless_runMint st amt val = none := by
  unfold gasless_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem gasless_run_zero_owner_rejected (st : ContractState) :
    gasless_runAcceptOwner st 0 = none := by
  simp [gasless_runAcceptOwner]
end LeanVerify
