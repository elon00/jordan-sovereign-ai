-- Grounded in jordan-sovereign-ai (scripts/rea_inspector.py, scripts/rsi_engine.py, src/conway_consensus.py, src/pqc_layer.py)
namespace LeanVerify
def jordan_sovereign_aiQuotaCap : Nat := 10000
def jordan_sovereign_aiEpochUnit : Nat := 100000
inductive JordanSovereignAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
