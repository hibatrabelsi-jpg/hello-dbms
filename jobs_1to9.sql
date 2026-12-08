
--- Création data base  :
CREATE DATABASE hello_dbms

--- TEST :
DESCRIBE world;

--JOB 1 :
-- Question 2:
SELECT population FROM world WHERE Country ='Germany';

-- Question 2 :
-- 1:
SELECT Population, Country FROM world  WHERE Country IN ('Sweden ', 'Norway ', 'Denmark ');

-- 2:
SELECT Country FROM world WHERE `Area (sq. mi.)` > 200000 AND `Area (sq. mi.)`< 300000;

--JOB 2:
-- 1 Commençant par la lettre B:
SELECT Country FROM world WHERE Country LIKE "B%";

-- 2 Commençant par Al:
SELECT Country FROM world WHERE Country LIKE "Al%";

--3 Finissant par Y:
SELECT Country FROM world WHERE Country LIKE '%y ';

-- 4 Finissant par land:
SELECT Country FROM world WHERE Country LIKE '%land ';

-- 5 Contenant un W:
SELECT Country FROM world WHERE Country LIKE '%w% ';

-- 6 Contenant  oo ou ee :
SELECT Country FROM world WHERE Country LIKE '%oo% ' OR Country LIKE '%ee% ';

--7 Contenant 3 fois la lettre A :
SELECT Country FROM world WHERE Country LIKE '%a%a%a% ' ;

-- 8 ayant le lettre R comme seconde lettre :
SELECT Country FROM world WHERE Country LIKE '_r% ';

-- JOB 3 :
CREATE TABLE students( student_id INT PRIMARY KEY, first_name VARCHAR(50), last_name VARCHAR(50), age INT, grade VARCHAR (5));

INSERT INTO students (student_id, first_name, last_name, age, grade) VALUES (1, 'Alice', 'Johnson', 22,'A+'),(2, 'Bob','Smith', 20, 'B'), (3, 'Charlie', 'Williams', 21, 'C'), (4, 'David', 'Brown', 23, 'B+'), (5, 'Eva', 'Davis', 19, 'A'),(6, 'Franck', 'Jones', 22, 'C+');

-- 1 :
DESCRIBE students;
SELECT * FROM students;

--2 Filtre la table et affiche eleves de plus de 20 ans:
SELECT * FROM students WHERE age > 20;

-- 3 classement eleves selon note croissant, decroissant :
SELECT first_name, last_name FROM students ORDER BY grade ASC ;
SELECT * FROM students ORDER BY grade DESC;

--JOB 4:
--JOB 4:
CREATE TABLE nobel ( yr INT, subject VARCHAR(50), winner VARCHAR(250));
INSERT INTO nobel (yr, subject, winner) VALUES
(1960, 'Chemistry', 'Willard F. Libby'),
(1960, 'Literature', 'Saint-John Perse'),
(1960, 'Medicine', 'Sir Frank Macfarlane Burnet'),
(1960, 'Medicine', 'Peter Medawar'),
(1921, 'Physics', 'Albert Einstein'),
(1967, 'Literature', 'Miguel Angel Asturias'),
(1980, 'Literature', 'Czeslaw Milosz'),
(1981, 'Literature', 'Elias Canetti'),
(1982, 'Literature', 'Gabriel Garcia Marquez'),
(1983, 'Literature', 'William Golding'),
(1984, 'Literature', 'Jaroslav Seifert'),
(1985, 'Literature', 'Claude Simon'),
(1986, 'Literature', 'Wole Soyinka'),
(1986, 'Peace', 'Elie Wiesel'),
(1986, 'Physics', 'Ernst Ruska'),
(1987, 'Literature', 'Joseph Brodsky'),
(1988, 'Literature', 'Naguib Mahfouz'),
(1989, 'Literature', 'Camilo Jose Cela');

--1 afficher les nobels de 1986 :
SELECT * FROM nobel WHERE yr = 1986;

-- 2 Afficher nobel de litterature de 1967:

SELECT winner FROM nobel WHERE subject = 'Literature' AND yr = 1967;

-- 3 Afficher année et le sujet du prix nobel d'Albert Einstein:
SELECT yr, subject FROM nobel WHERE winner = 'Albert Einstein';

-- 4 Afficher détails (année , sujet, laureat) des laureats du prix de Littérature de 1980 à 1989 inclus:

SELECT yr, subject, winner FROM nobel WHERE subject = 'Literature' AND yr BETWEEN 1980 AND 1989;

-- 5 Afficher les details des lauréats du prix de Maths :
-- pas de mathematiques = 0 , alors j ai mis physique
SELECT yr, subject, winner FROM nobel WHERE subject= 'Physics';

-- JOB 5 :
-- 1 Afficher pays population supérieure à Russia :
SELECT country FROM world WHERE `Population` > (SELECT Population FROM world WHERE Country= 'Russia ');

-- 2 Afficher les Pays d'Europe dont le PIB par habitant est supérieur à Italy
SELECT Country, `GDP ($ per capita)`FROM world
WHERE `Region` LIKE '% EUROPE %'
AND `GDP ($ per capita)`>
(SELECT `GDP ($ per capita)`FROM world WHERE Country = 'Italy ')

-- 3 Afficher pays dont la pop est supérieure à Royaume unis et inférieure à Allemagne :
SELECT Country FROM world WHERE `Population`>
(SELECT `Population` FROM world WHERE Country = 'United kingdom ')
AND `Population`<( SELECT `Population` FROM world WHERE Country= 'Germany ');

-- 4 Créez une requête permettant d’afficher le nom et la population de chaque pays d'Europe, en pourcentage de la population de l'Allemagne.

SELECT Country,(Population / (SELECT Population FROM world WHERE Country = 'Germany '))* 100 FROM world
WHERE`Region` LIKE "%EUROPE%";

-- 5 Requete pour trouver le plus grand pays de chaque continent , nom et superficie
SELECT Country, `Region`, `Area (sq. mi.)` FROM World
WHERE( `Region`, `Area (sq. mi.)`)IN (SELECT `Region`, MAX(`Area (sq. mi.)`)
FROM world
GROUP BY Region);

-- JOB 6 :
-- 1 Affiche la pop TT du monde
SELECT SUM(Population) FROM world

-- 2 Afficher la pop totale pour chaque continent :
SELECT Region, SUM(Population) FROM world GROUP BY `Region`;

-- 3 Afficher le PIB total de chaqun des continents:
SELECT Region, SUM(`GDP ($ per capita)`)FROM world GROUP BY `Region` ;

--4 Afficher PIB total du continent africain:
SELECT SUM(`GDP ($ per capita)`) AS pib_total_afrique
FROM world
WHERE `Region` LIKE "%AFRICA%";

-- 5 Afficher nb de Pays ayant une superficie sup ou égale à 1 000 000 m2:
SELECT COUNT(Country) AS nb_pays_sup_1000000 FROM world WHERE `Area (sq. mi.)` >=1000000

-- 6 Pop TT de : Estonia, Latvia, Lithuania:
SELECT SUM(Population) AS Population_Total
FROM world
WHERE Country IN ('ESTONIA ', 'LATVIA ', 'LITHUANIA ');

-- 7 Afficher nombre de Pays de chaque continent :
SELECT COUNT(Country), `Region` FROM world GROUP BY `Region`;

-- 8 Afficher continents ayant une pop tt d'au moins 100 millions d'individus:
SELECT SUM(Population), Region  AS pop_TT
FROM world GROUP BY `Region`
HAVING SUM(`Population`)<= 100000000 ;

--JOB 7 :

-- 1. Table des équipes
CREATE TABLE eteam (
    id VARCHAR(3) PRIMARY KEY,
    teamname VARCHAR(50) NOT NULL,
    coach VARCHAR(50) NOT NULL
);

-- 2. Table des matchs
CREATE TABLE game (
    id INT PRIMARY KEY,
    mdate VARCHAR(12) NOT NULL,
    stadium VARCHAR(100) NOT NULL,
    team1 VARCHAR(3) NOT NULL,
    team2 VARCHAR(3) NOT NULL,
    FOREIGN KEY (team1) REFERENCES eteam(id),
    FOREIGN KEY (team2) REFERENCES eteam(id)
);

-- 3. Table des buts
CREATE TABLE goal (
    matchid INT NOT NULL,
    teamid VARCHAR(3) NOT NULL,
    player VARCHAR(100) NOT NULL,
    gtime INT NOT NULL,
    PRIMARY KEY (matchid, gtime),
    FOREIGN KEY (matchid) REFERENCES game(id),
    FOREIGN KEY (teamid) REFERENCES eteam(id)
);
-- 1. Insertion des équipes (eteam)
INSERT INTO eteam (id, teamname, coach) VALUES
('POL', 'Poland', 'Franciszek Smuda'),
('RUS', 'Russia', 'Dick Advocaat'),
('CZE', 'Czech Republic', 'Michal Bílek'),
('GRE', 'Greece', 'Fernando Santos'),
('NED', 'Netherlands', 'Bert van Marwijk'),
('DEN', 'Denmark', 'Morten Olsen'),
('GER', 'Germany', 'Joachim Löw'),
('POR', 'Portugal', 'Paulo Bento'),
('ESP', 'Spain', 'Vicente del Bosque'),
('ITA', 'Italy', 'Cesare Prandelli'),
('IRL', 'Republic of Ireland', 'Giovanni Trapattoni'),
('CRO', 'Croatia', 'Slaven Bilić'),
('UKR', 'Ukraine', 'Oleh Blokhin'),
('SWE', 'Sweden', 'Erik Hamrén'),
('ENG', 'England', 'Roy Hodgson'),
('FRA', 'France', 'Laurent Blanc');

-- 2. Insertion des matchs (game)
INSERT INTO game (id, mdate, stadium, team1, team2) VALUES
(1001, '8 June 2012', 'National Stadium, Warsaw', 'POL', 'GRE'),
(1002, '8 June 2012', 'Stadion Miejski (Wroclaw)', 'RUS', 'CZE'),
(1003, '12 June 2012', 'Stadion Miejski (Wroclaw)', 'GRE', 'CZE'),
(1004, '12 June 2012', 'National Stadium, Warsaw', 'POL', 'RUS'),
(1005, '16 June 2012', 'Stadion Miejski (Wroclaw)', 'CZE', 'POL'),
(1006, '16 June 2012', 'National Stadium, Warsaw', 'GRE', 'RUS'),
(1007, '9 June 2012', 'Metalist Stadium', 'NED', 'DEN'),
(1008, '9 June 2012', 'Arena Lviv', 'GER', 'POR'),
(1009, '13 June 2012', 'Arena Lviv', 'DEN', 'POR'),
(1010, '13 June 2012', 'Metalist Stadium', 'NED', 'GER'),
(1011, '17 June 2012', 'Metalist Stadium', 'POR', 'NED'),
(1012, '17 June 2012', 'Arena Lviv', 'DEN', 'GER'),
(1013, '10 June 2012', 'PGE Arena Gdansk', 'ESP', 'ITA'),
(1014, '10 June 2012', 'Stadion Miejski (Poznan)', 'IRL', 'CRO'),
(1015, '14 June 2012', 'Stadion Miejski (Poznan)', 'ITA', 'CRO'),
(1016, '14 June 2012', 'PGE Arena Gdansk', 'ESP', 'IRL'),
(1017, '18 June 2012', 'PGE Arena Gdansk', 'CRO', 'ESP'),
(1018, '18 June 2012', 'Stadion Miejski (Poznan)', 'ITA', 'IRL'),
(1019, '11 June 2012', 'Donbass Arena', 'FRA', 'ENG'),
(1020, '11 June 2012', 'Olimpiyskiy National Sports Complex', 'UKR', 'SWE'),
(1021, '15 June 2012', 'Donbass Arena', 'UKR', 'FRA'),
(1022, '15 June 2012', 'Olimpiyskiy National Sports Complex', 'SWE', 'ENG'),
(1023, '19 June 2012', 'Donbass Arena', 'ENG', 'UKR'),
(1024, '19 June 2012', 'Olimpiyskiy National Sports Complex', 'SWE', 'FRA'),
(1025, '21 June 2012', 'National Stadium, Warsaw', 'CZE', 'POR'),
(1026, '22 June 2012', 'PGE Arena Gdansk', 'GER', 'GRE'),
(1027, '23 June 2012', 'Donbass Arena', 'ESP', 'FRA'),
(1028, '24 June 2012', 'Olimpiyskiy National Sports Complex', 'ENG', 'ITA'),
(1029, '27 June 2012', 'Donbass Arena', 'POR', 'ESP'),
(1030, '28 June 2012', 'National Stadium, Warsaw', 'GER', 'ITA'),
(1031, '1 July 2012', 'Olimpiyskiy National Sports Complex', 'ESP', 'ITA');

-- 3. Insertion des buts (goal)
INSERT INTO goal (matchid, teamid, player, gtime) VALUES
(1001, 'POL', 'Robert Lewandowski', 17),
(1001, 'GRE', 'Dimitris Salpingidis', 51),
(1002, 'RUS', 'Alan Dzagoev', 15),
(1002, 'RUS', 'Roman Shirokov', 24),
(1002, 'CZE', 'Václav Pilař', 52),
(1002, 'RUS', 'Alan Dzagoev', 79),
(1002, 'RUS', 'Roman Pavlyuchenko', 82),
(1003, 'CZE', 'Petr Jiráček', 3),
(1003, 'CZE', 'Václav Pilař', 6),
(1003, 'GRE', 'Theofanis Gekas', 53),
(1004, 'RUS', 'Alan Dzagoev', 37),
(1004, 'POL', 'Jakub Błaszczykowski', 57),
(1005, 'CZE', 'Petr Jiráček', 72),
(1006, 'GRE', 'Giorgos Karagounis', 45),
(1007, 'DEN', 'Michael Krohn-Dehli', 24),
(1008, 'GER', 'Mario Gómez', 72),
(1009, 'POR', 'Pepe', 24),
(1009, 'POR', 'Hélder Postiga', 36),
(1009, 'DEN', 'Nicklas Bendtner', 41),
(1009, 'DEN', 'Nicklas Bendtner', 80),
(1009, 'POR', 'Silvestre Varela', 87),
(1010, 'GER', 'Mario Gómez', 24),
(1010, 'GER', 'Mario Gómez', 38),
(1010, 'NED', 'Robin van Persie', 73),
(1011, 'NED', 'Rafael van der Vaart', 11),
(1011, 'POR', 'Cristiano Ronaldo', 28),
(1011, 'POR', 'Cristiano Ronaldo', 74),
(1012, 'GER', 'Lukas Podolski', 19),
(1012, 'DEN', 'Michael Krohn-Dehli', 24),
(1012, 'GER', 'Lars Bender', 80),
(1013, 'ITA', 'Antonio Di Natale', 61),
(1013, 'ESP', 'Cesc Fàbregas', 64),
(1014, 'CRO', 'Mario Mandžukić', 3),
(1014, 'IRL', 'Sean St Ledger', 19),
(1014, 'CRO', 'Nikica Jelavić', 43),
(1014, 'CRO', 'Mario Mandžukić', 49),
(1015, 'ITA', 'Andrea Pirlo', 39),
(1015, 'CRO', 'Mario Mandžukić', 72),
(1016, 'ESP', 'Fernando Torres', 4),
(1016, 'ESP', 'David Silva', 49),
(1016, 'ESP', 'Fernando Torres', 70),
(1016, 'ESP', 'Cesc Fàbregas', 83),
(1017, 'ESP', 'Jesús Navas', 88),
(1018, 'ITA', 'Antonio Cassano', 35),
(1018, 'ITA', 'Mario Balotelli', 90),
(1019, 'ENG', 'Joleon Lescott', 30),
(1019, 'FRA', 'Samir Nasri', 39),
(1020, 'SWE', 'Zlatan Ibrahimović', 52),
(1020, 'UKR', 'Andriy Shevchenko', 55),
(1020, 'UKR', 'Andriy Shevchenko', 62),
(1021, 'FRA', 'Jérémy Ménez', 53),
(1021, 'FRA', 'Yohan Cabaye', 56),
(1022, 'ENG', 'Andy Carroll', 23),
(1022, 'SWE', 'Glen Johnson (o.g.)', 49),
(1022, 'SWE', 'Olof Mellberg', 59),
(1022, 'ENG', 'Theo Walcott', 64),
(1022, 'ENG', 'Danny Welbeck', 78),
(1023, 'ENG', 'Wayne Rooney', 48),
(1024, 'SWE', 'Zlatan Ibrahimović', 54),
(1024, 'SWE', 'Sebastian Larsson', 90),
(1025, 'POR', 'Cristiano Ronaldo', 79),
(1026, 'GER', 'Philipp Lahm', 39),
(1026, 'GRE', 'Georgios Samaras', 55),
(1026, 'GER', 'Sami Khedira', 61),
(1026, 'GER', 'Miroslav Klose', 68),
(1026, 'GER', 'Marco Reus', 74),
(1026, 'GRE', 'Dimitris Salpingidis', 89),
(1027, 'ESP', 'Xabi Alonso', 19),
(1027, 'ESP', 'Xabi Alonso', 90),
(1030, 'ITA', 'Mario Balotelli', 20),
(1030, 'ITA', 'Mario Balotelli', 36),
(1030, 'GER', 'Mesut Özil', 90),
(1031, 'ESP', 'David Silva', 14),
(1031, 'ESP', 'Jordi Alba', 41),
(1031, 'ESP', 'Fernando Torres', 84),
(1031, 'ESP', 'Juan Mata', 88);

SELECT matchid, player FROM goal WHERE teamid= 'GER';

-- 3 Afficher colonnes id , stadium, team1, team2 pour le match id 1012 :
SELECT id, stadium, team1, team2 FROM game WHERE id = 1012

-- 4 requete permet de joindre la table game et la table goal sur la colonne id matchid.
--Modifier pour afficher player, teamid, stadium et mdate de chq but allemand

SELECT player, teamid, stadium, mdate FROM goal JOIN game ON (matchid=id) WHERE teamid = 'GER';

--5 créer une requete affichant team1, team2 et player pour chaque but marqué par joueur appelé Mario

SELECT team1, team2, player FROM game JOIN goal ON (game.id= goal.matchid) WHERE player LIKE '%Mario%';

--6 requete pour joindre table goal et eteam sur les clés id-teamid
SELECT * FROM goal JOIN eteam ON (goal.teamid = eteam.id)

--7 requete afficher player,teamid,coach, gtim pour tous les buts marqués dans les 10 premieres minutes des matchs:
SELECT player, teamid, coach, gtime FROM goal JOIN eteam ON (goal.teamid = eteam.id) WHERE gtime <=10;

-- 8 Requete pour afficher dates des matchs nom équipe dont Fernando Santos était le coach:
SELECT mdate, teamname, coach FROM game JOIN eteam ON (game.team1 = eteam.id) WHERE coach ='Fernando Santos'

-- 9 Afficher liste des joueurs par chaque but marqué lors d un match dont le stade est "National stadium, Warsaw"
SELECT player FROM game JOIN goal ON( goal.matchid = game.id) WHERE stadium ='National Stadium, Warsaw'

-- 10 Afficher nombre total de buts arqués pour chq équiple de la table goal
SELECT teamid, COUNT(*) AS TT_but FROM goal GROUP BY teamid;

--11 Afficher stades et nb de but marqués pr chaque équipe de la table goal:
SELECT COUNT(*), stadium AS TT_par_equipe FROM goal JOIN game ON (goal.matchid= game.id) GROUP BY stadium;

--12 chq match où l equipe de france a marqué, requete pour afficher id du match, date , nb de but marqué par FR :
SELECT COUNT(*), id, mdate FROM goal JOIN game ON (goal.matchid = game.id) WHERE teamid ='FRA' GROUP BY id, mdate

-- JOB 8
-- Créer la base de données SOMECOMPAGNY :
-- 1. Création de Departments (attention à l'orthographe sans le "e" : Departments)
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50),
    department_head INT,
    location VARCHAR(50)
);

-- 2. Création de Employees
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    birthdate DATE,
    position VARCHAR(100),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

-- 3. Ajout de la clé étrangère du chef de département
ALTER TABLE Departments
ADD FOREIGN KEY (department_head) REFERENCES Employees(employee_id);

-- 4. Insérer employés entre 6 et 9
-- 1. D'abord les départements (sans chef au départ pour éviter l'erreur de clé étrangère)
INSERT INTO Departments (department_id, department_name, department_head, location) VALUES
(1, 'IT', NULL, 'Paris'),
(2, 'Management', NULL, 'Lyon'),
(3, 'Human Resources', NULL, 'Marseille'),
(4, 'Marketing', NULL, 'Bordeaux');

-- 2. Ensuite les 12 employés (avec guillemets sur les dates et les postes)
INSERT INTO Employees (employee_id, first_name, last_name, birthdate, position, department_id) VALUES
(1, 'John', 'Doe', '1990-05-15', 'Software Engineer', 1),
(2, 'Jane', 'Smith', '1985-08-20', 'Project Manager', 2),
(3, 'Mike', 'Johnson', '1992-03-10', 'Data Analyst', 1),
(4, 'Emily', 'Davis', '1988-11-25', 'HR Specialist', 3),
(5, 'David', 'Wilson', '1982-07-14', 'IT Director', 1),
(6, 'Sarah', 'Brown', '1995-01-30', 'Marketing Coordinator', 4),
(7, 'Chris', 'Taylor', '1991-09-12', 'DevOps Engineer', 1),
(8, 'Laura', 'Martinez', '1987-04-18', 'HR Manager', 3),
(9, 'Daniel', 'Anderson', '1993-12-05', 'Product Owner', 2),
(10, 'Emma', 'Thomas', '1996-06-22', 'Content Strategist', 4),
(11, 'Lucas', 'White', '1984-10-09', 'Marketing Director', 4),
(12, 'Chloe', 'Harris', '1994-02-28', 'Junior Developer', 1);

-- 3. Enfin, on assigne les chefs de département (department_head)
UPDATE Departments SET department_head = 5 WHERE department_id = 1;
UPDATE Departments SET department_head = 2 WHERE department_id = 2;
UPDATE Departments SET department_head = 8 WHERE department_id = 3;
UPDATE Departments SET department_head = 11 WHERE department_id = 4;

--5 Recuperez le nom et poste de tous les employees:
SELECT last_name, position FROM `Employees`

-- 6 Mettre à jour le poste d un employé :
UPDATE `Employees` SET position = 'Data Analyst' WHERE employee_id = 2;

-- 7 Supprimer un employee de la table employee:
DELETE FROM `Employees` WHERE employee_id =2;
SELECT * FROM Employees;

-- 8 Afficher nom, departement, bureau de chq employees
SELECT last_name, department_name, location FROM Employees JOIN Departments ON (Employees.department_id= Departments.department_id);

-- 9 Afficher à l aide d un filtre les membre de l equipe IT puis, management, RH :
SELECT first_name, last_name, department_name FROM Employees JOIN Departments ON (Employees.department_id = Departments.department_id) WHERE department_name IN ('IT', 'Management', 'Human Resources')
ORDER BY FIELD (department_name, 'IT', 'Managment', 'Human Resources')

-- 10 1fficher les departements de SomeCompany dans l ordre alphabetique avec manager pour chq departement:
SELECT Departments.department_name, Employees.first_name, Employees.last_name
FROM Departments
JOIN Employees ON Departments.department_head = Employees.employee_id
ORDER BY Departments.department_name ASC;

-- 11 Ajouter nouveau departement à la table + ajouter employer et mettre à jour
INSERT INTO `Departments`(department_id, department_name, department_head, location)
VALUES (5, 'Marketing', NULL, 'Toulouse');
INSERT INTO `Employees`(employee_id, first_name, last_name, birthdate, position, department_id)
VALUES (13, 'Marion', 'Roy', '1994-08-29', 'Manager en Chef', 5 );

SELECT * FROM `Employees`;

--12 nouvelle table Projet
CREATE TABLE Project (
  project_id INT PRIMARY KEY,
  project_name VARCHAR(50),
  start_date DATE,
  end_date DATE,
  department_id INT,
  FOREIGN KEY(department_id) REFERENCES Departments(department_id))

DELETE FROM Project;

INSERT INTO Project (project_id, project_name, start_date, end_date, department_id)
VALUES
(1, 'CNOTREPROJET', '2018-05-18', '2026-05-18', 5),
(2, 'HIBAPOURUNEVIEMOINSCHER', '2024-12-03', '2025-03-03', 2),
(3, 'ROVENPRESIDENT', '2023-03-03', '2023-03-04', 5);

SELECT * FROM `Project`


--1 Table Country + Table World
