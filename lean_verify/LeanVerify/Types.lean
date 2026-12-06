-- Grounded in ros-bridge-agentic-robotics (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def ros_bridge_agentic_roboticsUnitCostWei : Nat := 100000
def ros_bridge_agentic_roboticsMaxCap : Nat := 10000
def ros_bridge_agentic_roboticsDecimals : Nat := 18
inductive RosBridgeAgenticRoboticsErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
