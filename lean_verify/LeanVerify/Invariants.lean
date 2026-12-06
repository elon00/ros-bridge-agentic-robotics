import LeanVerify.Transitions
namespace LeanVerify
def ros_bridge_agentic_roboticsSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ros_bridge_agentic_roboticsMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
