import LeanVerify.Transitions
namespace LeanVerify
def bosnia_herzegovina_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= bosnia_herzegovina_sovereign_aiQuotaCap
end LeanVerify
