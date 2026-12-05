import LeanVerify.Transitions
namespace LeanVerify
def antariksh_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= antariksh_aiQuotaCap
end LeanVerify
