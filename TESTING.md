# NBA Atlantic Division | Manual test results

**Tester:** Donovan Lane · **Environment:** Windows PowerShell 5.1, Python 3.13, MySQL 8.0, MySQL Workbench and Chrome.

**Result: Passed.** The dashboard displayed 5 teams and 93 players for 2025–2026. After the temporary player was removed, the player, roster and statistics tables each contained 93 rows again.

## Results

| Check | Action and expected result | Result |
| --- | --- | --- |
| Local connection | Start MySQL80 and verify that localhost accepts connections on port 3306. | Pass |
| Database import | Confirm 5 teams, 2 seasons, 93 players, 93 roster entries and 93 statistics rows. | Pass |
| Dashboard | Open the [local app](http://127.0.0.1:5000/). Compare the team and player totals with MySQL. | Pass |
| Search | Search for Jaylen Brown. Check for BOS, 71 games and 28.7 PPG. Clear the search. | Pass |
| Team filters | Check the visible rows for BOS (17), BKN (20), NYK (18), PHI (20) and TOR (18). Return to All Teams. | Pass |
| Create | Add the NYK test player below. Refresh and search for Testplayer. The dashboard should show 94 total players. | Pass |
| Update | Change the test player's scoring average from 12.5 to 18.5 PPG. Refresh and verify the new value. | Pass |
| Form validation | Try 83 games, −1 games, −5 PPG and an empty required field separately. Each invalid entry should be rejected. | Pass |
| Cancel deletion | Cancel the confirmation dialog. The test player should remain. | Pass |
| Confirm deletion | Delete only Donovan Testplayer. Refresh and verify that the total returns to 93. | Pass |
| Database cleanup | Count the rows in players, team_rosters and player_stats. Expect 93 in each. | Pass |

These checks cover the browser workflow and database counts. The validation test checks what a user can submit through the form; it does not independently test server-side validation.

## Repeating the test

Follow the [Windows setup guide](SETUP.md) and leave Flask running. Use a local copy of the sample database. Before adding the row, verify that the name below is unused. Run the checks above in order, changing only this temporary player.

| First name | Last name | Team | GP | PPG | RPG | APG | SPG | BPG |
| --- | --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Donovan | Testplayer | New York Knicks | 10 | 12.5 | 4.0 | 6.0 | 1.0 | 0.5 |

## Database check

Run this in a new Workbench query tab before adding the test player and
after each change. The queries only read data. The second result grid
shows how the player, team, season, roster and statistics are related.

```sql
USE nba_atlantic_division;

SELECT
    (SELECT COUNT(*) FROM teams) AS teams,
    (SELECT COUNT(*) FROM seasons) AS seasons,
    (SELECT COUNT(*) FROM players) AS players,
    (SELECT COUNT(*) FROM team_rosters) AS rosters,
    (SELECT COUNT(*) FROM player_stats) AS stats,
    (SELECT COUNT(*) FROM players
     WHERE first_name = 'Donovan' AND last_name = 'Testplayer') AS test_players;

SELECT p.player_id, r.roster_id, ps.stat_id, t.abbreviation, s.season_name,
       ps.games_played, ps.points_per_game, ps.rebounds_per_game,
       ps.assists_per_game, ps.steals_per_game, ps.blocks_per_game
FROM players AS p
JOIN team_rosters AS r ON r.player_id = p.player_id
JOIN player_stats AS ps ON ps.roster_id = r.roster_id
JOIN teams AS t ON t.team_id = r.team_id
JOIN seasons AS s ON s.season_id = r.season_id
WHERE p.first_name = 'Donovan' AND p.last_name = 'Testplayer';
```

| Stage | Players / rosters / stats | Test players | Expected second grid |
| --- | --- | ---: | --- |
| Before adding | 93 / 93 / 93 | 0 | Empty |
| Added or invalid edit rejected | 94 / 94 / 94 | 1 | NYK, 2025–2026, 10 GP, 12.5 PPG |
| Updated or deletion canceled | 94 / 94 / 94 | 1 | Same IDs, 10 GP, 18.5 PPG |
| Deletion confirmed | 93 / 93 / 93 | 0 | Empty |

Teams and seasons should stay at 5 and 2 throughout. If the results differ, record the action, expected result and actual result before repeating the test.
