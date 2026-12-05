import LeanVerify.Transitions
namespace LeanVerify
def tunnelxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tunnelxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
