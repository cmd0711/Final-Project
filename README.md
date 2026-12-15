# NBA Atlantic Division Player Statistics Database

[Windows setup](SETUP.md) · [Manual test results](TESTING.md)

## Project Overview

This project was developed as part of the CS 623 Database Management final project at Pace University.

The purpose of this project is to provide NBA fans with a database and web application where they can search for players, view season averages, and compare player statistics across the five teams in the NBA Atlantic Division.

The application uses a MySQL relational database connected to a web interface developed with Python and Flask.

## Course Information

- **University:** Pace University
- **Course:** CS 623 – Database Management
- **Project Type:** Group Final Project

## Team Members

- Carlos Melenciano
- Donovan Lane
- Jonathan Fernandez
- Najee Mozie
- Kim Beomgwan

## NBA Teams

- Boston Celtics
- Brooklyn Nets
- New York Knicks
- Philadelphia 76ers
- Toronto Raptors

## Project Objectives

- Design and implement a relational database using MySQL.
- Create an Entity Relationship Diagram (ERD).
- Normalize the database to Third Normal Form (3NF).
- Store NBA player information and season statistics.
- Develop a functional web application using Python and Flask.
- Implement CRUD operations (Create, Read, Update, Delete).
- Allow users to search, filter, and compare player statistics.

## Database Structure

The database contains five related tables:

| Table | Description |
|---|---|
| teams | Stores NBA team information. |
| players | Stores individual player information. |
| seasons | Stores NBA season information. |
| team_rosters | Connects players to teams and seasons. |
| player_stats | Stores individual player season statistics. |

The database contains five NBA teams, 93 player records, and two season records. The player statistics currently available in the application are for the 2025–2026 NBA season.

## Database Normalization

The database was designed using Third Normal Form (3NF) to reduce data redundancy and improve data consistency.

Player information, team information, season information, and statistics are stored in separate tables. Primary keys and foreign keys are used to establish relationships between the tables and maintain referential integrity.

The team_rosters table connects players to their respective teams and seasons without repeating unnecessary information.

## Application Features

- View NBA player statistics.
- Search for players by name.
- Filter players by team.
- View points, rebounds, assists, steals, and blocks per game.
- Add new players and their statistics.
- Update existing player statistics.
- Delete player records.
- Validate user input before saving information.

## CRUD Operations

| Operation | Functionality |
|---|---|
| Create | Add a new player and season statistics. |
| Read | Display and search existing player records. |
| Update | Modify existing player statistics. |
| Delete | Remove a player's statistics and associated roster record. |

## Technologies Used

- **MySQL:** Relational database management system.
- **MySQL Workbench:** Database design, development, and ERD creation.
- **Python:** Backend programming.
- **Flask:** Web application framework.


## AI Usage Disclosure

AI assistance was used to help fix bugs with the web application code.
