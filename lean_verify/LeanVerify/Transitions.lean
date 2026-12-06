import LeanVerify.State
namespace LeanVerify
def manta_ray_gliding_pipelineMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * manta_ray_gliding_pipelineUnitCostWei then none
  else if st.totalSupply + amount > manta_ray_gliding_pipelineMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def manta_ray_gliding_pipelineAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
