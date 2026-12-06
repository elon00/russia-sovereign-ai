import LeanVerify.Transitions
namespace LeanVerify
def russia_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= russia_sovereign_aiQuotaCap
end LeanVerify
