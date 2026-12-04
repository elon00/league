import LeanVerify.Transitions
namespace LeanVerify
def leagueSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= leagueMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
