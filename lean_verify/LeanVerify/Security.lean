import LeanVerify.Invariants
namespace LeanVerify
theorem league_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : leagueMint st amt val = none := by
  simp [leagueMint, hLock]

theorem league_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * leagueUnitCostWei) : leagueMint st amt val = none := by
  unfold leagueMint
  simp [Nat.not_le_of_lt hUnder]

theorem league_zero_owner_rejected (st : ContractState) :
    leagueAcceptOwner st 0 = none := by
  simp [leagueAcceptOwner]
end LeanVerify
