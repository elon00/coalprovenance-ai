-- Grounded in coalprovenance-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def coalprovenance_aiQuotaCap : Nat := 10000
def coalprovenance_aiEpochUnit : Nat := 100000
inductive CoalprovenanceAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
