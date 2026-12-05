-- Grounded in alcat-mesh (server.ts, vite.config.ts, netlify/functions/api.ts, scripts/audit-crypto.mjs)
namespace LeanVerify
def alcat_meshQuotaCap : Nat := 10000
def alcat_meshEpochUnit : Nat := 100000
inductive AlcatMeshStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
