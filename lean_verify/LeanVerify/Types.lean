-- Grounded in antariksh-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def antariksh_aiQuotaCap : Nat := 10000
def antariksh_aiEpochUnit : Nat := 100000
inductive AntarikshAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
