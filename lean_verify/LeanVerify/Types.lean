-- Grounded in attestx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def attestx_kitUnitCostWei : Nat := 100000
def attestx_kitMaxCap : Nat := 10000
def attestx_kitDecimals : Nat := 18
inductive AttestxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
