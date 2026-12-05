-- Grounded in tunnelx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tunnelxUnitCostWei : Nat := 100000
def tunnelxMaxCap : Nat := 10000
def tunnelxDecimals : Nat := 18
inductive TunnelxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
