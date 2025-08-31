#1. Stwórz Bazę Pracownicy/Jeżeli ją już masz, zaktualizuj wpisy w tabelach.
CREATE DATABASE PRACOWNICY;

#2. Stwórz Tabelę Pracownicy z pięcioma kolumnami, a także dobierz i ustaw dla każdej CONSTRAINTS:
CREATE table PRACOWNICY(
ID INT PRIMARY KEY auto_increment NOT NULL,
IMIĘ TEXT,
NAZWISKO TEXT,
WIEK INTEGER,
KURS TEXT);

#3. Każdą tabelę uzupełnij danymi z załącznika, lub zaktualizuj.
INSERT INTO PRACOWNICY (IMIĘ,NAZWISKO,WIEK,KURS) VALUES
('Anna', 'NOWAK', 34, 'DS.'),
('Roman', 'KOWALSKI', 42, 'DS.'),
('Tomasz', 'WIŚNIEWSKI', 33, 'DS.'),
('Agata', 'WÓJCIK', 43, 'DS.'),
('Elżbieta', 'KOWALCZYK', 28, 'Java'),
('Przemysław', 'KAMIŃSKI', 34, 'Java'),
('Robert', 'LEWANDOWSKI', 35, 'Java'),
('Radosław', 'ZIELIŃSKI', 38, 'Java'),
('Anna', 'WOŹNIAK', 26, 'Java'),
('Robert', 'SZYMAŃSKI', 34, 'Java'),
('Radosław', 'DĄBROWSKI', 35, 'UX'),
('Robert', 'KOZŁOWSKI', 38, 'UX'),
('Joanna', 'MAZUR', 26, 'UX'),
('Radosław', 'JANKOWSKI', 27, 'UX'),
('Patryk', 'LEWANDOWSKI', 28, 'Tester'),
('Patryk', 'ZIELIŃSKI', 28, 'Tester'),
('Andrzej', 'WOŹNIAK', 31, 'Tester'),
('Andrzej', 'LEWANDOWSKI', 30, 'Tester'),
('Roman', 'ZIELIŃSKI', 39, 'Tester'),
('Ewa', 'WOŹNIAK', 31, 'Tester');

#4. Wyświetl listę pracowników o Imieniu: Anna.
select*
from pracownicy
where imię='Anna';
#5. Wyświetl listę pracowników z brakującą daną w kolumnie Imię.
select*
from pracownicy
where imię is null;
#6. Wyświetl kursy prowadzone przez pracowników w wieku od 30 lat do 40 lat.
select kurs
from pracownicy
where wiek between 30 and 40;
#7. Wyświetl wiek pracowników z ID od 1 do 7.
select wiek
from pracownicy
where id between 1 and 7;
#8. Wyświetl listę pracowników z brakującymi danymi w kolumnie wiek.
select*
from pracownicy
where wiek is null;
#9. Zmień nazwę kolumny „Kurs” na „Szkolenie”.
ALTER TABLE PRACOWNICY CHANGE COLUMN kurs Szkolenie text;