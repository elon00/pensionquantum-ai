import LeanVerify.Transitions
namespace LeanVerify
def pensionquantum_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= pensionquantum_aiQuotaCap
end LeanVerify
