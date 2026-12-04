-- Grounded in modulai (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def modulaiUnitCostWei : Nat := 1
def modulaiMaxCap : Nat := 10000
def modulaiDecimals : Nat := 9
inductive ModulaiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
