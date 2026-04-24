DROP DATABASE IF EXISTS Movies;
CREATE DATABASE Movies;
USE Movies;
CREATE TABLE Actor (
    idActor      INT AUTO_INCREMENT PRIMARY KEY,
    ActorName    VARCHAR(45) NOT NULL,
    Role         VARCHAR(45),
    Street       VARCHAR(100),
    City         VARCHAR(45),
    Country      VARCHAR(45),
    phoneNum     VARCHAR(20)
);

CREATE TABLE Director (
    idDirector           INT AUTO_INCREMENT PRIMARY KEY,
    directorName         VARCHAR(45) NOT NULL,
    directorNationality  VARCHAR(45)
);

CREATE TABLE Film (
    idFilm      INT AUTO_INCREMENT PRIMARY KEY,
    title       VARCHAR(100) NOT NULL,
    genre       VARCHAR(45),
    budget      INT,
    idDirector  INT,
    CONSTRAINT fk_film_director
	FOREIGN KEY (idDirector) REFERENCES Director(idDirector)
);

CREATE TABLE Shooting_Sched (
    idSchedule  INT AUTO_INCREMENT PRIMARY KEY,
    shootDate   DATE,
    shootTime   TIME
);

CREATE TABLE Scene (
    idScene     INT AUTO_INCREMENT PRIMARY KEY,
    location    VARCHAR(100),
    duration    VARCHAR(45),
    idFilm      INT,
    idSchedule  INT,
    CONSTRAINT fk_scene_film
	FOREIGN KEY (idFilm) REFERENCES Film(idFilm),
    CONSTRAINT fk_scene_schedule
	FOREIGN KEY (idSchedule) REFERENCES Shooting_Sched(idSchedule)
);

CREATE TABLE Hobbies (
    idHobby     INT AUTO_INCREMENT PRIMARY KEY,
    hobby_name  VARCHAR(45) NOT NULL
);

CREATE TABLE Has_Hobby (
    idActor   INT,
    idHobby   INT,
    PRIMARY KEY (idActor, idHobby),
    CONSTRAINT fk_hasHobby_actor
	FOREIGN KEY (idActor) REFERENCES Actor(idActor),
    CONSTRAINT fk_hasHobby_hobby
	FOREIGN KEY (idHobby) REFERENCES Hobbies(idHobby)
);

CREATE TABLE Acts_in (
    idActor INT,
    idFilm  INT,
    PRIMARY KEY (idActor, idFilm),
    CONSTRAINT fk_actsin_actor
	FOREIGN KEY (idActor) REFERENCES Actor(idActor),
    CONSTRAINT fk_actsin_film
	FOREIGN KEY (idFilm) REFERENCES Film(idFilm)
    
);

CREATE TABLE Participate_in (
    idActor INT,
    idScene INT,
    PRIMARY KEY (idActor, idScene),
    CONSTRAINT fk_participate_actor
	FOREIGN KEY (idActor) REFERENCES Actor(idActor),
    CONSTRAINT fk_participate_scene
	FOREIGN KEY (idScene) REFERENCES Scene(idScene)

);

INSERT INTO Director (idDirector, directorName, directorNationality) VALUES
(1, 'Joe Wright',              'British'),
(2, 'Martin Campbell',         'New Zealand'),
(3, 'Ingmar Bergman',          'Swedish'),
(4, 'Francis Ford Coppola',    'American'),
(5, 'Blake Edwards',           'American'),
(6, 'Damien Chazelle',         'American'),
(7, 'Andrew Stanton',          'American'),
(8, 'Mark Mylod',              'Canadian'),
(9, 'David Frankel',           'American'),
(10,'Christopher Nolan',       'British');

INSERT INTO Film (idFilm, title, genre, budget, idDirector) VALUES
(1, 'Atonement',               'Romantic War Drama', 30,  1),
(2, 'Casino Royale',           'Action / Spy',       150, 2),
(3, 'Persona',                 'Psychological Drama',1,   3),  
(4, 'The Godfather',           'Crime / Drama',      7,   4),
(5, 'Breakfast at Tiffany''s', 'Romantic Comedy',    3,   5),
(6, 'Whiplash',                'Drama / Music',      3,   6),
(7, 'Finding Nemo',            'Animation / Family', 94,  7),
(8, 'The Menu',                'Horror / Thriller',  30,  8),
(9, 'The Devil Wears Prada',   'Comedy / Drama',     35,  9),
(10,'Inception',               'Sci-Fi / Action',    160, 10);



INSERT INTO Actor (idActor, Actorname, Role, Street,City,Country, phonenum) VALUES
(1, 'James McAvoy',      'Lead',       'Street 1', 'London', 'UK',        111111111),
(2, 'Keira Knightley',   'Lead',       'Street 2', 'London', 'UK',        222222222),
(3, 'Saoirse Ronan',     'Supporting', 'Street 3', 'Dublin', 'Ireland',   333333333),
(4, 'Daniel Craig',      'Lead',       'Street 4', 'London', 'UK',        444444444),
(5, 'Eva Green',         'Supporting', 'Street 5', 'Paris', 'France',     555555555),
(6, 'Al Pacino',         'Lead',       'Street 6', 'New York', 'USA',     666666666),
(7, 'Marlon Brando',     'Lead',       'Street 7', 'Los Angeles', 'USA',  777777777),
(8, 'Audrey Hepburn',    'Lead',       'Street 8', 'New York', 'USA',     888888888),
(9, 'Anne Hathaway',     'Lead',       'Street 9', 'New York', 'USA',     999999999),
(10,'Leonardo DiCaprio', 'Lead',       'Street 10', 'Los Angeles', 'USA', 101010101);

INSERT INTO Shooting_Sched (idSchedule, shootDate, shootTime) VALUES
(1, '2024-01-01', '08:00:00'),
(2, '2024-01-02', '09:00:00'),
(3, '2024-01-03', '10:00:00'),
(4, '2024-01-04', '11:00:00'),
(5, '2024-01-05', '12:00:00'),
(6, '2024-01-06', '13:00:00'),
(7, '2024-01-07', '14:00:00'),
(8, '2024-01-08', '15:00:00'),
(9, '2024-01-09', '16:00:00'),
(10,'2024-01-10', '17:00:00');

INSERT INTO Hobbies (idHobby, hobby_name) VALUES
(1, 'Reading'),
(2, 'Music'),
(3, 'Sports'),
(4, 'Cooking'),
(5, 'Painting'),
(6, 'Travel'),
(7, 'Gaming'),
(8, 'Dancing'),
(9, 'Photography'),
(10,'Writing');


INSERT INTO Scene (idScene, location, duration, idFilm, idSchedule) VALUES
(1,  'London',          '3 min',  1, 1),
(2,  'Casino',          '5 min',  2, 2),
(3,  'Cottage',         '4 min',  3, 3),
(4,  'Sicily',          '6 min',  4, 4),
(5,  'New York Apt',    '4 min',  5, 5),
(6,  'Rehearsal Room',  '5 min',  6, 6),
(7,  'Ocean',           '4 min',  7, 7),
(8,  'Restaurant',      '5 min',  8, 8),
(9,  'Fashion Office',  '4 min',  9, 9),
(10, 'Dream Level 1',   '6 min', 10,10);

INSERT INTO Has_Hobby (idActor, idHobby) VALUES
(1, 1),
(1, 2),
(2, 3),
(3, 4),
(4, 5),
(5, 6),
(6, 7),
(7, 8),
(8, 9),
(9, 10);


INSERT INTO Acts_in (idActor, idFilm) VALUES
(1, 1),  -- James McAvoy in Atonement
(2, 1),  -- Keira Knightley in Atonement
(3, 1),  -- Saoirse Ronan in Atonement
(4, 2),  -- Daniel Craig in Casino Royale
(5, 2),  -- Eva Green in Casino Royale
(6, 4),  -- Al Pacino in The Godfather
(7, 4),  -- Marlon Brando in The Godfather
(8, 5),  -- Audrey Hepburn in Breakfast at Tiffany's
(9, 9),  -- Anne Hathaway in The Devil Wears Prada
(10,10); -- Leonardo DiCaprio in Inception


INSERT INTO Participate_in (idActor, idScene) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10,10);

 

-- View all actors
SELECT * FROM Actor;


-- Show film titles with director's name
SELECT Film.title, Director.directorName
FROM Film
JOIN Director ON Film.idDirector = Director.idDirector;


-- List of actors living in the UK
SELECT ActorName, City, Country
FROM Actor
WHERE Country = 'UK';


-- List of actors starring in the film Atonement
SELECT Actor.ActorName
FROM Actor
JOIN Acts_in ON Actor.idActor = Acts_in.idActor
JOIN Film ON Film.idFilm = Acts_in.idFilm
WHERE Film.title = 'Atonement';


-- Show the number of actors in each film
SELECT Film.title, COUNT(Acts_in.idActor) AS numActors
FROM Film
LEFT JOIN Acts_in ON Film.idFilm = Acts_in.idFilm
GROUP BY Film.title;


-- Show each actor's hobbies
SELECT Actor.ActorName, Hobbies.hobby_name
FROM Actor
JOIN Has_Hobby ON Actor.idActor = Has_Hobby.idActor
JOIN Hobbies ON Has_Hobby.idHobby = Hobbies.idHobby;


-- Showing the actors who participated in the filming scenes on 2024-01-01
SELECT Actor.ActorName
FROM Actor
JOIN Participate_in ON Actor.idActor = Participate_in.idActor
JOIN Scene ON Participate_in.idScene = Scene.idScene
JOIN Shooting_Sched ON Scene.idSchedule = Shooting_Sched.idSchedule
WHERE Shooting_Sched.shootDate = '2024-01-01';


-- highest budget film
SELECT title, budget
FROM Film
ORDER BY budget DESC
LIMIT 1;


-- All films are selected from American directors only
SELECT Film.title, Director.directorName
FROM Film
JOIN Director ON Film.idDirector = Director.idDirector
WHERE Director.directorNationality = 'American';


-- Show all actors whose hobby is painting
SELECT Actor.ActorName
FROM Actor
JOIN Has_Hobby ON Actor.idActor = Has_Hobby.idActor
JOIN Hobbies ON Has_Hobby.idHobby = Hobbies.idHobby
WHERE Hobbies.hobby_name = 'Painting';


-- Showing the shooting times and dates for each scene along with the film's name
SELECT Film.title, Scene.location, Shooting_Sched.shootDate, Shooting_Sched.shootTime
FROM Scene
JOIN Film ON Scene.idFilm = Film.idFilm
JOIN Shooting_Sched ON Scene.idSchedule = Shooting_Sched.idSchedule;


-- Show film title and number of views
SELECT Film.title, COUNT(Scene.idScene) AS number_of_scenes
FROM Film
LEFT JOIN Scene ON Film.idFilm = Scene.idFilm
GROUP BY Film.title;


-- Delete scene three
DELETE FROM Participate_in
WHERE idScene = 3;
DELETE FROM Scene
WHERE idScene = 3;


-- List of actors who starred in a film directed by a British director
SELECT DISTINCT Actor.ActorName
FROM Actor
JOIN Acts_in ON Actor.idActor = Acts_in.idActor
JOIN Film ON Acts_in.idFilm = Film.idFilm
JOIN Director ON Film.idDirector = Director.idDirector
WHERE Director.directorNationality = 'British';


-- Showing movies with budgets over 50
SELECT title, budget
FROM Film
WHERE budget > 50;


-- Showing scenes that are 5 minutes long
SELECT idScene, location, duration
FROM Scene
WHERE duration = '5 min';