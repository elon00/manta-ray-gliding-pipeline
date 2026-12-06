-- Grounded in manta-ray-gliding-pipeline (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def manta_ray_gliding_pipelineUnitCostWei : Nat := 100000
def manta_ray_gliding_pipelineMaxCap : Nat := 10000
def manta_ray_gliding_pipelineDecimals : Nat := 18
inductive MantaRayGlidingPipelineErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
