-- Grounded in pensionquantum-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def pensionquantum_aiQuotaCap : Nat := 10000
def pensionquantum_aiEpochUnit : Nat := 100000
inductive PensionquantumAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
