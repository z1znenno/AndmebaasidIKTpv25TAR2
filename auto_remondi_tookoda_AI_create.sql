-- Created by Redgate Data Modeler (https://datamodeler.redgate-platform.com)
-- Last modification date: 2026-10-01 10:08:43.879

use autoTookoda;

-- tables
-- Table: amet
CREATE TABLE amet (
    ametID int  NOT NULL IDENTITY(1, 1),
    nimetus nvarchar(50)  NOT NULL,
    kirjeldus nvarchar(200)  NOT NULL,
    CONSTRAINT amet_pk PRIMARY KEY CLUSTERED (ametID)
);

-- Table: ametimaaratus
CREATE TABLE ametimaaratus (
    ametimaaratusID int  NOT NULL IDENTITY(1, 1),
    tootajaID int  NOT NULL,
    ametID int  NOT NULL,
    alguskuupaev date  NOT NULL,
    loppkuupaev date  NULL,
    CONSTRAINT ametimaaratus_pk PRIMARY KEY CLUSTERED (ametimaaratusID)
);

-- Table: arve
CREATE TABLE arve (
    arveID int  NOT NULL IDENTITY(1, 1),
    remonditooID int  NOT NULL,
    kuupaev date  NOT NULL,
    maksmiseTahtaeg date  NOT NULL,
    staatus nvarchar(20)  NOT NULL,
    summa decimal(10,2)  NOT NULL,
    CONSTRAINT arve_remonditooID_uq UNIQUE (remonditooID),
    CONSTRAINT arve_pk PRIMARY KEY CLUSTERED (arveID)
);

-- Table: auto
CREATE TABLE auto (
    autoID int  NOT NULL IDENTITY(1, 1),
    regnumber nvarchar(10)  NOT NULL,
    vin char(17)  NOT NULL,
    mark nvarchar(50)  NOT NULL,
    mudel nvarchar(50)  NOT NULL,
    valmistamisaasta smallint  NOT NULL,
    CONSTRAINT auto_regnumber_uq UNIQUE (regnumber),
    CONSTRAINT auto_vin_uq UNIQUE (vin),
    CONSTRAINT auto_pk PRIMARY KEY CLUSTERED (autoID)
);

-- Table: kategooria
CREATE TABLE kategooria (
    kategooriaID int  NOT NULL IDENTITY(1, 1),
    nimetus nvarchar(50)  NOT NULL,
    kirjeldus nvarchar(200)  NOT NULL,
    kestvusMin int  NOT NULL,
    toohind decimal(8,2)  NOT NULL,
    CONSTRAINT kategooria_pk PRIMARY KEY CLUSTERED (kategooriaID)
);

-- Table: kliendiauto
CREATE TABLE kliendiauto (
    kliendiautoID int  NOT NULL IDENTITY(1, 1),
    klientID int  NOT NULL,
    autoID int  NOT NULL,
    alguskuupaev date  NOT NULL,
    loppkuupaev date  NULL,
    CONSTRAINT kliendiauto_pk PRIMARY KEY CLUSTERED (kliendiautoID)
);

-- Table: klient
CREATE TABLE klient (
    klientID int  NOT NULL IDENTITY(1, 1),
    kliendiNimi nvarchar(100)  NOT NULL,
    telefon nvarchar(20)  NOT NULL,
    epost nvarchar(100)  NOT NULL,
    CONSTRAINT klient_pk PRIMARY KEY CLUSTERED (klientID)
);

-- Table: ladu
CREATE TABLE ladu (
    laduID int  NOT NULL IDENTITY(1, 1),
    laduNimi nvarchar(100)  NOT NULL,
    aadress nvarchar(150)  NOT NULL,
    CONSTRAINT ladu_pk PRIMARY KEY CLUSTERED (laduID)
);

-- Table: laduVaruosa
CREATE TABLE laduVaruosa (
    laduVaruosaID int  NOT NULL IDENTITY(1, 1),
    varuosaID int  NOT NULL,
    laduID int  NOT NULL,
    kogus int  NOT NULL,
    ladu_laduID int  NOT NULL,
    varuosa_varuosaID int  NOT NULL,
    CONSTRAINT laduVaruosa_varuosaID_laduID_uq UNIQUE (varuosaID, laduID),
    CONSTRAINT laduVaruosa_pk PRIMARY KEY CLUSTERED (laduVaruosaID)
);

-- Table: remonditoo
CREATE TABLE remonditoo (
    remonditooID int  NOT NULL IDENTITY(1, 1),
    kliendiautoID int  NOT NULL,
    kategooriaID int  NOT NULL,
    alguskuupaev date  NOT NULL,
    lopukuupaev date  NULL,
    labisoit int  NOT NULL,
    kirjeldus nvarchar(max)  NOT NULL,
    staatus nvarchar(20)  NOT NULL,
    CONSTRAINT remonditoo_pk PRIMARY KEY CLUSTERED (remonditooID)
);

-- Table: tarne
CREATE TABLE tarne (
    tarneID int  NOT NULL IDENTITY(1, 1),
    tarnijaID int  NOT NULL,
    laduID int  NOT NULL,
    kuupaev date  NOT NULL,
    CONSTRAINT tarne_pk PRIMARY KEY CLUSTERED (tarneID)
);

-- Table: tarneVaruosa
CREATE TABLE tarneVaruosa (
    tarneVaruosaID int  NOT NULL IDENTITY(1, 1),
    tarneID int  NOT NULL,
    varuosaID int  NOT NULL,
    kogus int  NOT NULL,
    ostuhind decimal(8,2)  NOT NULL,
    CONSTRAINT tarneVaruosa_pk PRIMARY KEY CLUSTERED (tarneVaruosaID)
);

-- Table: tarnija
CREATE TABLE tarnija (
    tarnijaID int  NOT NULL IDENTITY(1, 1),
    tarnijaNimi nvarchar(100)  NOT NULL,
    kontakt nvarchar(100)  NOT NULL,
    aadress nvarchar(150)  NOT NULL,
    CONSTRAINT tarnija_pk PRIMARY KEY CLUSTERED (tarnijaID)
);

-- Table: tootaja
CREATE TABLE tootaja (
    tootajaID int  NOT NULL IDENTITY(1, 1),
    tootajaNimi nvarchar(100)  NOT NULL,
    isikukood char(11)  NOT NULL,
    telefon nvarchar(20)  NOT NULL,
    aadress nvarchar(150)  NOT NULL,
    CONSTRAINT tootaja_isikukood_uq UNIQUE (isikukood),
    CONSTRAINT tootaja_pk PRIMARY KEY CLUSTERED (tootajaID)
);

-- Table: tootajaRemondis
CREATE TABLE tootajaRemondis (
    tootajaRemondisID int  NOT NULL IDENTITY(1, 1),
    tootajaID int  NOT NULL,
    remonditooID int  NOT NULL,
    CONSTRAINT tootajaRemondis_tootajaID_remonditooID_uq UNIQUE (tootajaID, remonditooID),
    CONSTRAINT tootajaRemondis_pk PRIMARY KEY CLUSTERED (tootajaRemondisID)
);

-- Table: varuosa
CREATE TABLE varuosa (
    varuosaID int  NOT NULL IDENTITY(1, 1),
    nimetus nvarchar(100)  NOT NULL,
    tootja nvarchar(100)  NOT NULL,
    muugihind decimal(8,2)  NOT NULL,
    CONSTRAINT varuosa_pk PRIMARY KEY CLUSTERED (varuosaID)
);

-- Table: varuosaRemondis
CREATE TABLE varuosaRemondis (
    varuosaRemondisID int  NOT NULL IDENTITY(1, 1),
    remonditooID int  NOT NULL,
    laduVaruosaID int  NOT NULL,
    kogus int  NOT NULL,
    uhikuhind decimal(8,2)  NOT NULL,
    CONSTRAINT varuosaRemondis_pk PRIMARY KEY CLUSTERED (varuosaRemondisID)
);

-- foreign keys
-- Reference: ametimaaratus_amet (table: ametimaaratus)
ALTER TABLE ametimaaratus ADD CONSTRAINT ametimaaratus_amet
    FOREIGN KEY (ametID)
    REFERENCES amet (ametID);

-- Reference: ametimaaratus_tootaja (table: ametimaaratus)
ALTER TABLE ametimaaratus ADD CONSTRAINT ametimaaratus_tootaja
    FOREIGN KEY (tootajaID)
    REFERENCES tootaja (tootajaID);

-- Reference: arve_remonditoo (table: arve)
ALTER TABLE arve ADD CONSTRAINT arve_remonditoo
    FOREIGN KEY (remonditooID)
    REFERENCES remonditoo (remonditooID);

-- Reference: kliendiauto_auto (table: kliendiauto)
ALTER TABLE kliendiauto ADD CONSTRAINT kliendiauto_auto
    FOREIGN KEY (autoID)
    REFERENCES auto (autoID);

-- Reference: kliendiauto_klient (table: kliendiauto)
ALTER TABLE kliendiauto ADD CONSTRAINT kliendiauto_klient
    FOREIGN KEY (klientID)
    REFERENCES klient (klientID);

-- Reference: laduVaruosa_ladu (table: laduVaruosa)
ALTER TABLE laduVaruosa ADD CONSTRAINT laduVaruosa_ladu
    FOREIGN KEY (laduID)
    REFERENCES ladu (laduID);

-- Reference: laduVaruosa_varuosa (table: laduVaruosa)
ALTER TABLE laduVaruosa ADD CONSTRAINT laduVaruosa_varuosa
    FOREIGN KEY (varuosaID)
    REFERENCES varuosa (varuosaID);

-- Reference: remonditoo_kategooria (table: remonditoo)
ALTER TABLE remonditoo ADD CONSTRAINT remonditoo_kategooria
    FOREIGN KEY (kategooriaID)
    REFERENCES kategooria (kategooriaID);

-- Reference: remonditoo_kliendiauto (table: remonditoo)
ALTER TABLE remonditoo ADD CONSTRAINT remonditoo_kliendiauto
    FOREIGN KEY (kliendiautoID)
    REFERENCES kliendiauto (kliendiautoID);

-- Reference: tarneVaruosa_tarne (table: tarneVaruosa)
ALTER TABLE tarneVaruosa ADD CONSTRAINT tarneVaruosa_tarne
    FOREIGN KEY (tarneID)
    REFERENCES tarne (tarneID);

-- Reference: tarneVaruosa_varuosa (table: tarneVaruosa)
ALTER TABLE tarneVaruosa ADD CONSTRAINT tarneVaruosa_varuosa
    FOREIGN KEY (varuosaID)
    REFERENCES varuosa (varuosaID);

-- Reference: tarne_tarnija (table: tarne)
ALTER TABLE tarne ADD CONSTRAINT tarne_tarnija
    FOREIGN KEY (tarnijaID)
    REFERENCES tarnija (tarnijaID);

-- Reference: tootajaRemondis_remonditoo (table: tootajaRemondis)
ALTER TABLE tootajaRemondis ADD CONSTRAINT tootajaRemondis_remonditoo
    FOREIGN KEY (remonditooID)
    REFERENCES remonditoo (remonditooID);

-- Reference: tootajaRemondis_tootaja (table: tootajaRemondis)
ALTER TABLE tootajaRemondis ADD CONSTRAINT tootajaRemondis_tootaja
    FOREIGN KEY (tootajaID)
    REFERENCES tootaja (tootajaID);

-- Reference: varuosaRemondis_laduVaruosa (table: varuosaRemondis)
ALTER TABLE varuosaRemondis ADD CONSTRAINT varuosaRemondis_laduVaruosa
    FOREIGN KEY (laduVaruosaID)
    REFERENCES laduVaruosa (laduVaruosaID);

-- Reference: varuosaRemondis_remonditoo (table: varuosaRemondis)
ALTER TABLE varuosaRemondis ADD CONSTRAINT varuosaRemondis_remonditoo
    FOREIGN KEY (remonditooID)
    REFERENCES remonditoo (remonditooID);

-- End of file.


/* ---------- 1. Ametid ja töötajad ---------- */
 
INSERT INTO dbo.amet (nimetus, kirjeldus) VALUES
(N'Meister',     N'Töökoja juht, jaotab töid töötajate vahel'),
(N'Mehaanik',    N'Autode remont ja hooldus'),
(N'Diagnostik',  N'Arvutidiagnostika ja vigade otsimine'),
(N'Vastuvõtja',  N'Klientide vastuvõtt ja remonditööde registreerimine'),
(N'Laohoidja',   N'Varuosade ladu ja nende arvestus');
 
INSERT INTO dbo.tootaja (tootajaNimi, isikukood, telefon, aadress) VALUES
(N'Peeter Saar',     '38505120123', '+37255501234', N'Tallinn, Tamme 5'),
(N'Marko Kuusk',     '39001150234', '+37255502345', N'Tallinn, Lepa 12'),
(N'Toomas Rebane',   '38207300345', '+37255503456', N'Tartu, Kase 3'),
(N'Anna Põld',       '49203210456', '+37255504567', N'Tallinn, Pärna 8'),
(N'Kristjan Ilves',  '39508180567', '+37255505678', N'Pärnu, Mere 20');
 
-- Ametikohtade ajalugu: Peeter Saar oli mehaanik, 2024. aastast meister
INSERT INTO dbo.ametimaaratus (tootajaID, ametID, alguskuupaev, loppkuupaev) VALUES
(1, 2, '2020-01-01', '2023-12-31'),   -- Peeter: mehaanik (lõppenud)
(1, 1, '2024-01-01', NULL),           -- Peeter: meister (praegune)
(2, 2, '2021-03-15', NULL),           -- Marko: mehaanik
(3, 3, '2022-06-01', NULL),           -- Toomas: diagnostik
(4, 4, '2019-09-01', NULL),           -- Anna: vastuvõtja
(5, 5, '2023-02-01', NULL);           -- Kristjan: laohoidja
 
/* ---------- 2. Kliendid ja autod ---------- */
 
INSERT INTO dbo.klient (kliendiNimi, telefon, epost) VALUES
(N'Mati Tamm',    '+37255512345', 'mati.tamm@mail.ee'),
(N'Liis Kask',    '+37256623456', 'liis.kask@gmail.com'),
(N'Andres Sepp',  '+37253334567', NULL),
(N'Kadri Mägi',   '+37255545678', 'kadri.magi@hot.ee'),
(N'Jaan Org',     NULL,           'jaan.org@firma.ee');
 
-- autoID: 1=123ABC, 2=456DEF, 3=789GHI, 4=321JKL, 5=654MNO, 6=987PQR
-- VIN-koodid on väljamõeldud (uus kohustuslik ja unikaalne veerg)
INSERT INTO dbo.auto (regnumber, vin, mark, mudel, valmistamisaasta) VALUES
('123ABC', 'JTDKN3DU5F0412345', N'Toyota',     N'Corolla', 2015),
('456DEF', 'WVWZZZ1KZCW123456', N'Volkswagen', N'Golf',    2012),
('789GHI', 'WBA8E5C50JA123457', N'BMW',        N'320d',    2018),
('321JKL', 'WF0NXXGCDNAA12345', N'Ford',       N'Focus',   2010),
('654MNO', 'TMBJG7NE5K0123456', N'Skoda',      N'Octavia', 2019),
('987PQR', 'YV1FW8156G1123458', N'Volvo',      N'V60',     2016);
 
-- Kliendil võib olla mitu autot (Mati: 2 autot, Liis: 2 autot); auto võib omanikku vahetada (456DEF)
INSERT INTO dbo.kliendiauto (klientID, autoID, alguskuupaev, loppkuupaev) VALUES
(1, 1, '2018-03-10', NULL),
(2, 2, '2019-06-15', '2023-09-01'),   -- Liis müüs auto maha
(3, 2, '2023-09-01', NULL),           -- uus omanik Andres
(4, 3, '2020-02-20', NULL),
(1, 4, '2021-05-05', NULL),           -- Matil on teine auto
(5, 5, '2022-08-12', NULL),
(2, 6, '2024-01-10', NULL);           -- Liisil uus auto
 
/* ---------- 3. Remonditööde kategooriad ja remonditööd ---------- */
 
-- toohind (uus kohustuslik veerg) on valitud nii, et arvete summad klapiksid:
-- arve = kasutatud varuosad + kategooria töö hind (v.a. arve 5, vt kontrollpäring 4)
INSERT INTO dbo.kategooria (nimetus, kirjeldus, kestvusMin, toohind) VALUES
(N'Õlivahetus',      N'Mootoriõli ja õlifiltri vahetus',        45,  38.00),
(N'Pidurite remont', N'Piduriklotside ja ketaste vahetus',     120, 100.00),
(N'Rehvide vahetus', N'Suve- ja talverehvide vahetus',          60,  40.00),
(N'Mootori remont',  N'Mootori vigade parandamine',            480, 300.00),
(N'Diagnostika',     N'Auto arvutidiagnostika',                 30,  40.00);
 
-- Ühe auto kohta mitu remonditööd (123ABC: töö 1 ja 6)
-- klientID = auto omanik töö kuupäeval (kliendiauto järgi)
-- staatus: töö 4 pooleli (varem tootajaRemondis.status), ülejäänud lõpetatud
-- lopukuupaev = alguskuupaev lõpetatud töödel (arve kuupäev on sama päev)
-- labisoit: auto läbisõit (varem auto.labisoit); töö 1 on 400 km väiksem kui töö 6
INSERT INTO dbo.remonditoo (autoID, klientID, kategooriaID, alguskuupaev, lopukuupaev, labisoit, kirjeldus, staatus) VALUES
(1, 1, 1, '2026-08-05', '2026-08-05', 181600, N'Õli ja õlifiltri vahetus',                     N'lõpetatud'),
(2, 3, 2, '2026-08-12', '2026-08-12', 215000, N'Esimeste piduriklotside ja ketaste vahetus',   N'lõpetatud'),
(3, 4, 3, '2026-08-20', '2026-08-20', 128000, N'Suverehvide vahetus talverehvide vastu',       N'lõpetatud'),
(4, 1, 4, '2026-09-02', NULL,         263000, N'Mootori vibratsiooni remont',                  N'pooleli'),
(5, 5, 5, '2026-09-10', '2026-09-10',  97000, N'Kontrolltuli põleb, diagnostika',              N'lõpetatud'),
(1, 1, 2, '2026-09-18', '2026-09-18', 182000, N'Pidurivedeliku vahetus',                       N'lõpetatud');
 
-- Ühe tööga tegeleb mitu töötajat (töö 2 ja 4); üks töötaja osaleb mitmes töös (Marko)
INSERT INTO dbo.tootajaRemondis (tootajaID, remonditooID) VALUES
(2, 1),
(2, 2),
(1, 2),
(2, 3),
(1, 4),
(2, 4),
(3, 5),
(2, 6);
 
/* ---------- 4. Varuosad, laod, tarnijad ---------- */
 
INSERT INTO dbo.ladu (laduNimi, aadress) VALUES
(N'Pealadu',     N'Tallinn, Tööstuse 10'),
(N'Lisaladu',    N'Tallinn, Kopli 25'),
(N'Tartu ladu',  N'Tartu, Riia 40');
 
INSERT INTO dbo.varuosa (nimetus, tootja, muugihind) VALUES
(N'Õlifilter',          N'MANN',        12),
(N'Mootoriõli 5W-30',   N'Castrol',     35),
(N'Piduriklotsid',      N'Bosch',       48),
(N'Piduriketas',        N'Brembo',      85),
(N'Rehv 205/55 R16',    N'Continental', 95),
(N'Pidurivedelik DOT4', N'ATE',          9);
 
-- Mitu varuosa laos, sama varuosa võib olla mitmes laos (õlifilter, piduriklotsid)
INSERT INTO dbo.laduVaruosa (kogus, varuosaID, laduID) VALUES
(25, 1, 1),
(10, 1, 2),
(40, 2, 1),
(18, 3, 1),
( 6, 4, 2),
(16, 5, 3),
(12, 6, 1),
( 8, 3, 3);
 
-- Millist varuosa millise töö juures ja mitu tükki kasutati (õli kasutati töödel 1 ja 4)
-- uhikuhind (uus kohustuslik veerg) = varuosa muugihind kasutamise hetkel
INSERT INTO dbo.varuosaRemondis (remonditooID, laduVaruosaID, kogus, uhikuhind) VALUES
(1, 1, 1, 12),   -- töö 1: õlifilter
(1, 3, 4, 35),   -- töö 1: õli
(2, 4, 1, 48),   -- töö 2: piduriklotsid
(2, 5, 2, 85),   -- töö 2: piduriketas
(3, 6, 4, 95),   -- töö 3: rehvid
(4, 2, 1, 12),   -- töö 4: õlifilter
(4, 3, 5, 35),   -- töö 4: õli
(6, 7, 2,  9);   -- töö 6: pidurivedelik
 
INSERT INTO dbo.tarnija (tarnijaNimi, kontakt, aadress) VALUES
(N'AutoOsad OÜ',    'info@autoosad.ee',    N'Tallinn, Peterburi tee 90'),
(N'Baltic Parts AS','+3726001234',         N'Tallinn, Mäepealse 3'),
(N'Rehviäri OÜ',    'rehvid@rehviari.ee',  N'Tartu, Ringtee 12'),
(N'Bosch Eesti',    'myyk@bosch.ee',       N'Tallinn, Pärnu mnt 139'),
(N'Õlimaailm OÜ',   '+3725005678',         N'Narva, Kreenholmi 4');
 
-- Uus tabel tarne: üks tarne iga tarnija kohta (tarneID = tarnijaID).
-- Vastuvõtuladu ja kuupäevad on lisatud (algandmetes neid ei olnud).
INSERT INTO dbo.tarne (tarnijaID, laduID, kuupaev) VALUES
(1, 1, '2026-07-03'),   -- AutoOsad OÜ     -> Pealadu
(2, 1, '2026-07-10'),   -- Baltic Parts AS -> Pealadu
(3, 3, '2026-07-15'),   -- Rehviäri OÜ     -> Tartu ladu
(4, 2, '2026-07-22'),   -- Bosch Eesti     -> Lisaladu
(5, 1, '2026-07-29');   -- Õlimaailm OÜ    -> Pealadu
 
-- Üks tarnija pakub mitut varuosa, sama varuosa on saadaval mitme tarnija juures (eri hinnaga)
-- ostuhind on algandmetest; kogus on lisatud (uus kohustuslik veerg)
INSERT INTO dbo.tarneVaruosa (tarneID, varuosaID, kogus, ostuhind) VALUES
(1, 1, 20,  8),   -- AutoOsad: õlifilter
(1, 2, 30, 28),   -- AutoOsad: õli
(1, 3, 15, 35),   -- AutoOsad: piduriklotsid
(2, 1, 15,  9),   -- Baltic Parts: õlifilter
(2, 4,  6, 60),   -- Baltic Parts: piduriketas
(2, 5,  8, 72),   -- Baltic Parts: rehv
(3, 5, 16, 70),   -- Rehviäri: rehv
(4, 3, 10, 33),   -- Bosch: piduriklotsid
(4, 6, 12,  6),   -- Bosch: pidurivedelik
(5, 2, 40, 26);   -- Õlimaailm: õli
 
/* ---------- 5. Arved (ainult lõpetatud töödele 1, 2, 3, 5, 6) ---------- */
 
-- maksmiseTahtaeg = arve kuupäev + 14 päeva; staatus on lisatud (uued kohustuslikud veerud)
INSERT INTO dbo.arve (remonditooID, kuupaev, maksmiseTahtaeg, staatus, summa) VALUES
(1, '2026-08-05', '2026-08-19', N'makstud',  190),
(2, '2026-08-12', '2026-08-26', N'makstud',  318),
(3, '2026-08-20', '2026-09-03', N'makstud',  420),
(5, '2026-09-10', '2026-09-24', N'makstud',   40),
(6, '2026-09-18', '2026-10-02', N'maksmata',  53);