import LeanVerify.Correctness
namespace LeanVerify
def sablierx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sablierx_gateMint sablierx_gateInit 2 (2 * sablierx_gateUnitCostWei)).isSome = true := by decide
example : sablierx_gateMint { sablierx_gateInit with locked := 2 } 1 sablierx_gateUnitCostWei = none := by decide
example : sablierx_gateAcceptOwner sablierx_gateInit 0 = none := by decide
end LeanVerify
