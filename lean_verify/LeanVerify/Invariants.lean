import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_lending_sdkSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_lending_sdkMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
