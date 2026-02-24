DROP DATABASE proizvodnja_lijekova;
-- Kreiranje baze podataka
CREATE DATABASE proizvodnja_lijekova;
USE proizvodnja_lijekova;

-- 1. Tablica KATEGORIJA
CREATE TABLE kategorija (
    id_kategorija INT PRIMARY KEY AUTO_INCREMENT,
    naziv VARCHAR(100) NOT NULL,
    opis TEXT
);

-- 2. Tablica LIJEK
CREATE TABLE lijek (
    id_lijek INT PRIMARY KEY AUTO_INCREMENT,
    naziv VARCHAR(100) NOT NULL,
    oblik VARCHAR(50),
    cijena DECIMAL(8,2),
    id_kategorija INT,
    FOREIGN KEY (id_kategorija) REFERENCES kategorija(id_kategorija)
);

-- 3. Tablica DOBAVLJAC
CREATE TABLE dobavljac (
    id_dobavljac INT PRIMARY KEY AUTO_INCREMENT,
    naziv VARCHAR(150) NOT NULL,
    telefon VARCHAR(20),
    email VARCHAR(100)
);

-- 4. Tablica SASTOJAK
CREATE TABLE sastojak (
    id_sastojak INT PRIMARY KEY AUTO_INCREMENT,
    naziv VARCHAR(100) NOT NULL,
    cijena_kg DECIMAL(8,2),
    id_dobavljac INT,
    FOREIGN KEY (id_dobavljac) REFERENCES dobavljac(id_dobavljac)
);

-- 5. Tablica SASTOJAK_LIJEK (veza M:N)
CREATE TABLE sastojak_lijek (
    id_lijek INT,
    id_sastojak INT,
    kolicina_kg DECIMAL(6,3),
    PRIMARY KEY (id_lijek, id_sastojak),
    FOREIGN KEY (id_lijek) REFERENCES lijek(id_lijek),
    FOREIGN KEY (id_sastojak) REFERENCES sastojak(id_sastojak)
);

-- 6. Tablica ZAPOSLENIK
CREATE TABLE zaposlenik (
    id_zaposlenik INT PRIMARY KEY AUTO_INCREMENT,
    ime VARCHAR(50) NOT NULL,
    prezime VARCHAR(50) NOT NULL,
    pozicija VARCHAR(100),
    placa DECIMAL(8,2)
);

-- 7. Tablica PROIZVODNJA
CREATE TABLE proizvodnja (
    id_proizvodnja INT PRIMARY KEY AUTO_INCREMENT,
    broj_serije VARCHAR(50) NOT NULL UNIQUE,
    datum DATE NOT NULL,
    kolicina INT NOT NULL,
    status ENUM('u_tijeku', 'gotovo', 'odobreno', 'odbaceno') DEFAULT 'u_tijeku',
    id_lijek INT,
    id_zaposlenik INT,
    FOREIGN KEY (id_lijek) REFERENCES lijek(id_lijek),
    FOREIGN KEY (id_zaposlenik) REFERENCES zaposlenik(id_zaposlenik)
);

-- 8. Tablica KONTROLA
CREATE TABLE kontrola (
    id_kontrola INT PRIMARY KEY AUTO_INCREMENT,
    datum DATE NOT NULL,
    rezultat ENUM('prosao', 'pao', 'u_tijeku') DEFAULT 'u_tijeku',
    id_proizvodnja INT,
    id_zaposlenik INT,
    FOREIGN KEY (id_proizvodnja) REFERENCES proizvodnja(id_proizvodnja),
    FOREIGN KEY (id_zaposlenik) REFERENCES zaposlenik(id_zaposlenik)
);

-- 9. Tablica LOKACIJA
CREATE TABLE lokacija (
    id_lokacija INT PRIMARY KEY AUTO_INCREMENT,
    grad VARCHAR(100) NOT NULL,
    adresa VARCHAR(200)
);

-- 10. Tablica SKLADISTE
CREATE TABLE skladiste (
    id_skladiste INT PRIMARY KEY AUTO_INCREMENT,
    naziv VARCHAR(100) NOT NULL,
    kolicina INT NOT NULL,
    datum_uskladistenja DATE NOT NULL,
    id_proizvodnja INT,
    id_lokacija INT,
    FOREIGN KEY (id_proizvodnja) REFERENCES proizvodnja(id_proizvodnja),
    FOREIGN KEY (id_lokacija) REFERENCES lokacija(id_lokacija)
);

-- 3. Popunjavanje tablica s podacima (10 zapisa)
-- Popunjavanje tablica
INSERT INTO kategorija (naziv, opis) VALUES
('Analgetici', 'Lijekovi protiv boli'),
('Antibiotici', 'Lijekovi protiv bakterija'),
('Vitamini', 'Vitaminski dodaci'),
('Antihistaminici', 'Lijekovi protiv alergija'),
('Probiotici', 'Dobre bakterije'),
('Antipiretici', 'Lijekovi protiv temperature'),
('Sedativi', 'Lijekovi za smirenje'),
('Imunostimulansi', 'Pojačavaju imunitet'),
('Diuretici', 'Potiču mokrenje'),
('Ekspektoransi', 'Olakšavaju iskašljavanje');

INSERT INTO dobavljac (naziv, telefon, email) VALUES
('Pharma Supply d.o.o.', '+385-1-234-5678', 'info@pharmasupply.hr'),
('Chemical Croatia', '+385-21-345-678', 'sales@chemcro.hr'),
('Bio Ingredients', '+385-51-456-789', 'contact@bioingredients.hr'),
('Med Import', '+385-31-567-890', 'orders@medimport.hr'),
('Quality Chemicals', '+385-42-678-901', 'info@qualchem.hr'),
('Adriatic Pharma', '+385-52-789-012', 'supply@adriaticpharma.hr'),
('Croatian Med', '+385-23-890-123', 'sales@croatianmed.hr'),
('Euro Chemicals', '+385-22-901-234', 'info@eurochemicals.hr'),
('Med Solutions', '+385-47-012-345', 'contact@medsolutions.hr'),
('Pharma Distribution', '+385-35-123-456', 'orders@pharmadist.hr');

INSERT INTO sastojak (naziv, cijena_kg, id_dobavljac) VALUES
('Paracetamol', 45.00, 1),
('Amoksicilin', 180.00, 2),
('Vitamin C', 25.00, 3),
('Cetirizin', 220.00, 4),
('Laktobacil', 150.00, 5),
('Ibuprofen', 35.00, 6),
('Diazepam', 450.00, 7),
('Ehinacea', 80.00, 8),
('Furosemid', 120.00, 9),
('Bromheksin', 95.00, 10);

INSERT INTO lijek (naziv, oblik, cijena, id_kategorija) VALUES
('Paracetamol 500mg', 'tableta', 0.25, 1),
('Amoksicilin 875mg', 'kapsula', 1.20, 2),
('Vitamin C 1000mg', 'tableta', 0.45, 3),
('Cetirizin 10mg', 'tableta', 0.35, 4),
('Probiotik kapsule', 'kapsula', 2.50, 5),
('Ibuprofen 400mg', 'tableta', 0.30, 1),
('Diazepam 5mg', 'tableta', 0.65, 7),
('Ehinacea sirup', 'sirup', 3.20, 8),
('Furosemid 40mg', 'tableta', 0.85, 9),
('Bromheksin sirup', 'sirup', 2.80, 10);

INSERT INTO sastojak_lijek (id_lijek, id_sastojak, kolicina_kg) VALUES
(1, 1, 0.500),
(2, 2, 0.875),
(3, 3, 1.000),
(4, 4, 0.010),
(5, 5, 0.250),
(6, 6, 0.400),
(7, 7, 0.005),
(8, 8, 0.100),
(9, 9, 0.040),
(10, 10, 0.050);

INSERT INTO zaposlenik (ime, prezime, pozicija, placa) VALUES
('Marko', 'Marković', 'Voditelj proizvodnje', 8000.00),
('Ana', 'Anić', 'Farmaceut', 7000.00),
('Petar', 'Petrović', 'Kontrolor kvalitete', 6000.00),
('Maja', 'Majić', 'Kemijski tehničar', 5500.00),
('Tomislav', 'Tomić', 'Laborant', 5000.00),
('Ivana', 'Ivanović', 'Kontrolor kvalitete', 6000.00),
('Josip', 'Josipović', 'Proizvodni radnik', 4500.00),
('Marija', 'Marić', 'Proizvodni radnik', 4500.00),
('Stjepan', 'Stjepanović', 'Skladištar', 4200.00),
('Katarina', 'Katić', 'Voditelj skladišta', 6500.00);

INSERT INTO proizvodnja (broj_serije, datum, kolicina, status, id_lijek, id_zaposlenik) VALUES
('PAR2024001', '2024-01-15', 50000, 'odobreno', 1, 1),
('AMX2024001', '2024-01-20', 25000, 'odobreno', 2, 1),
('VIT2024001', '2024-02-10', 30000, 'odobreno', 3, 2),
('CET2024001', '2024-02-15', 20000, 'u_tijeku', 4, 1),
('PRO2024001', '2024-03-01', 15000, 'gotovo', 5, 2),
('IBU2024001', '2024-03-05', 35000, 'odobreno', 6, 1),
('DIA2024001', '2024-03-10', 10000, 'gotovo', 7, 2),
('EHI2024001', '2024-03-15', 8000, 'odobreno', 8, 1),
('FUR2024001', '2024-03-20', 12000, 'gotovo', 9, 2),
('BRO2024001', '2024-03-25', 6000, 'u_tijeku', 10, 1);

INSERT INTO kontrola (datum, rezultat, id_proizvodnja, id_zaposlenik) VALUES
('2024-01-16', 'prosao', 1, 3),
('2024-01-21', 'prosao', 2, 3),
('2024-02-11', 'prosao', 3, 6),
('2024-02-16', 'u_tijeku', 4, 3),
('2024-03-02', 'prosao', 5, 6),
('2024-03-06', 'prosao', 6, 3),
('2024-03-11', 'prosao', 7, 6),
('2024-03-16', 'prosao', 8, 3),
('2024-03-21', 'prosao', 9, 6),
('2024-03-26', 'u_tijeku', 10, 3);

INSERT INTO lokacija (grad, adresa) VALUES
('Zagreb', 'Ilica 10'),
('Split', 'Riva 5'),
('Rijeka', 'Korzo 15'),
('Osijek', 'Europska 20'),
('Varaždin', 'Kralja Tomislava 3'),
('Pula', 'Forum 8'),
('Zadar', 'Kalelarga 12'),
('Šibenik', 'Kralja Zvonimira 7'),
('Karlovac', 'Banija 25'),
('Slavonski Brod', 'Ante Starčevića 18');

INSERT INTO skladiste (naziv, kolicina, datum_uskladistenja, id_proizvodnja, id_lokacija) VALUES
('Glavno skladište Zagreb', 48000, '2024-01-17', 1, 1),
('Skladište Split', 24000, '2024-01-22', 2, 2),
('Skladište vitamina', 29000, '2024-02-12', 3, 1),
('Skladište Rijeka', 34000, '2024-03-07', 6, 3),
('Skladište sirupa', 7500, '2024-03-17', 8, 1),
('Skladište tableta', 11500, '2024-03-22', 9, 4),
('Rezervno skladište', 14500, '2024-03-03', 5, 2),
('Skladište kapsula', 9800, '2024-03-12', 7, 1),
('Ekspedicija Zagreb', 5800, '2024-03-27', 10, 1),
('Skladište Varaždin', 15000, '2024-02-20', 4, 5);

-- 4. Indeksi
-- Kreiranje indeksa
CREATE INDEX idx_proizvodnja_datum ON proizvodnja(datum);
CREATE INDEX idx_lijek_kategorija ON lijek(id_kategorija);

-- 5. Pogledi (Views)
-- Pogled 1: Pregled proizvodnje
CREATE VIEW v_pregled_proizvodnje AS
SELECT 
    p.broj_serije,
    l.naziv AS naziv_lijeka,
    p.datum,
    p.kolicina,
    p.status,
    CONCAT(z.ime, ' ', z.prezime) AS voditelj
FROM proizvodnja p
JOIN lijek l ON p.id_lijek = l.id_lijek
JOIN zaposlenik z ON p.id_zaposlenik = z.id_zaposlenik;

-- Pogled 2: Stanje skladišta
CREATE VIEW v_stanje_skladista AS
SELECT 
    s.naziv AS skladiste,
    l.naziv AS lijek,
    s.kolicina,
    s.datum_uskladistenja,
    lok.grad
FROM skladiste s
JOIN proizvodnja p ON s.id_proizvodnja = p.id_proizvodnja
JOIN lijek l ON p.id_lijek = l.id_lijek
JOIN lokacija lok ON s.id_lokacija = lok.id_lokacija;

-- Pogled 3: Kontrola kvalitete
CREATE VIEW v_kontrola_kvalitete AS
SELECT 
    l.naziv AS lijek,
    p.broj_serije,
    k.datum,
    k.rezultat,
    CONCAT(z.ime, ' ', z.prezime) AS kontrolor
FROM kontrola k
JOIN proizvodnja p ON k.id_proizvodnja = p.id_proizvodnja
JOIN lijek l ON p.id_lijek = l.id_lijek
JOIN zaposlenik z ON k.id_zaposlenik = z.id_zaposlenik;

-- 6. Procedure
DELIMITER //

-- Procedura 1: Dodaj novu proizvodnju
CREATE PROCEDURE dodaj_proizvodnju(
    IN p_broj_serije VARCHAR(50),
    IN p_datum DATE,
    IN p_kolicina INT,
    IN p_id_lijek INT,
    IN p_id_zaposlenik INT
)
BEGIN
    INSERT INTO proizvodnja (broj_serije, datum, kolicina, id_lijek, id_zaposlenik)
    VALUES (p_broj_serije, p_datum, p_kolicina, p_id_lijek, p_id_zaposlenik);
END //

-- Procedura 2: Promijeni status proizvodnje
CREATE PROCEDURE promijeni_status(
    IN p_id_proizvodnja INT,
    IN p_novi_status ENUM('u_tijeku', 'gotovo', 'odobreno', 'odbaceno')
)
BEGIN
    UPDATE proizvodnja 
    SET status = p_novi_status 
    WHERE id_proizvodnja = p_id_proizvodnja;
END //

-- Procedura 3: Izračunaj troškove proizvodnje
CREATE PROCEDURE izracunaj_trosak(
    IN p_id_proizvodnja INT,
    OUT p_ukupni_trosak DECIMAL(10,2)
)
BEGIN
    SELECT 
        SUM(sl.kolicina_kg * s.cijena_kg * p.kolicina)
    INTO p_ukupni_trosak
    FROM proizvodnja p
    JOIN sastojak_lijek sl ON p.id_lijek = sl.id_lijek
    JOIN sastojak s ON sl.id_sastojak = s.id_sastojak
    WHERE p.id_proizvodnja = p_id_proizvodnja;
END //

DELIMITER ;

-- 7. Okidači (Triggers)
DELIMITER //

-- Okidač 1: Automatska kontrola kvalitete kada je proizvod gotov
CREATE TRIGGER tr_kontrola_kvalitete
    AFTER UPDATE ON proizvodnja
    FOR EACH ROW
BEGIN
    IF NEW.status = 'gotovo' AND OLD.status != 'gotovo' THEN
        INSERT INTO kontrola (datum, rezultat, id_proizvodnja, id_zaposlenik)
        VALUES (CURDATE(), 'u_tijeku', NEW.id_proizvodnja, 3);
    END IF;
END //

-- Okidač 2: Provjeri količinu prije skladištenja
CREATE TRIGGER tr_provjeri_kolicinu
    BEFORE INSERT ON skladiste
    FOR EACH ROW
BEGIN
    DECLARE v_proizvedena_kolicina INT;
    SELECT kolicina INTO v_proizvedena_kolicina
    FROM proizvodnja WHERE id_proizvodnja = NEW.id_proizvodnja;
    
    IF NEW.kolicina > v_proizvedena_kolicina THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Količina za skladištenje ne može biti veća od proizvedene';
    END IF;
END //

-- Okidač 3: Automatsko ažuriranje plaće
CREATE TRIGGER tr_azuriraj_placu
    BEFORE UPDATE ON zaposlenik
    FOR EACH ROW
BEGIN
    IF NEW.pozicija = 'Voditelj proizvodnje' AND NEW.placa < 7000 THEN
        SET NEW.placa = 7000;
    END IF;
END //

DELIMITER ;

-- 8. Pet složenih upita
-- Upit 1: Proizvodi s najvećim troškovima proizvodnje
SELECT 
    l.naziv AS lijek,
    k.naziv AS kategorija,
    COUNT(p.id_proizvodnja) AS broj_serija,
    SUM(p.kolicina) AS ukupna_kolicina,
    SUM(sl.kolicina_kg * s.cijena_kg * p.kolicina) AS ukupni_trosak,
    AVG(sl.kolicina_kg * s.cijena_kg * p.kolicina) AS prosjecni_trosak
FROM lijek l
JOIN kategorija k ON l.id_kategorija = k.id_kategorija
JOIN proizvodnja p ON l.id_lijek = p.id_lijek
JOIN sastojak_lijek sl ON l.id_lijek = sl.id_lijek
JOIN sastojak s ON sl.id_sastojak = s.id_sastojak
GROUP BY l.id_lijek
ORDER BY ukupni_trosak DESC;

-- Upit 2: Analiza produktivnosti zaposlenika
SELECT 
    CONCAT(z.ime, ' ', z.prezime) AS zaposlenik,
    z.pozicija,
    z.placa,
    COUNT(p.id_proizvodnja) AS broj_proizvodnji,
    SUM(p.kolicina) AS ukupna_proizvodnja,
    COUNT(ko.id_kontrola) AS broj_kontrola,
    SUM(CASE WHEN ko.rezultat = 'prosao' THEN 1 ELSE 0 END) AS uspjesne_kontrole
FROM zaposlenik z
LEFT JOIN proizvodnja p ON z.id_zaposlenik = p.id_zaposlenik
LEFT JOIN kontrola ko ON z.id_zaposlenik = ko.id_zaposlenik
GROUP BY z.id_zaposlenik
ORDER BY ukupna_proizvodnja DESC;

-- Upit 3: Stanje skladišta po lokacijama
SELECT 
    lok.grad,
    COUNT(s.id_skladiste) AS broj_skladista,
    SUM(s.kolicina) AS ukupna_kolicina,
    AVG(s.kolicina) AS prosjecna_kolicina,
    MIN(s.datum_uskladistenja) AS najstariji_datum,
    MAX(s.datum_uskladistenja) AS najnoviji_datum
FROM lokacija lok
JOIN skladiste s ON lok.id_lokacija = s.id_lokacija
GROUP BY lok.id_lokacija
ORDER BY ukupna_kolicina DESC;

-- Upit 4: Analiza dobavljača prema vrijednosti
SELECT 
    d.naziv AS dobavljac,
    d.telefon,
    COUNT(DISTINCT s.id_sastojak) AS broj_sastojaka,
    AVG(s.cijena_kg) AS prosjecna_cijena,
    SUM(sl.kolicina_kg * s.cijena_kg * p.kolicina) AS ukupna_vrijednost,
    COUNT(DISTINCT l.id_lijek) AS broj_lijekova
FROM dobavljac d
JOIN sastojak s ON d.id_dobavljac = s.id_dobavljac
JOIN sastojak_lijek sl ON s.id_sastojak = sl.id_sastojak
JOIN lijek l ON sl.id_lijek = l.id_lijek
JOIN proizvodnja p ON l.id_lijek = p.id_lijek
GROUP BY d.id_dobavljac
ORDER BY ukupna_vrijednost DESC;

-- Upit 5: Mjesečni izvještaj proizvodnje
SELECT 
    MONTH(p.datum) AS mjesec,
    YEAR(p.datum) AS godina,
    COUNT(*) AS broj_serija,
    SUM(p.kolicina) AS ukupna_kolicina,
    COUNT(CASE WHEN p.status = 'odobreno' THEN 1 END) AS odobrene_serije,
    ROUND(COUNT(CASE WHEN p.status = 'odobreno' THEN 1 END) * 100.0 / COUNT(*), 2) AS postotak_uspjeha
FROM proizvodnja p
GROUP BY YEAR(p.datum), MONTH(p.datum)
ORDER BY godina DESC, mjesec DESC;

-- 9. Implementacija obrade podataka - Izračun troška skladištenja
DELIMITER //

-- Funkcija za izračun troška skladištenja
CREATE FUNCTION izracunaj_trosak_skladistenja(
    p_kolicina INT,
    p_dana_skladistenja INT
) RETURNS DECIMAL(10,2)
READS SQL DATA
DETERMINISTIC
BEGIN
    DECLARE v_trosak_po_danu DECIMAL(6,2) DEFAULT 0.50;
    DECLARE v_ukupni_trosak DECIMAL(10,2);
    
    SET v_ukupni_trosak = p_kolicina * v_trosak_po_danu * p_dana_skladistenja / 1000;
    
    RETURN v_ukupni_trosak;
END //

-- Procedura za izvještaj troškova skladištenja
CREATE PROCEDURE izvjestaj_trosak_skladistenja()
BEGIN
    SELECT 
        s.naziv AS skladiste,
        l.naziv AS lijek,
        s.kolicina,
        s.datum_uskladistenja,
        DATEDIFF(CURDATE(), s.datum_uskladistenja) AS dana_skladistenja,
        izracunaj_trosak_skladistenja(
            s.kolicina, 
            DATEDIFF(CURDATE(), s.datum_uskladistenja)
        ) AS trosak_skladistenja,
        lok.grad
    FROM skladiste s
    JOIN proizvodnja p ON s.id_proizvodnja = p.id_proizvodnja
    JOIN lijek l ON p.id_lijek = l.id_lijek
    JOIN lokacija lok ON s.id_lokacija = lok.id_lokacija
    ORDER BY trosak_skladistenja DESC;
END //

DELIMITER ;

-- 11. TRANSAKCIJE
DELIMITER //

-- Transakcija 1: Kompletan proizvodni proces
CREATE PROCEDURE transakcija_proizvodni_proces(
    IN p_broj_serije VARCHAR(50),
    IN p_datum DATE,
    IN p_kolicina INT,
    IN p_id_lijek INT,
    IN p_id_zaposlenik INT,
    IN p_naziv_skladista VARCHAR(100),
    IN p_id_lokacija INT
)
BEGIN
    DECLARE v_id_proizvodnja INT;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Greška - transakcija poništena' AS status;
    END;
    
    START TRANSACTION;
    
    -- Korak 1: Dodaj proizvodnju
    INSERT INTO proizvodnja (broj_serije, datum, kolicina, id_lijek, id_zaposlenik)
    VALUES (p_broj_serije, p_datum, p_kolicina, p_id_lijek, p_id_zaposlenik);
    
    SET v_id_proizvodnja = LAST_INSERT_ID();
    
    -- Korak 2: Postavi status na 'gotovo'
    UPDATE proizvodnja SET status = 'gotovo' WHERE id_proizvodnja = v_id_proizvodnja;
    
    -- Korak 3: Dodaj proizvod u skladište
    INSERT INTO skladiste (naziv, kolicina, datum_uskladistenja, id_proizvodnja, id_lokacija)
    VALUES (p_naziv_skladista, p_kolicina, CURDATE(), v_id_proizvodnja, p_id_lokacija);
    
    COMMIT;
    SELECT 'Uspješno - proizvod uskladišten' AS status;
END //

-- Transakcija 2: Transfer između skladišta
CREATE PROCEDURE transakcija_transfer_skladista(
    IN p_id_proizvodnja INT,
    IN p_kolicina_transfera INT,
    IN p_staro_skladiste INT,
    IN p_novo_skladiste INT
)
BEGIN
    DECLARE v_trenutna_kolicina INT;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Greška - transfer poništen' AS status;
    END;
    
    START TRANSACTION;
    
    -- Provjeri dostupnu količinu
    SELECT kolicina INTO v_trenutna_kolicina 
    FROM skladiste WHERE id_skladiste = p_staro_skladiste;
    
    IF v_trenutna_kolicina < p_kolicina_transfera THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Nedovoljna količina za transfer';
    END IF;
    
    -- Smanji količinu u starom skladištu
    UPDATE skladiste 
    SET kolicina = kolicina - p_kolicina_transfera 
    WHERE id_skladiste = p_staro_skladiste;
    
    -- Povećaj količinu u novom skladištu
    UPDATE skladiste 
    SET kolicina = kolicina + p_kolicina_transfera 
    WHERE id_skladiste = p_novo_skladiste;
    
    COMMIT;
    SELECT 'Uspješno - transfer završen' AS status;
END //

DELIMITER ;

-- 11. Primjeri korištenja
-- Pozivanje procedura
CALL dodaj_proizvodnju('TEST2024001', '2024-04-01', 5000, 1, 1);
CALL promijeni_status(1, 'odobreno');
CALL izracunaj_trosak(1, @trosak);
SELECT @trosak AS ukupni_trosak;
CALL izvjestaj_trosak_skladistenja();

-- Korištenje pogleda
SELECT * FROM v_pregled_proizvodnje;
SELECT * FROM v_stanje_skladista WHERE grad = 'Zagreb';
SELECT * FROM v_kontrola_kvalitete WHERE rezultat = 'prosao';

-- Korištenje transakcija
CALL transakcija_proizvodni_proces('TRX2024001', '2024-04-15', 20000, 1, 1, 'Novo skladište', 1);
CALL transakcija_transfer_skladista(1, 5000, 1, 2);