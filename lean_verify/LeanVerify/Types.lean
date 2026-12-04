-- Grounded in dirham (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def dirhamUnitCostWei : Nat := 1
def dirhamMaxCap : Nat := 10000
def dirhamDecimals : Nat := 9
inductive DirhamErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
