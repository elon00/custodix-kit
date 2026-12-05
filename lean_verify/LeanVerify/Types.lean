-- Grounded in custodix-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def custodix_kitUnitCostWei : Nat := 100000
def custodix_kitMaxCap : Nat := 10000
def custodix_kitDecimals : Nat := 18
inductive CustodixKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
