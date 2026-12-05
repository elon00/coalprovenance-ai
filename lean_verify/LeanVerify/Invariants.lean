import LeanVerify.Transitions
namespace LeanVerify
def coalprovenance_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= coalprovenance_aiQuotaCap
end LeanVerify
