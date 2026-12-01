from flask import Flask, render_template, request, redirect, url_for
import mysql.connector
from dotenv import load_dotenv
import os
from decimal import Decimal, InvalidOperation

load_dotenv()

app = Flask(__name__)


def get_db_connection():
    return mysql.connector.connect(
        host=os.getenv("DB_HOST"),
        port=int(os.getenv("DB_PORT", "3306")),
        user=os.getenv("DB_USER"),
        password=os.getenv("DB_PASSWORD"),
        database=os.getenv("DB_NAME")
    )


def validate_stats(form):
    try:
        games_played = int(form["games_played"])

        if not 0 <= games_played <= 82:
            return False

        fields = [
            "points_per_game",
            "rebounds_per_game",
            "assists_per_game",
            "steals_per_game",
            "blocks_per_game"
        ]

        for field in fields:
            value = Decimal(form[field])

            if not value.is_finite():
                return False

            if not 0 <= value <= Decimal("9999.9"):
                return False

        return True

    except (ValueError, InvalidOperation, KeyError):
        return False



@app.route("/")
def home():
    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)

    cursor.execute("""
        SELECT
            p.player_id,
            r.roster_id,
            ps.stat_id,
            CONCAT(p.first_name, ' ', p.last_name) AS player_name,
            t.team_name,
            t.abbreviation,
            s.season_name,
            ps.games_played,
            ps.points_per_game,
            ps.rebounds_per_game,
            ps.assists_per_game,
            ps.steals_per_game,
            ps.blocks_per_game
        FROM players p
        JOIN team_rosters r
            ON p.player_id = r.player_id
        JOIN teams t
            ON r.team_id = t.team_id
        JOIN seasons s
            ON r.season_id = s.season_id
        JOIN player_stats ps
            ON r.roster_id = ps.roster_id
        WHERE s.season_name = '2025-2026'
        ORDER BY ps.points_per_game DESC
    """)

    players = cursor.fetchall()

    cursor.execute("""
        SELECT team_id, team_name, abbreviation
        FROM teams
        ORDER BY team_name
    """)

    teams = cursor.fetchall()

    cursor.close()
    conn.close()

    return render_template(
        "index.html",
        players=players,
        teams=teams,
        total_players=len(players),
        total_teams=len(teams)
    )


@app.route("/add", methods=["GET", "POST"])
def add_player():
    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)

    try:
        if request.method == "POST":
            if not validate_stats(request.form):
                return "Invalid player statistics.", 400

            first_name = request.form["first_name"].strip()
            last_name = request.form["last_name"].strip()
            team_id = int(request.form["team_id"])

            if not first_name or not last_name:
                return "Player name is required.", 400

            cursor.execute("""
                SELECT season_id
                FROM seasons
                WHERE season_name = %s
            """, ("2025-2026",))

            season_id = cursor.fetchone()["season_id"]

            cursor.execute("""
                INSERT INTO players (first_name, last_name)
                VALUES (%s, %s)
            """, (first_name, last_name))

            player_id = cursor.lastrowid

            cursor.execute("""
                INSERT INTO team_rosters
                (player_id, team_id, season_id)
                VALUES (%s, %s, %s)
            """, (player_id, team_id, season_id))

            roster_id = cursor.lastrowid

            cursor.execute("""
                INSERT INTO player_stats (
                    roster_id,
                    games_played,
                    points_per_game,
                    rebounds_per_game,
                    assists_per_game,
                    steals_per_game,
                    blocks_per_game
                )
                VALUES (%s, %s, %s, %s, %s, %s, %s)
            """, (
                roster_id,
                request.form["games_played"],
                request.form["points_per_game"],
                request.form["rebounds_per_game"],
                request.form["assists_per_game"],
                request.form["steals_per_game"],
                request.form["blocks_per_game"]
            ))

            conn.commit()

            return redirect(url_for("home"))

        cursor.execute("""
            SELECT team_id, team_name
            FROM teams
            ORDER BY team_name
        """)

        teams = cursor.fetchall()

        return render_template("add.html", teams=teams)

    except mysql.connector.Error:
        conn.rollback()
        return "Unable to add player.", 500

    finally:
        cursor.close()
        conn.close()

@app.route("/edit/<int:stat_id>", methods=["GET", "POST"])
def edit_player(stat_id):
    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)

    try:
        if request.method == "POST":
            if not validate_stats(request.form):
                return "Invalid player statistics.", 400

            cursor.execute("""
                UPDATE player_stats
                SET games_played = %s,
                    points_per_game = %s,
                    rebounds_per_game = %s,
                    assists_per_game = %s,
                    steals_per_game = %s,
                    blocks_per_game = %s
                WHERE stat_id = %s
            """, (
                request.form["games_played"],
                request.form["points_per_game"],
                request.form["rebounds_per_game"],
                request.form["assists_per_game"],
                request.form["steals_per_game"],
                request.form["blocks_per_game"],
                stat_id
            ))

            conn.commit()

            return redirect(url_for("home"))

        cursor.execute("""
            SELECT
                ps.*,
                CONCAT(p.first_name, ' ', p.last_name)
                    AS player_name,
                t.team_name
            FROM player_stats ps
            JOIN team_rosters r
                ON ps.roster_id = r.roster_id
            JOIN players p
                ON r.player_id = p.player_id
            JOIN teams t
                ON r.team_id = t.team_id
            WHERE ps.stat_id = %s
        """, (stat_id,))

        player = cursor.fetchone()

        if player is None:
            return "Player not found.", 404

        return render_template("edit.html", player=player)

    except mysql.connector.Error:
        conn.rollback()
        return "Unable to update player.", 500

    finally:
        cursor.close()
        conn.close()


@app.route("/delete/<int:stat_id>", methods=["POST"])
def delete_player(stat_id):
    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)

    try:
        cursor.execute("""
            SELECT ps.roster_id, r.player_id
            FROM player_stats ps
            JOIN team_rosters r
                ON ps.roster_id = r.roster_id
            WHERE ps.stat_id = %s
            FOR UPDATE
        """, (stat_id,))

        player = cursor.fetchone()

        if player is None:
            return "Player not found.", 404

        roster_id = player["roster_id"]
        player_id = player["player_id"]

        cursor.execute("""
            DELETE FROM player_stats
            WHERE stat_id = %s
        """, (stat_id,))

        cursor.execute("""
            DELETE FROM team_rosters
            WHERE roster_id = %s
        """, (roster_id,))

        cursor.execute("""
            DELETE FROM players
            WHERE player_id = %s
            AND NOT EXISTS (
                SELECT 1
                FROM team_rosters
                WHERE player_id = %s
            )
        """, (player_id, player_id))

        conn.commit()

        return redirect(url_for("home"))

    except mysql.connector.Error:
        conn.rollback()
        return "Unable to delete player.", 500

    finally:
        cursor.close()
        conn.close()


if __name__ == "__main__":
    app.run(debug=False)
