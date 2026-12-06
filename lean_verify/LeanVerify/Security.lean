import LeanVerify.Invariants
namespace LeanVerify
theorem manta_ray_gliding_pipeline_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : manta_ray_gliding_pipelineMint st amt val = none := by
  simp [manta_ray_gliding_pipelineMint, hLock]

theorem manta_ray_gliding_pipeline_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * manta_ray_gliding_pipelineUnitCostWei) : manta_ray_gliding_pipelineMint st amt val = none := by
  unfold manta_ray_gliding_pipelineMint
  simp [Nat.not_le_of_lt hUnder]

theorem manta_ray_gliding_pipeline_zero_owner_rejected (st : ContractState) :
    manta_ray_gliding_pipelineAcceptOwner st 0 = none := by
  simp [manta_ray_gliding_pipelineAcceptOwner]
end LeanVerify
