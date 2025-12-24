create database e_sport_events_db;
use e_sport_events_db;
-- club table
create table club (
	id int AUTO_INCREMENT PRIMARY KEY,
    name varchar(50) not null,
    city varchar(50) not null,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
-- team table
create table team (
	id int AUTO_INCREMENT PRIMARY KEY,
    name varchar(50) not null,
    game varchar(50) not null,
    club_id int not null,
    FOREIGN KEY (club_id) REFERENCES club(id) ON DELETE CASCADE
);
-- player table
create table player (
    id int AUTO_INCREMENT PRIMARY KEY,
    pseudo varchar(50) not null,
    role varchar(50) not null,
    salary decimal(10, 2),
    team_id int not null,
FOREIGN key (team_id) REFERENCES team(id) ON DELETE CASCADE
);
-- Tournament table
CREATE TABLE Tournament (
    id int AUTO_INCREMENT PRIMARY KEY,
    title varchar(100) not null,
    cashprize decimal(10, 2),
    format varchar(50),
    tournament_date DATE
);
-- Matches table
CREATE TABLE matches (
	id int AUTO_INCREMENT PRIMARY KEY,
    score_a int,
    score_b int,
    team_a int not null,
    team_b int not null,
    tournament_id int not null,
    winner_id int not null,
    FOREIGN KEY (team_a) REFERENCES team(id),
    FOREIGN KEY (team_b) REFERENCES team(id),
    FOREIGN KEY (tournament_id) REFERENCES tournament(id) ON DELETE CASCADE,
    FOREIGN KEY (winner_id) REFERENCES team(id)
);
-- Sponsor table
CREATE TABLE sponsor (
	id int AUTO_INCREMENT PRIMARY KEY,
    name varchar(50) not null,
    contribution decimal(10, 2),
    tournament_id int,
    FOREIGN KEY (tournament_id) REFERENCES tournament(id) ON DELETE CASCADE
);