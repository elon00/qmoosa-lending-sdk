import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_lending_sdk_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_lending_sdkMint st amt val = none := by
  simp [qmoosa_lending_sdkMint, hLock]

theorem qmoosa_lending_sdk_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_lending_sdkUnitCostWei) : qmoosa_lending_sdkMint st amt val = none := by
  unfold qmoosa_lending_sdkMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_lending_sdk_zero_owner_rejected (st : ContractState) :
    qmoosa_lending_sdkAcceptOwner st 0 = none := by
  simp [qmoosa_lending_sdkAcceptOwner]
end LeanVerify
