import LeanVerify.Transitions
namespace LeanVerify
def surexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= surexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
