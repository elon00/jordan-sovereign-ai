import LeanVerify.Transitions
namespace LeanVerify
def jordan_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= jordan_sovereign_aiQuotaCap
end LeanVerify
