import LeanVerify.Transitions
namespace LeanVerify
def tickerxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tickerxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
