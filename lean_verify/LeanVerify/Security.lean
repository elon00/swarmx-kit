import LeanVerify.Invariants
namespace LeanVerify
theorem swarmx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : swarmx_kitMint st amt val = none := by
  simp [swarmx_kitMint, hLock]

theorem swarmx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * swarmx_kitUnitCostWei) : swarmx_kitMint st amt val = none := by
  unfold swarmx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem swarmx_kit_zero_owner_rejected (st : ContractState) :
    swarmx_kitAcceptOwner st 0 = none := by
  simp [swarmx_kitAcceptOwner]
end LeanVerify
