-- Grounded in psalm (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def psalmUnitCostWei : Nat := 1
def psalmMaxCap : Nat := 10000
def psalmDecimals : Nat := 9
inductive PsalmErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
