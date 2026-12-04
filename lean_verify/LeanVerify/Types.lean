-- Grounded in logicx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def logicxUnitCostWei : Nat := 1
def logicxMaxCap : Nat := 10000
def logicxDecimals : Nat := 9
inductive LogicxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
