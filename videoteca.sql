-- Active: 1765350904481@@127.0.0.1@3306@videoteca
-- --------------------------------------------------------

--
-- Creazione DB Videoteca
--
CREATE DATABASE IF NOT EXISTS Videoteca
character set UTF8 collate utf8_bin;

USE Videoteca;

-- --------------------------------------------------------

--
-- Struttura della tabella `Attore`
--

CREATE TABLE `Attore` (
  `ID` int(11) NOT NULL PRIMARY KEY AUTO_INCREMENT,
  `Nome` varchar(255) DEFAULT NULL,
  `Cognome` varchar(255) DEFAULT NULL,
  `IDNazione` int(11)
);

--
-- Dump dei dati per la tabella `Attore`
--

INSERT INTO `Attore` (`ID`, `Nome`, `Cognome`, `IDNazione`) VALUES
(1, 'uma', 'thurman', 1),
(2, 'john', 'travolta', 1),
(3, 'brad', 'pitt', 1),
(4, 'johnny', 'depp', 1),
(5, 'penelope', 'cruz', 2),
(6, 'clint', 'eastwood', 1),
(7, 'leonardo', 'di caprio', 1),
(8, 'sean', 'penn', 1),
(9, 'yorge', 'hirsch', 1);

-- --------------------------------------------------------

--
-- Struttura della tabella `Film`
--

CREATE TABLE `Film` (
  `ID` int(11) NOT NULL PRIMARY KEY AUTO_INCREMENT,
  `Titolo` varchar(255) DEFAULT NULL,
  `Anno` int(11) DEFAULT '0',
  `Durata` int(11) DEFAULT '0',
  `Costo` decimal(19,4) DEFAULT '0.0000',
  `IDRegista` int(11) DEFAULT '0',
  `IDGenere` int(11) DEFAULT '0'
);

--
-- Dump dei dati per la tabella `Film`
--

INSERT INTO `Film` (`ID`, `Titolo`, `Anno`, `Durata`, `Costo`, `IDRegista`, `IDGenere`) VALUES
(2, 'kill bill 1', 2003, 115, '800000.0000', 1, 1),
(3, 'kill bill 2', 2004, 120, '900000.0000', 1, 1),
(4, 'pulp fiction', 1994, 100, '750000.0000', 1, 1),
(5, 'bastardi senza gloria', 2009, 160, '800000.0000', 1, 1),
(6, 'edward mani di forbice', 1990, 100, '500000.0000', 2, 2),
(7, 'pirati dei caraibi:oltre i confini del mare', 2011, 137, '1000000.0000', 3, 1),
(8, 'million dollar baby', 2004, 120, '800000.0000', 4, 2),
(9, 'inception', 2010, 142, '900000.0000', 5, 1),
(10, 'this must be the place', 2011, 118, '750000.0000', 6, 2),
(11, 'into the wild', 2007, 148, '600000.0000', 7, 3);

-- --------------------------------------------------------

--
-- Struttura della tabella `Genere`
--

CREATE TABLE `Genere` (
  `ID` int(11) NOT NULL PRIMARY KEY AUTO_INCREMENT,
  `Descrizione` varchar(255) DEFAULT NULL
);

--
-- Dump dei dati per la tabella `Genere`
--

INSERT INTO `Genere` (`ID`, `Descrizione`) VALUES
(1, 'azione'),
(2, 'drammatico'),
(3, 'avventura');

-- --------------------------------------------------------

--
-- Struttura della tabella `Interpreta`
--

CREATE TABLE `Interpreta` (
  `ID` int(11) NOT NULL PRIMARY KEY AUTO_INCREMENT,
  `IDFilm` int(11) DEFAULT '0',
  `IDAttore` int(11) DEFAULT '0'
);
--
-- Dump dei dati per la tabella `Interpreta`
--

INSERT INTO `Interpreta` (`ID`, `IDFilm`, `IDAttore`) VALUES
(1, 2, 1),
(2, 3, 1),
(3, 4, 2),
(4, 4, 1),
(5, 5, 3),
(6, 6, 4),
(7, 7, 4),
(8, 7, 5),
(9, 8, 6),
(10, 9, 7),
(11, 10, 8),
(12, 11, 9);

-- --------------------------------------------------------

--
-- Struttura della tabella `Nazione`
--

CREATE TABLE `Nazione` (
  `ID` int(11) NOT NULL PRIMARY KEY AUTO_INCREMENT,
  `Nome` varchar(255) DEFAULT NULL
);

--
-- Dump dei dati per la tabella `Nazione`
--

INSERT INTO `Nazione` (`ID`, `Nome`) VALUES
(1, 'stati uniti'),
(2, 'spagna'),
(3, 'italia'),
(4, 'danimarca');

-- --------------------------------------------------------

--
-- Struttura della tabella `Regista`
--

CREATE TABLE `Regista` (
  `ID` int(11) NOT NULL PRIMARY KEY AUTO_INCREMENT,
  `Nome` varchar(255) DEFAULT NULL,
  `Cognome` varchar(255) DEFAULT NULL
);

--
-- Dump dei dati per la tabella `Regista`
--

INSERT INTO `Regista` (`ID`, `Nome`, `Cognome`) VALUES
(1, 'quentin', 'tarantino'),
(2, 'tim', 'burton'),
(3, 'rob', 'marshall'),
(4, 'clint', 'eastwood'),
(5, 'cristopher', 'nolan'),
(6, 'paolo', 'sorrentino'),
(7, 'sean', 'penn');

--
-- Indici per le tabelle scaricate

-- 1. Quali sono i film appartenenti al genere ‘azione’
select f.titolo
from film f, genere g
WHERE g.ID=f.IDGenere
AND g.descrizione='azione';
-- 2. Visualizzare tutti i film realizzati dopo il 2009

-- 3. Elencare tutti i film costati più di 600000
SELECT f.titolo
FROM film f
WHERE f.costo>60000;
-- 4. Visualizzare tutti i film che iniziano con la lettera I
-- 5. Visualizzare tutti gli attori in ordine alfabetico
SELECT a.nome,a.cognome
FROM attore a
order by a.nome,a.cognome;
-- 6. Visualizzare tutte le nazioni di provenienza degli attori. Ciascuna nazione deve essere
-- visualizzata una sola volta
SELECT DISTINCT(n.nome)
FROM nazione n, attore a
WHERE n.ID=a.IDNazione;
-- 7. Quali sono gli attori spagnoli
SELECT a.nome,a.cognome
FROM nazione n, attore a
WHERE n.ID=a.IDNazione
AND n.Nome='spagna';
-- 8. Quali sono i film interpretati da un particolare attore
-- 9. Quanti sono i film prodotti da un regista

-- DIPARTIMENTO DI INFORMATICA IIS BLAISE PASCAL (RE) a.s. 2025_2026
-- 10.Quanti sono i film presenti nel DB
-- 11.Durata media dei film di ogni attore
-- 12.Elenco di tutti i film di un dato genere e anno
-- 13.Per ogni regista gli attori con cui ha lavorato
-- 14.L’attore con maggior numero di presenze
-- 15.L’elenco dei film da quello con durata maggiore a quello con durata minore
-- 16.Tutti i dati di film-registi-attori (escluse le chiavi) ordinati per anno di produzione dal più
-- recente al meno recente
-- 17.Elenco dei film nel cui titolo è contenuta la parola ‘Kill’
-- 18.Visualizzare i dati del film il cui titolo è uguale a quello acquisito
-- 19.Elenco degli interpreti di un film acquisito
-- 20.Elenco dei film dal più recente al più vecchio
-- 21.Visualizzazione del film più recente
-- 22.Elenco degli attori che hanno recitato almeno in un film senza ripetere il nome
-- 23.Numero degli interpreti di un film
-- 24.Per ogni regista visualizzare l’elenco dei film diretti in ordine alfabetico rispetto al cognome
-- e nome e decrescente rispetto all’anno di uscita del film
-- 25.Per ogni film la data di uscita e gli anni che ha.
-- 26.Numero di film interpretati da un attore
-- 27.Visualizzare quali registi hanno diretto più film di Clint Eastwood
-- 28.Nome e cognome degli attori che hanno recitato in un film creato dopo l’anno 2000 e che
-- ha durata minore al valore MEDIO tra tutte le durate
-- 29.Contare il numero di film per ogni genere
-- 30.Calcolare la durata media dei film per ogni regista
-- 31.Visualizzare per ogni nazione il numero di attori provenienti da quella nazione
-- 32.Contare quanti film sono stati prodotti ogni anno
-- 33.Calcolare il costo totale dei film per ogni genere
-- 34.Visualizzare i film con durata superiore alla durata media di tutti i film
-- 35.Elencare gli attori che hanno recitato in almeno un film del genere 'azione'
-- 36.Trovare i film prodotti dallo stesso regista che ha diretto 'Il Padrino' (o un altro film presente
-- nel database)
-- 37.Visualizzare i film con costo maggiore del costo medio dei film
-- 38.Elencare gli attori che hanno recitato in film prodotti dopo il 2010
-- 39.Trovare i registi che hanno diretto film del genere con il maggior numero di film prodotti
-- 40.Visualizzare gli attori della stessa nazione dell'attore con il maggior numero di film