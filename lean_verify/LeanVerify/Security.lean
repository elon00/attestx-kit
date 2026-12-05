import LeanVerify.Invariants
namespace LeanVerify
theorem attestx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : attestx_kitMint st amt val = none := by
  simp [attestx_kitMint, hLock]

theorem attestx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * attestx_kitUnitCostWei) : attestx_kitMint st amt val = none := by
  unfold attestx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem attestx_kit_zero_owner_rejected (st : ContractState) :
    attestx_kitAcceptOwner st 0 = none := by
  simp [attestx_kitAcceptOwner]
end LeanVerify
