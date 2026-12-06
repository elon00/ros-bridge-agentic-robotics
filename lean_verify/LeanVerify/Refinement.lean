import LeanVerify.Correctness
namespace LeanVerify
def ros_bridge_agentic_roboticsInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ros_bridge_agentic_roboticsMint ros_bridge_agentic_roboticsInit 2 (2 * ros_bridge_agentic_roboticsUnitCostWei)).isSome = true := by decide
example : ros_bridge_agentic_roboticsMint { ros_bridge_agentic_roboticsInit with locked := 2 } 1 ros_bridge_agentic_roboticsUnitCostWei = none := by decide
example : ros_bridge_agentic_roboticsAcceptOwner ros_bridge_agentic_roboticsInit 0 = none := by decide
end LeanVerify
