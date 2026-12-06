import LeanVerify.Invariants
namespace LeanVerify
theorem sablierx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sablierx_gateMint st amt val = none := by
  simp [sablierx_gateMint, hLock]

theorem sablierx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sablierx_gateUnitCostWei) : sablierx_gateMint st amt val = none := by
  unfold sablierx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem sablierx_gate_zero_owner_rejected (st : ContractState) :
    sablierx_gateAcceptOwner st 0 = none := by
  simp [sablierx_gateAcceptOwner]
end LeanVerify
