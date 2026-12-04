import LeanVerify.Correctness
namespace LeanVerify
def leagueInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (leagueMint leagueInit 2 (2 * leagueUnitCostWei)).isSome = true := by decide
example : leagueMint { leagueInit with locked := 2 } 1 leagueUnitCostWei = none := by decide
example : leagueAcceptOwner leagueInit 0 = none := by decide
end LeanVerify
