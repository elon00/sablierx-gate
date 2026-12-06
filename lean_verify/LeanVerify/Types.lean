-- Grounded in sablierx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sablierx_gateUnitCostWei : Nat := 100000
def sablierx_gateMaxCap : Nat := 10000
def sablierx_gateDecimals : Nat := 18
inductive SablierxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
