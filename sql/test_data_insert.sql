-- ============================================================================
-- INSERT TEST DATA SCRIPT
-- Oracle Database 21c
-- Generated: 2025-10-16
-- ============================================================================

-- Brisanje postojećih podataka (ako postoje) - obrnuto od FK zavisnosti
DELETE FROM Recenzija;
DELETE FROM Refundacija;
DELETE FROM Stavka_Porudzbine;
DELETE FROM prdzbppst;
DELETE FROM Placanje;
DELETE FROM Dostava;
DELETE FROM Porudzbina;
DELETE FROM kupac_ima_adresu;
DELETE FROM Artikal;
DELETE FROM Cenovnik_Proizvoda;
DELETE FROM Proizvod;
DELETE FROM Cenovnik_Dostave;
DELETE FROM Adresa;
DELETE FROM Dobavljac;
DELETE FROM Kurirska_Sluzba;
DELETE FROM Firma;
DELETE FROM Garancija;
DELETE FROM Kategorija;
DELETE FROM Popust;
DELETE FROM Administrator;
DELETE FROM Kupac;
DELETE FROM Korisnik;

COMMIT;

-- ============================================================================
-- GARANCIJA
-- ============================================================================
INSERT INTO Garancija VALUES (1, 'Ne pokriva mehaničke udare', 'proizvođačka', 24, 'Samo uz dokaz o kupovini');
INSERT INTO Garancija VALUES (2, 'Ne pokriva vodu i vlagu', 'proizvođačka', 12, 'Važi za fabričke greške');
INSERT INTO Garancija VALUES (3, 'Pokriva sve nedostatke', 'prodavačka', 6, 'Uz originalnu ambalažu');
INSERT INTO Garancija VALUES (4, 'Ne pokriva habanje', 'proizvođačka', 36, 'Samo uz serijski broj');
INSERT INTO Garancija VALUES (5, 'Ograničeno na određene delove', 'prodavačka', 12, 'Uz račun');

-- ============================================================================
-- KATEGORIJA
-- ============================================================================
INSERT INTO Kategorija VALUES ('Elektronika', 'Elektronski uređaji i oprema', NULL);
INSERT INTO Kategorija VALUES ('Računari', 'Desktop i laptop računari', 'Elektronika');
INSERT INTO Kategorija VALUES ('Telefoni', 'Mobilni telefoni i oprema', 'Elektronika');
INSERT INTO Kategorija VALUES ('Audio', 'Audio oprema i slušalice', 'Elektronika');
INSERT INTO Kategorija VALUES ('Kućni aparati', 'Aparati za domaćinstvo', NULL);
INSERT INTO Kategorija VALUES ('Oprema', 'Razna oprema i dodaci', NULL);

-- ============================================================================
-- PROIZVOD
-- ============================================================================
INSERT INTO Proizvod VALUES (1001, 'Crna', 35.5, 'Laptop HP Pavilion 15', 'Intel i5, 8GB RAM, 256GB SSD', 24.5, 2.1, 2.0, 1, 'Računari');
INSERT INTO Proizvod VALUES (1002, 'Srebrna', 14.0, 'Smartphone Samsung Galaxy S21', 'Android, 128GB, 6GB RAM', 7.1, 0.169, 0.8, 2, 'Telefoni');
INSERT INTO Proizvod VALUES (1003, 'Bela', 16.5, 'Slušalice Sony WH-1000XM4', 'Bluetooth, Noise Cancelling', 7.3, 0.254, 3.0, 2, 'Audio');
INSERT INTO Proizvod VALUES (1004, 'Crna', 45.0, 'Gaming miš Logitech G502', 'RGB, programabilni tasteri', 13.2, 0.121, 4.0, 3, 'Oprema');
INSERT INTO Proizvod VALUES (1005, 'Plava', 30.0, 'Tastatura Razer BlackWidow', 'Mehanička, RGB osvetljenje', 15.0, 1.320, 4.2, 3, 'Oprema');
INSERT INTO Proizvod VALUES (1006, 'Siva', 60.0, 'Monitor Dell 27 4K', '27 inča, 4K UHD rezolucija', 61.3, 5.8, 8.5, 1, 'Računari');
INSERT INTO Proizvod VALUES (1007, 'Crna', 20.0, 'Eksterni hard disk 2TB', 'USB 3.0, prenosivi', 11.5, 0.230, 1.5, 4, 'Oprema');
INSERT INTO Proizvod VALUES (1008, 'Crvena', 18.0, 'Web kamera Logitech C920', 'Full HD 1080p', 9.4, 0.162, 7.1, 2, 'Oprema');

-- ============================================================================
-- CENOVNIK_PROIZVODA
-- ============================================================================
INSERT INTO Cenovnik_Proizvoda VALUES (1001, TO_DATE('2024-01-01', 'YYYY-MM-DD'), TO_DATE('2024-06-30', 'YYYY-MM-DD'), 89999);
INSERT INTO Cenovnik_Proizvoda VALUES (1001, TO_DATE('2024-07-01', 'YYYY-MM-DD'), NULL, 84999);
INSERT INTO Cenovnik_Proizvoda VALUES (1002, TO_DATE('2024-01-01', 'YYYY-MM-DD'), NULL, 74999);
INSERT INTO Cenovnik_Proizvoda VALUES (1003, TO_DATE('2024-01-01', 'YYYY-MM-DD'), TO_DATE('2024-08-31', 'YYYY-MM-DD'), 38999);
INSERT INTO Cenovnik_Proizvoda VALUES (1003, TO_DATE('2024-09-01', 'YYYY-MM-DD'), NULL, 34999);
INSERT INTO Cenovnik_Proizvoda VALUES (1004, TO_DATE('2024-01-01', 'YYYY-MM-DD'), NULL, 8999);
INSERT INTO Cenovnik_Proizvoda VALUES (1005, TO_DATE('2024-01-01', 'YYYY-MM-DD'), NULL, 15999);
INSERT INTO Cenovnik_Proizvoda VALUES (1006, TO_DATE('2024-01-01', 'YYYY-MM-DD'), NULL, 54999);
INSERT INTO Cenovnik_Proizvoda VALUES (1007, TO_DATE('2024-01-01', 'YYYY-MM-DD'), NULL, 12999);
INSERT INTO Cenovnik_Proizvoda VALUES (1008, TO_DATE('2024-01-01', 'YYYY-MM-DD'), NULL, 9999);

-- ============================================================================
-- FIRMA
-- ============================================================================
INSERT INTO Firma VALUES (100001, 'info@tehnodist.rs', 'Tehno Distribucija DOO', '+381112345678');
INSERT INTO Firma VALUES (100002, 'office@compusupply.rs', 'CompuSupply Group', '+381113456789');
INSERT INTO Firma VALUES (100003, 'kontakt@elektrocentar.rs', 'Elektro Centar', '+381114567890');
INSERT INTO Firma VALUES (200001, 'office@brzipost.rs', 'Brzi Post Ekspress', '+381115678901');
INSERT INTO Firma VALUES (200002, 'info@cityexpress.rs', 'City Express Delivery', '+381116789012');
INSERT INTO Firma VALUES (200003, 'kontakt@supersend.rs', 'SuperSend Logistika', '+381117890123');

-- ============================================================================
-- DOBAVLJAC
-- ============================================================================
INSERT INTO Dobavljac VALUES (100001, 4.5, 3);
INSERT INTO Dobavljac VALUES (100002, 4.8, 2);
INSERT INTO Dobavljac VALUES (100003, 4.2, 5);

-- ============================================================================
-- ADRESA
-- ============================================================================
-- Adrese dobavljača
INSERT INTO Adresa VALUES ('Srbija', 'Beograd', 11000, 'Knez Mihailova 15', 'poslovna', 100001);
INSERT INTO Adresa VALUES ('Srbija', 'Novi Sad', 21000, 'Bulevar Oslobođenja 45', 'poslovna', 100002);
INSERT INTO Adresa VALUES ('Srbija', 'Niš', 18000, 'Njegoševa 22', 'poslovna', 100003);
INSERT INTO Adresa VALUES ('Srbija', 'Beograd', 11000, 'Cara Dušana 88', 'alternativna', 100001);

-- Adrese kupaca
INSERT INTO Adresa VALUES ('Srbija', 'Kragujevac', 34000, 'Svetozara Markovića 10', 'kućna', 100001);
INSERT INTO Adresa VALUES ('Srbija', 'Beograd', 11000, 'Kralja Petra 25', 'kućna', 100001);
INSERT INTO Adresa VALUES ('Srbija', 'Subotica', 24000, 'Matije Gupca 33', 'kućna', 100002);
INSERT INTO Adresa VALUES ('Srbija', 'Niš', 18000, 'Vozda Karađorđa 12', 'poslovna', 100003);
INSERT INTO Adresa VALUES ('Srbija', 'Novi Sad', 21000, 'Narodnih Heroja 5', 'kućna', 100002);

-- ============================================================================
-- ARTIKAL
-- ============================================================================
INSERT INTO Artikal VALUES (1001, 100101, 75000, TO_DATE('2024-09-15', 'YYYY-MM-DD'), 'prodat', 100001);
INSERT INTO Artikal VALUES (1001, 100102, 75000, TO_DATE('2024-09-15', 'YYYY-MM-DD'), 'dostupan', 100001);
INSERT INTO Artikal VALUES (1001, 100103, 74500, TO_DATE('2024-10-01', 'YYYY-MM-DD'), 'dostupan', 100001);
INSERT INTO Artikal VALUES (1002, 100201, 65000, TO_DATE('2024-09-20', 'YYYY-MM-DD'), 'prodat', 100002);
INSERT INTO Artikal VALUES (1002, 100202, 65000, TO_DATE('2024-09-20', 'YYYY-MM-DD'), 'rezervisan', 100002);
INSERT INTO Artikal VALUES (1003, 100301, 28000, TO_DATE('2024-09-10', 'YYYY-MM-DD'), 'prodat', 100002);
INSERT INTO Artikal VALUES (1003, 100302, 28000, TO_DATE('2024-09-10', 'YYYY-MM-DD'), 'dostupan', 100002);
INSERT INTO Artikal VALUES (1004, 100401, 7200, TO_DATE('2024-09-05', 'YYYY-MM-DD'), 'prodat', 100003);
INSERT INTO Artikal VALUES (1004, 100402, 7200, TO_DATE('2024-09-05', 'YYYY-MM-DD'), 'dostupan', 100003);
INSERT INTO Artikal VALUES (1005, 100501, 13000, TO_DATE('2024-08-25', 'YYYY-MM-DD'), 'dostupan', 100003);
INSERT INTO Artikal VALUES (1006, 100601, 48000, TO_DATE('2024-09-12', 'YYYY-MM-DD'), 'dostupan', 100001);
INSERT INTO Artikal VALUES (1007, 100701, 10500, TO_DATE('2024-09-18', 'YYYY-MM-DD'), 'dostupan', 100002);
INSERT INTO Artikal VALUES (1008, 100801, 8200, TO_DATE('2024-09-22', 'YYYY-MM-DD'), 'dostupan', 100003);

-- ============================================================================
-- KURIRSKA_SLUZBA
-- ============================================================================
INSERT INTO Kurirska_Sluzba VALUES (200001, TO_TIMESTAMP('08:00:00', 'HH24:MI:SS'), TO_TIMESTAMP('18:00:00', 'HH24:MI:SS'), 4.6);
INSERT INTO Kurirska_Sluzba VALUES (200002, TO_TIMESTAMP('07:00:00', 'HH24:MI:SS'), TO_TIMESTAMP('20:00:00', 'HH24:MI:SS'), 4.8);
INSERT INTO Kurirska_Sluzba VALUES (200003, TO_TIMESTAMP('09:00:00', 'HH24:MI:SS'), TO_TIMESTAMP('17:00:00', 'HH24:MI:SS'), 4.3);

-- ============================================================================
-- CENOVNIK_DOSTAVE
-- ============================================================================
INSERT INTO Cenovnik_Dostave VALUES (200001, 'Beograd', TO_DATE('2024-01-01', 'YYYY-MM-DD'), NULL, 350, 5);
INSERT INTO Cenovnik_Dostave VALUES (200001, 'Novi Sad', TO_DATE('2024-01-01', 'YYYY-MM-DD'), NULL, 450, 5);
INSERT INTO Cenovnik_Dostave VALUES (200001, 'Niš', TO_DATE('2024-01-01', 'YYYY-MM-DD'), NULL, 500, 5);
INSERT INTO Cenovnik_Dostave VALUES (200001, 'Kragujevac', TO_DATE('2024-01-01', 'YYYY-MM-DD'), NULL, 450, 5);
INSERT INTO Cenovnik_Dostave VALUES (200002, 'Beograd', TO_DATE('2024-01-01', 'YYYY-MM-DD'), NULL, 300, 10);
INSERT INTO Cenovnik_Dostave VALUES (200002, 'Novi Sad', TO_DATE('2024-01-01', 'YYYY-MM-DD'), NULL, 400, 10);
INSERT INTO Cenovnik_Dostave VALUES (200002, 'Subotica', TO_DATE('2024-01-01', 'YYYY-MM-DD'), NULL, 550, 10);
INSERT INTO Cenovnik_Dostave VALUES (200003, 'Beograd', TO_DATE('2024-01-01', 'YYYY-MM-DD'), NULL, 400, 15);
INSERT INTO Cenovnik_Dostave VALUES (200003, 'Niš', TO_DATE('2024-01-01', 'YYYY-MM-DD'), NULL, 450, 15);

-- ============================================================================
-- KORISNIK (Administrator + Kupac)
-- ============================================================================
INSERT INTO Korisnik VALUES ('admin@techshop.rs', TO_DATE('1985-05-15', 'YYYY-MM-DD'), 'Marko', 'Marković', 'aktivan', '+381601234567');
INSERT INTO Korisnik VALUES ('ana.admin@techshop.rs', TO_DATE('1990-08-22', 'YYYY-MM-DD'), 'Ana', 'Anić', 'aktivan', '+381602345678');
INSERT INTO Korisnik VALUES ('petar.petrovic@gmail.com', TO_DATE('1992-03-10', 'YYYY-MM-DD'), 'Petar', 'Petrović', 'aktivan', '+381603456789');
INSERT INTO Korisnik VALUES ('jovana.jovic@yahoo.com', TO_DATE('1988-11-25', 'YYYY-MM-DD'), 'Jovana', 'Jović', 'aktivan', '+381604567890');
INSERT INTO Korisnik VALUES ('milan.milic@outlook.com', TO_DATE('1995-07-18', 'YYYY-MM-DD'), 'Milan', 'Milić', 'aktivan', '+381605678901');
INSERT INTO Korisnik VALUES ('sara.savic@gmail.com', TO_DATE('1993-02-14', 'YYYY-MM-DD'), 'Sara', 'Savić', 'aktivan', '+381606789012');
INSERT INTO Korisnik VALUES ('nikola.nikolic@gmail.com', TO_DATE('1991-09-05', 'YYYY-MM-DD'), 'Nikola', 'Nikolić', 'neaktivan', '+381607890123');

-- ============================================================================
-- ADMINISTRATOR
-- ============================================================================
INSERT INTO Administrator VALUES ('admin@techshop.rs', TO_DATE('2020-01-15', 'YYYY-MM-DD'), 'trajno');
INSERT INTO Administrator VALUES ('ana.admin@techshop.rs', TO_DATE('2022-06-01', 'YYYY-MM-DD'), 'trajno');

-- ============================================================================
-- KUPAC
-- ============================================================================
INSERT INTO Kupac VALUES ('petar.petrovic@gmail.com', TO_DATE('2023-05-20', 'YYYY-MM-DD'));
INSERT INTO Kupac VALUES ('jovana.jovic@yahoo.com', TO_DATE('2023-08-15', 'YYYY-MM-DD'));
INSERT INTO Kupac VALUES ('milan.milic@outlook.com', TO_DATE('2024-01-10', 'YYYY-MM-DD'));
INSERT INTO Kupac VALUES ('sara.savic@gmail.com', TO_DATE('2024-03-22', 'YYYY-MM-DD'));
INSERT INTO Kupac VALUES ('nikola.nikolic@gmail.com', TO_DATE('2023-11-30', 'YYYY-MM-DD'));

-- ============================================================================
-- KUPAC_IMA_ADRESU
-- ============================================================================
INSERT INTO kupac_ima_adresu VALUES ('petar.petrovic@gmail.com', 'Svetozara Markovića 10', 'Kragujevac', 34000, 'Srbija', 1);
INSERT INTO kupac_ima_adresu VALUES ('jovana.jovic@yahoo.com', 'Kralja Petra 25', 'Beograd', 11000, 'Srbija', 1);
INSERT INTO kupac_ima_adresu VALUES ('milan.milic@outlook.com', 'Matije Gupca 33', 'Subotica', 24000, 'Srbija', 1);
INSERT INTO kupac_ima_adresu VALUES ('sara.savic@gmail.com', 'Vozda Karađorđa 12', 'Niš', 18000, 'Srbija', 1);
INSERT INTO kupac_ima_adresu VALUES ('nikola.nikolic@gmail.com', 'Narodnih Heroja 5', 'Novi Sad', 21000, 'Srbija', 1);

-- ============================================================================
-- POPUST
-- ============================================================================
INSERT INTO Popust VALUES (TO_DATE('2024-12-31', 'YYYY-MM-DD'), 'procentualni', 10);
INSERT INTO Popust VALUES (TO_DATE('2024-12-31', 'YYYY-MM-DD'), 'procentualni', 15);
INSERT INTO Popust VALUES (TO_DATE('2024-11-30', 'YYYY-MM-DD'), 'fiksni iznos', 2000);
INSERT INTO Popust VALUES (TO_DATE('2024-12-31', 'YYYY-MM-DD'), 'besplatna dostava', 0);
INSERT INTO Popust VALUES (TO_DATE('2024-10-31', 'YYYY-MM-DD'), 'procentualni', 20);

-- ============================================================================
-- PORUDZBINA
-- ============================================================================
INSERT INTO Porudzbina VALUES (1, TO_DATE('2024-10-01', 'YYYY-MM-DD'), 'isporučena', 85349, 'petar.petrovic@gmail.com', 'Svetozara Markovića 10', 'Kragujevac', 34000, 'Srbija');
INSERT INTO Porudzbina VALUES (2, TO_DATE('2024-10-05', 'YYYY-MM-DD'), 'isporučena', 75349, 'jovana.jovic@yahoo.com', 'Kralja Petra 25', 'Beograd', 11000, 'Srbija');
INSERT INTO Porudzbina VALUES (3, TO_DATE('2024-10-08', 'YYYY-MM-DD'), 'poslata', 34999, 'milan.milic@outlook.com', 'Matije Gupca 33', 'Subotica', 24000, 'Srbija');
INSERT INTO Porudzbina VALUES (4, TO_DATE('2024-10-10', 'YYYY-MM-DD'), 'u obradi', 8999, 'sara.savic@gmail.com', 'Vozda Karađorđa 12', 'Niš', 18000, 'Srbija');
INSERT INTO Porudzbina VALUES (5, TO_DATE('2024-10-12', 'YYYY-MM-DD'), 'nova', 54999, 'nikola.nikolic@gmail.com', 'Narodnih Heroja 5', 'Novi Sad', 21000, 'Srbija');

-- ============================================================================
-- STAVKA_PORUDZBINE
-- ============================================================================
INSERT INTO Stavka_Porudzbine VALUES (1, 1, 84999, 100101, 1001);
INSERT INTO Stavka_Porudzbine VALUES (2, 1, 74999, 100201, 1002);
INSERT INTO Stavka_Porudzbine VALUES (3, 1, 34999, 100301, 1003);
INSERT INTO Stavka_Porudzbine VALUES (4, 1, 8999, 100401, 1004);

-- ============================================================================
-- PLACANJE
-- ============================================================================
INSERT INTO Placanje VALUES (1, TO_DATE('2024-10-01', 'YYYY-MM-DD'), 1001001, 'uspešno', 'kariticom');
INSERT INTO Placanje VALUES (2, TO_DATE('2024-10-05', 'YYYY-MM-DD'), 1001002, 'uspešno', 'pouzecem');
INSERT INTO Placanje VALUES (3, TO_DATE('2024-10-08', 'YYYY-MM-DD'), 1001003, 'čeka se', 'kariticom');
INSERT INTO Placanje VALUES (4, TO_DATE('2024-10-10', 'YYYY-MM-DD'), 1001004, 'čeka se', 'pouzecem');
INSERT INTO Placanje VALUES (5, TO_DATE('2024-10-12', 'YYYY-MM-DD'), 1001005, 'čeka se', 'kariticom');

-- ============================================================================
-- DOSTAVA
-- ============================================================================
INSERT INTO Dostava VALUES (1, TO_DATE('2024-10-04', 'YYYY-MM-DD'), TO_DATE('2024-10-02', 'YYYY-MM-DD'), 'isporučeno', 200001);
INSERT INTO Dostava VALUES (2, TO_DATE('2024-10-08', 'YYYY-MM-DD'), TO_DATE('2024-10-06', 'YYYY-MM-DD'), 'isporučeno', 200002);
INSERT INTO Dostava VALUES (3, NULL, TO_DATE('2024-10-09', 'YYYY-MM-DD'), 'u tranzitu', 200002);

-- ============================================================================
-- PRDZBPPST (Primenjeni popusti)
-- ============================================================================
INSERT INTO prdzbppst VALUES (TO_DATE('2024-12-31', 'YYYY-MM-DD'), 10, 'procentualni', 1, TO_DATE('2024-10-01', 'YYYY-MM-DD'));
INSERT INTO prdzbppst VALUES (TO_DATE('2024-12-31', 'YYYY-MM-DD'), 0, 'besplatna dostava', 2, TO_DATE('2024-10-05', 'YYYY-MM-DD'));

-- ============================================================================
-- RECENZIJA
-- ============================================================================
INSERT INTO Recenzija VALUES (1001, 'petar.petrovic@gmail.com', TO_DATE('2024-10-06', 'YYYY-MM-DD'), 5, 'Odličan laptop, preporučujem!', 1, 1);
INSERT INTO Recenzija VALUES (1002, 'jovana.jovic@yahoo.com', TO_DATE('2024-10-10', 'YYYY-MM-DD'), 4, 'Dobar telefon, ali malo skup.', 2, 1);
INSERT INTO Recenzija VALUES (1003, 'milan.milic@outlook.com', TO_DATE('2024-10-11', 'YYYY-MM-DD'), 5, 'Slušalice su fantastične!', 3, 1);

-- ============================================================================
-- REFUNDACIJA
-- ============================================================================
INSERT INTO Refundacija VALUES (1, 1, TO_DATE('2024-10-14', 'YYYY-MM-DD'), 'Odobrena zamena artikla', 'oštećenje', 'odobrena', 'zamena artikla', 'admin@techshop.rs');

-- ============================================================================
COMMIT;

-- Provera unosa
SELECT 'Korisnik' AS Tabela, COUNT(*) AS Broj_Zapisa FROM Korisnik
UNION ALL
SELECT 'Kupac', COUNT(*) FROM Kupac
UNION ALL
SELECT 'Administrator', COUNT(*) FROM Administrator
UNION ALL
SELECT 'Proizvod', COUNT(*) FROM Proizvod
UNION ALL
SELECT 'Artikal', COUNT(*) FROM Artikal
UNION ALL
SELECT 'Porudzbina', COUNT(*) FROM Porudzbina
UNION ALL
SELECT 'Stavka_Porudzbine', COUNT(*) FROM Stavka_Porudzbine
UNION ALL
SELECT 'Placanje', COUNT(*) FROM Placanje
UNION ALL
SELECT 'Dostava', COUNT(*) FROM Dostava
UNION ALL
SELECT 'Recenzija', COUNT(*) FROM Recenzija;

PROMPT 'Test podaci uspešno uneti!';
