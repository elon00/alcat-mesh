import LeanVerify.Transitions
namespace LeanVerify
def alcat_meshWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= alcat_meshQuotaCap
end LeanVerify
