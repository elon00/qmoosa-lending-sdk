import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_lending_sdkInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_lending_sdkMint qmoosa_lending_sdkInit 2 (2 * qmoosa_lending_sdkUnitCostWei)).isSome = true := by decide
example : qmoosa_lending_sdkMint { qmoosa_lending_sdkInit with locked := 2 } 1 qmoosa_lending_sdkUnitCostWei = none := by decide
example : qmoosa_lending_sdkAcceptOwner qmoosa_lending_sdkInit 0 = none := by decide
end LeanVerify
