import LeanVerify.State
namespace LeanVerify
def ros_bridge_agentic_roboticsMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * ros_bridge_agentic_roboticsUnitCostWei then none
  else if st.totalSupply + amount > ros_bridge_agentic_roboticsMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def ros_bridge_agentic_roboticsAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
