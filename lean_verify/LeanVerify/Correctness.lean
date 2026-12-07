import LeanVerify.Security
namespace LeanVerify
theorem ros_bridge_agentic_robotics_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : ros_bridge_agentic_roboticsMint st amt val = some st') :
    st'.totalSupply <= ros_bridge_agentic_roboticsMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold ros_bridge_agentic_roboticsMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem ros_bridge_agentic_robotics_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : ros_bridge_agentic_roboticsMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold ros_bridge_agentic_roboticsMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
