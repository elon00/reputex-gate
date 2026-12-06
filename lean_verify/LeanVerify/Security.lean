import LeanVerify.Invariants
namespace LeanVerify
theorem reputex_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : reputex_gateMint st amt val = none := by
  simp [reputex_gateMint, hLock]

theorem reputex_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * reputex_gateUnitCostWei) : reputex_gateMint st amt val = none := by
  unfold reputex_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem reputex_gate_zero_owner_rejected (st : ContractState) :
    reputex_gateAcceptOwner st 0 = none := by
  simp [reputex_gateAcceptOwner]
end LeanVerify
