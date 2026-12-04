-- Grounded in league (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def leagueUnitCostWei : Nat := 1
def leagueMaxCap : Nat := 10000
def leagueDecimals : Nat := 9
inductive LeagueErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
