import LeanVerify.Transitions
namespace LeanVerify
def optogenetic_laser_triggerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= optogenetic_laser_triggerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
