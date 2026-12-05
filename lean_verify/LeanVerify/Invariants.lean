import LeanVerify.Transitions
namespace LeanVerify
def algofeed_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= algofeed_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
