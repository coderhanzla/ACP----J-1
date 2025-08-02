CREATE TABLE Teams (
    team_id INT PRIMARY KEY,
    team_name VARCHAR(50),
    city VARCHAR(50),
    state CHAR(2)
);

CREATE TABLE Players (
    player_id INT PRIMARY KEY,
    name VARCHAR(50),
    team_id INT,
    age INT,
    position VARCHAR(20),
    FOREIGN KEY (team_id) REFERENCES Teams(team_id)
);

CREATE TABLE Matches (
    match_id INT PRIMARY KEY,
    home_team_id INT,
    away_team_id INT,
    home_score INT,
    away_score INT,
    date DATE,
    FOREIGN KEY (home_team_id) REFERENCES Teams(team_id),
    FOREIGN KEY (away_team_id) REFERENCES Teams(team_id)
);

INSERT INTO Teams VALUES
(1, 'New York Knights', 'New York', 'NY'),
(2, 'Brooklyn Bulls', 'Brooklyn', 'NY'),
(3, 'LA Eagles', 'Los Angeles', 'CA'),
(4, 'Chicago Hawks', 'Chicago', 'IL');

INSERT INTO Players VALUES
(101, 'James Smith', 1, 28, 'Guard'),
(102, 'Liam Johnson', 2, 24, 'Forward'),
(103, 'Noah Davis', 1, 27, 'Center'),
(104, 'Mason Lee', 3, 30, 'Guard');

INSERT INTO Matches VALUES
(201, 1, 2, 98, 95, '2025-07-15'),
(202, 2, 4, 85, 89, '2025-07-20'),
(203, 3, 1, 90, 93, '2025-07-25');

SELECT * FROM Teams WHERE state = 'NY';

SELECT name 
FROM Players 
WHERE team_id IN (
    SELECT team_id FROM Teams WHERE state = 'NY'
);

SELECT * 
FROM Matches 
WHERE home_team_id IN (
    SELECT team_id FROM Teams WHERE state = 'NY'
);

SELECT team_id, COUNT(*) AS total_players
FROM Players
WHERE team_id IN (
    SELECT team_id FROM Teams WHERE state = 'NY'
)
GROUP BY team_id;

SELECT AVG(age) AS average_age
FROM Players
WHERE team_id IN (
    SELECT team_id FROM Teams WHERE state = 'NY'
);

SELECT name, age
FROM Players
WHERE team_id IN (
    SELECT team_id FROM Teams WHERE state = 'NY'
) AND age > (
    SELECT AVG(age)
    FROM Players
    WHERE team_id IN (
        SELECT team_id FROM Teams WHERE state = 'NY'
    )
);

SELECT *
FROM Matches
WHERE home_team_id IN (
    SELECT team_id FROM Teams WHERE state = 'NY'
)
AND away_team_id IN (
    SELECT team_id FROM Teams WHERE state = 'NY'
);
