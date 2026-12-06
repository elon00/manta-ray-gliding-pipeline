import LeanVerify.Transitions
namespace LeanVerify
def manta_ray_gliding_pipelineSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= manta_ray_gliding_pipelineMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
