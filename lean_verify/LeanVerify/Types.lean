-- Grounded in remedx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def remedxUnitCostWei : Nat := 1
def remedxMaxCap : Nat := 10000
def remedxDecimals : Nat := 9
inductive RemedxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
