import LeanVerify.Correctness
namespace LeanVerify
def manta_ray_gliding_pipelineInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (manta_ray_gliding_pipelineMint manta_ray_gliding_pipelineInit 2 (2 * manta_ray_gliding_pipelineUnitCostWei)).isSome = true := by decide
example : manta_ray_gliding_pipelineMint { manta_ray_gliding_pipelineInit with locked := 2 } 1 manta_ray_gliding_pipelineUnitCostWei = none := by decide
example : manta_ray_gliding_pipelineAcceptOwner manta_ray_gliding_pipelineInit 0 = none := by decide
end LeanVerify
