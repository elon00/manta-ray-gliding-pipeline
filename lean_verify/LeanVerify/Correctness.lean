import LeanVerify.Security
namespace LeanVerify
theorem manta_ray_gliding_pipeline_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : manta_ray_gliding_pipelineMint st amt val = some st') :
    st'.totalSupply <= manta_ray_gliding_pipelineMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold manta_ray_gliding_pipelineMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem manta_ray_gliding_pipeline_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : manta_ray_gliding_pipelineMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold manta_ray_gliding_pipelineMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
