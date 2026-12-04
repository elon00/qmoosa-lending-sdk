-- Grounded in qmoosa-lending-sdk (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_lending_sdkUnitCostWei : Nat := 100000
def qmoosa_lending_sdkMaxCap : Nat := 10000
def qmoosa_lending_sdkDecimals : Nat := 18
inductive QmoosaLendingSdkErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
