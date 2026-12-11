# Run the NBA dashboard on Windows

These steps use PowerShell, Git, Python 3.13, MySQL Server 8.0 and MySQL Workbench. The app reads the 2025–2026 season from a local database. The sample data includes five teams and 93 players.

## 1. Open the project

For a new checkout:

```powershell
Set-Location $HOME
git clone https://github.com/cmd0711/Final-Project.git
Set-Location .\Final-Project
```

If you already have the project, open PowerShell in the folder containing `app.py` and `requirements.txt`. Run the remaining project commands from that folder.

## 2. Start MySQL and import the sample data once

Check the local service in PowerShell:

```powershell
Get-Service MySQL80
Test-NetConnection 127.0.0.1 -Port 3306
```

If the service is stopped, run `Start-Service MySQL80` from an administrator PowerShell window. Confirm that the service is running and `TcpTestSucceeded` is true. Substitute your service name if it differs.

1. Open the local connection in MySQL Workbench. Refresh **Schemas**.
2. If `nba_atlantic_division` already exists, **skip the import** and check the counts below. The script drops and recreates five project tables, replacing their contents.
3. For an empty installation, choose **File → Open SQL Script** and open [the final database script](database/nba_atlantic_division_final.sql). Run the whole script with no text selected. Check **Action Output** for errors and refresh **Schemas**.
4. In a new query tab, run:

```sql
USE nba_atlantic_division;
SELECT
    (SELECT COUNT(*) FROM teams) AS teams,
    (SELECT COUNT(*) FROM seasons) AS seasons,
    (SELECT COUNT(*) FROM players) AS players,
    (SELECT COUNT(*) FROM team_rosters) AS rosters,
    (SELECT COUNT(*) FROM player_stats) AS stats;
```

The sample counts in order are **5, 2, 93, 93, 93**.

## 3. Configure local database access

If you already have an application account with the necessary permissions, reuse it. Otherwise, use an authorized local administrator connection in Workbench to create the account once. Save the generated password privately for the next step.

```sql
CREATE USER 'nba_app'@'localhost' IDENTIFIED BY RANDOM PASSWORD;
```

In another query tab, grant access to the five project tables:

```sql
USE nba_atlantic_division;
GRANT SELECT ON teams TO 'nba_app'@'localhost';
GRANT SELECT ON seasons TO 'nba_app'@'localhost';
GRANT SELECT, INSERT, DELETE ON players TO 'nba_app'@'localhost';
GRANT SELECT, INSERT, DELETE ON team_rosters TO 'nba_app'@'localhost';
GRANT SELECT, INSERT, UPDATE, DELETE ON player_stats TO 'nba_app'@'localhost';
```

Back in the project folder, check that Git ignores the local settings file:

```powershell
git check-ignore .env
```

If the command does not print `.env`, resolve the ignore rule before entering credentials. Keep both `.env` and `.venv/` out of commits. Leave `.env.example` unchanged.

```powershell
if (-not (Test-Path .env)) { Copy-Item .env.example .env }
notepad .env
```

Set these five values. Use your local application password in place of the placeholder, then save the file.

```dotenv
DB_HOST=127.0.0.1
DB_PORT=3306
DB_USER=nba_app
DB_PASSWORD='replace-with-your-local-password'
DB_NAME=nba_atlantic_division
```

## 4. Install dependencies and start Flask

Create the environment once and install the packages listed in [requirements.txt](requirements.txt):

```powershell
py -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
```

Start the app with:

```powershell
.\.venv\Scripts\python.exe app.py
```

Open [the dashboard](http://127.0.0.1:5000/) and leave PowerShell running. Check the totals, then follow the [manual tests](TESTING.md). Press **Ctrl+C** to stop Flask. On subsequent runs, start MySQL if needed and run only the Flask command.

## Troubleshooting the Windows service

If MySQL80 fails to start, check the configured paths with `sc.exe qc MySQL80`. For the standard paths below, validate the configuration in PowerShell:

```powershell
& "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysqld.exe" "--defaults-file=C:\ProgramData\MySQL\MySQL Server 8.0\my.ini" --validate-config --console
```

On the tested machine, error `MY-010095` reported that the configured `Uploads` directory was missing. **Only if the error reports that exact missing path**, recreate it and start the service from administrator PowerShell:

```powershell
New-Item -ItemType Directory -Path "C:\ProgramData\MySQL\MySQL Server 8.0\Uploads" -Force
Start-Service MySQL80
Test-NetConnection 127.0.0.1 -Port 3306
```

If the message identifies a different path or error, troubleshoot that specific message before changing the installation.
