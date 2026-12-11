-- ===========================================================================================
-- PĀRBAUDES DARBS — DATUBĀZES UN SQL
-- Praktiskais darbs ar interneta veikala datubāzi
-- ===========================================================================================
--
-- Vārds, uzvārds: ELĪZA PRIEDE - BUTKA
-- Grupa:12.
-- 320 min | 100 punkti
--
-- -------------------------------------------------------------------------------------------
-- SVARĪGI PIRMS DARBA
-- Šis ir aizpildāms SQL fails, nevis gatavs risinājums.
-- Uzdevuma teksts un rakstiskās atbildes jāatstāj komentāros.
-- SQL komandas ieraksti zem norādes "SQL KODS" un noslēdz ar semikolu (;).
-- Izpildi uzdevumus secīgi, ievērojot darba nosacījumus.
-- 1. uzdevumā izveido atsevišķu datubāzi; 2.–31. uzdevumā izmanto realais_veikals_demo.
-- Neizmaini sākotnējās veikala tabulas vai to datus.
-- 27. uzdevuma gaidītās kļūdas izraisošo darbību pēc pārbaudes atstāj tikai komentārā.
-- SQL koda fragmentus vari izpildīt atsevišķi phpMyAdmin sadaļā SQL.
-- Iesniedz aizpildīto SQL failu, un, ja vajadzīgs, ekrānuzņēmumus par 27.–30. uzdevumu.
-- -------------------------------------------------------------------------------------------
--
-- DARBA NOSACĪJUMI
-- Darba vide: XAMPP / MySQL vai MariaDB / phpMyAdmin. Sākuma datubāze: realais_veikals_demo,
-- kas importēta no dotā veikala SQL faila.
-- Izpildi uzdevumus dotajā secībā. 1. uzdevumā izveidotā tukšā datubāze ir atsevišķa; 2.–31.
-- uzdevumā strādā ar realais_veikals_demo.
-- Neizmaini un neizdzēs sākotnējās veikala tabulas vai to ierakstus. Praktiskās izmaiņas veic
-- tikai jaunajās kd_programmas un kd_pieteikumi tabulās.


-- ###########################################################################################
-- A. Datubāzes izpēte un pamatjēdzieni  (12 punkti)
-- ###########################################################################################

-- ===========================================================================================
-- UZDEVUMS 01  |  3 punkti
-- -------------------------------------------------------------------------------------------
-- Izveido atsevišķu tukšu datubāzi ar nosaukumu kd_vards_uzvards (aizstāj ar savu vārdu un
-- uzvārdu bez garumzīmēm). Nodrošini, lai tajā varētu glabāt latviešu rakstzīmes. Noskaidro un
-- pieraksti, kura datubāze pēc tam ir izvēlēta.
--
-- RAKSTISKA ATBILDE: izveidota datubaze kd_eliza_priede_butka,
-- parbaudits kuras datubazes eksiste un izveleta izveidota datubaze uzspiezot uz tas
--(atlasot) strap datubazem kreisaja mala. un tad ievadot kodu (izmantot so datubazi) kods zemak.   
-- Izvēlētā datubāze:  kd_eliza_priede_butka;
-- SQL KODS:
-- Raksti kodu zem šīs rindas (nelieto -- koda priekšā).
CREATE DATABASE IF NOT EXISTS kd_eliza_priede_butka
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;
SHOW DATABASES;
USE kd_eliza_priede_butka
SELECT DATABASE ();
SELECT DATABASE() AS paslaik_izveleta_datubaze; 
--
-- UZDEVUMA BEIGAS 01
-- ===========================================================================================

-- ===========================================================================================
-- UZDEVUMS 02  |  3 punkti
-- -------------------------------------------------------------------------------------------
-- Datubāzē realais_veikals_demo nosaki: cik ir parastu tabulu, cik ir skatu un cik ierakstu
-- sākotnēji atrodas pasūtījumu tabulā orders. Pieraksti visus trīs skaitļus.

--uzdevuma izskaidrojums autistiem, kas nesaprot kas uzdevuma prasits.
--parastas tabulas -visas ierakstu tabulas ieks datubazes. (cik tabulas atrodas ieks mapites tabulas)
--kollonas ir lauki. un rindas ir ieraksti. skati-kreisaja mala phpmyadmin wievs zem tabulas.(otra mapite zem datubazes)
-- RAKSTISKA ATBILDE:
-- Tabulu skaits: (tables mapite) 43
-- Skatu skaits: (wievs mapite) 6
-- Pasūtījumu skaits: (ierakastu skaits ieksa tabulas orders) 420
--
-- SQL KODS:
-- Raksti kodu zem šīs rindas (nelieto -- koda priekšā).
USE realais_veikals_demo;

SELECT COUNT(*) AS tabulu_skaits
FROM information_schema.tables
WHERE table_schema = 'realais_veikals_demo'
  AND table_type = 'BASE TABLE';

SELECT COUNT(*) AS skatu_skaits FROM information_schema.tables 
WHERE table_schema = 'realais_veikals_demo'and table_type = 'view';

SELECT COUNT(*) AS pasutijumuu_skaits FROM realais_veikals_demo.orders;

--
-- UZDEVUMA BEIGAS 02
-- ===========================================================================================

-- ===========================================================================================
-- UZDEVUMS 03  |  3 punkti
-- -------------------------------------------------------------------------------------------
-- Izpēti orders struktūru. Nosauc tās primāro atslēgu, vismaz divus laukus, kas norāda uz citām
-- tabulām, un grand_total lauka datu tipu.
--
-- RAKSTISKA ATBILDE:
-- Primārā atslēga: id
-- Divi ārējo atslēgu lauki: customer_id;shipping_address_id;
-- grand_total datu tips: DECIMAL(12,2) 
--
-- SQL KODS:
-- Raksti kodu zem šīs rindas (nelieto -- koda priekšā).

DESCRIBE orders;

--
-- UZDEVUMA BEIGAS 03
-- ===========================================================================================

-- ===========================================================================================
-- UZDEVUMS 04  |  3 punkti
-- -------------------------------------------------------------------------------------------
-- No veikala datubāzes atrodi un pieraksti pa vienam piemēram: viens pret daudziem (1:N),
-- daudzi pret daudziem (M:N) un tabulas saite pašai uz sevi. Pie katra īsi paskaidro, ko saite
-- nozīmē.
--
-- RAKSTISKA ATBILDE:
-- 1:N piemērs un skaidrojums: 
-- categories.id → products.category_id.
-- Vienai kategorijai var būt daudz produktu, bet katrs produkts pieder vienai kategorijai.
-- M:N piemērs un skaidrojums: 
--products un product_tags, izmantojot product_tag_links.
-- Produktam var būt vairāki tagi, un vienu tagu var pievienot vairākiem produktiem.
-- Pašatsauces piemērs un skaidrojums: 
--categories.parent_category_id → categories.id.
-- Kategorija var norādīt uz citu kategoriju kā savu vecākkategoriju;
-- NULL nozīmē, ka tā ir augstākā līmeņa kategorija.
--
-- UZDEVUMA BEIGAS 04
-- ===========================================================================================


-- ###########################################################################################
-- B. Datu atlase un filtrēšana  (24 punkti)
-- ###########################################################################################

-- ===========================================================================================
-- UZDEVUMS 05  |  3 punkti
-- -------------------------------------------------------------------------------------------
-- Sagatavo preču sarakstu ar identifikatoru, nosaukumu un pamatcenu. Rezultātā nosaukuma un
-- cenas kolonnām piešķir cilvēkam saprotamus latviskus virsrakstus; dārgākajām precēm jābūt
-- augšā.
--
-- SQL KODS:
-- Raksti kodu zem šīs rindas (nelieto -- koda priekšā).
SHOW TABLES LIKE 'products';
DESCRIBE products;
SELECT
    id AS `Identifikators`,
    name AS `Preces nosaukums`,
    base_price AS `Pamatcena`
FROM products
ORDER BY base_price DESC;
 
--
-- UZDEVUMA BEIGAS 05
-- ===========================================================================================

-- ===========================================================================================
-- UZDEVUMS 06  |  2 punkti
-- -------------------------------------------------------------------------------------------
-- Noskaidro, kādi atšķirīgi pasūtījumu statusi sastopami veikala datubāzē. Katru statusu parādi
-- tikai vienu reizi, sakārtotu alfabētiski.

--pending, processing,shipped, delivered, canceled, returned.

-- SQL KODS:
-- Raksti kodu zem šīs rindas (nelieto -- koda priekšā).

SELECT DISTINCT status
FROM orders
ORDER BY status ASC;

--
-- UZDEVUMA BEIGAS 06
-- ===========================================================================================

-- ===========================================================================================
-- UZDEVUMS 07  |  4 punkti
-- -------------------------------------------------------------------------------------------
-- Atrodi tikai aktīvās preces, kuru pamatcena ir no 40,00 līdz 150,00 EUR, ieskaitot
-- robežvērtības. Parādi preces nosaukumu un cenu; sakārto pēc nosaukuma.
--
-- SQL KODS:
-- Raksti kodu zem šīs rindas (nelieto -- koda priekšā).

SELECT name AS `Preces nosaukums`,
       base_price AS `Pamatcena`
FROM products
WHERE is_active = 1
  AND base_price BETWEEN 40.00 AND 150.00
ORDER BY name ASC;



--
-- UZDEVUMA BEIGAS 07
-- ===========================================================================================

-- ===========================================================================================
-- UZDEVUMS 08  |  3 punkti
-- -------------------------------------------------------------------------------------------
-- Parādi aktīvos klientus, kuriem nav norādīts tālruņa numurs. Rezultātā jābūt klienta
-- identifikatoram, vārdam, uzvārdam un e-pastam.
--
-- SQL KODS:
-- Raksti kodu zem šīs rindas (nelieto -- koda priekšā).





--
-- UZDEVUMA BEIGAS 08
-- ===========================================================================================

-- ===========================================================================================
-- UZDEVUMS 09  |  3 punkti
-- -------------------------------------------------------------------------------------------
-- Atrodi klientus, kuru vārds sākas ar burtu A vai kuru uzvārds beidzas ar burtu a. Parādi
-- vārdu, uzvārdu un e-pastu.
--
-- SQL KODS:
-- Raksti kodu zem šīs rindas (nelieto -- koda priekšā).


SELECT * FROM `customers` WHERE last_name LIKE '%a';
SELECT * FROM `customers` WHERE first_name LIKE 'A%'


--
-- UZDEVUMA BEIGAS 09
-- ===========================================================================================

-- ===========================================================================================
-- UZDEVUMS 10  |  3 punkti
-- -------------------------------------------------------------------------------------------
-- Parādi 10 jaunākos pasūtījumus ar statusu shipped vai delivered, kuri veikti ne agrāk par
-- 2026-06-01. Rezultātā jābūt numuram, datumam, statusam un gala summai.
--
-- SQL KODS:
-- Raksti kodu zem šīs rindas (nelieto -- koda priekšā).





--
-- UZDEVUMA BEIGAS 10
-- ===========================================================================================

-- ===========================================================================================
-- UZDEVUMS 11  |  3 punkti
-- -------------------------------------------------------------------------------------------
-- Iedomājies preču katalogu, kur vienā lapā rāda 10 ierakstus. Parādi otrās lapas preces, ja
-- visas preces tiek sakārtotas pēc identifikatora no mazākā uz lielāko.
--
-- SQL KODS:
-- Raksti kodu zem šīs rindas (nelieto -- koda priekšā).





--
-- UZDEVUMA BEIGAS 11
-- ===========================================================================================

-- ===========================================================================================
-- UZDEVUMS 12  |  3 punkti
-- -------------------------------------------------------------------------------------------
-- Sagatavo aktīvo darbinieku sarakstu, kuriem ir norādīts vadītājs. Parādi vārdu, uzvārdu,
-- amatu un darbā pieņemšanas datumu; jaunākie darbinieki augšā.
--
-- SQL KODS:
-- Raksti kodu zem šīs rindas (nelieto -- koda priekšā).





--
-- UZDEVUMA BEIGAS 12
-- ===========================================================================================


-- ###########################################################################################
-- C. Saistīto datu analīze  (26 punkti)
-- ###########################################################################################

-- ===========================================================================================
-- UZDEVUMS 13  |  4 punkti
-- -------------------------------------------------------------------------------------------
-- Izveido pasūtījumu pārskatu: pasūtījuma numurs, klienta vārds, uzvārds, e-pasts, pasūtījuma
-- statuss un gala summa. Parādi 20 jaunākos pasūtījumus.
--
-- SQL KODS:
-- Raksti kodu zem šīs rindas (nelieto -- koda priekšā).





--
-- UZDEVUMA BEIGAS 13
-- ===========================================================================================

-- ===========================================================================================
-- UZDEVUMS 14  |  5 punkti
-- -------------------------------------------------------------------------------------------
-- Izveido preču pārskatu ar preces nosaukumu, pamatcenu, kategorijas nosaukumu, zīmola
-- nosaukumu un piegādātāja nosaukumu. Sakārto preces pēc kategorijas un pēc tam pēc preces
-- nosaukuma.
--
-- SQL KODS:
-- Raksti kodu zem šīs rindas (nelieto -- koda priekšā).





--
-- UZDEVUMA BEIGAS 14
-- ===========================================================================================

-- ===========================================================================================
-- UZDEVUMS 15  |  5 punkti
-- -------------------------------------------------------------------------------------------
-- Katram klientam parādi vārdu, uzvārdu un veikto pasūtījumu skaitu. Iekļauj arī klientus, kuri
-- nav veikuši nevienu pasūtījumu (viņiem skaits ir 0). Vispirms rādi klientus ar lielāko
-- pasūtījumu skaitu.
--
-- SQL KODS:
-- Raksti kodu zem šīs rindas (nelieto -- koda priekšā).





--
-- UZDEVUMA BEIGAS 15
-- ===========================================================================================

-- ===========================================================================================
-- UZDEVUMS 16  |  4 punkti
-- -------------------------------------------------------------------------------------------
-- Izveido kurjeru pārskatu, kur katram kurjeram redzams nosaukums un reģistrēto sūtījumu
-- skaits. Sarakstā jāpaliek arī kurjeriem bez sūtījumiem. Sakārto pēc kurjera nosaukuma.
--
-- SQL KODS:
-- Raksti kodu zem šīs rindas (nelieto -- koda priekšā).





--
-- UZDEVUMA BEIGAS 16
-- ===========================================================================================

-- ===========================================================================================
-- UZDEVUMS 17  |  4 punkti
-- -------------------------------------------------------------------------------------------
-- Katram pasūtījuma statusam aprēķini pasūtījumu skaitu, gala summu kopsummu, vidējo, mazāko un
-- lielāko gala summu. Rezultātu sakārto pēc statusa.
--
-- SQL KODS:
-- Raksti kodu zem šīs rindas (nelieto -- koda priekšā).





--
-- UZDEVUMA BEIGAS 17
-- ===========================================================================================

-- ===========================================================================================
-- UZDEVUMS 18  |  4 punkti
-- -------------------------------------------------------------------------------------------
-- Atrodi kategorijas, kurās ir vismaz trīs aktīvas preces. Parādi kategorijas nosaukumu un
-- aktīvo preču skaitu; visvairāk preču saturošās kategorijas augšā.
--
-- SQL KODS:
-- Raksti kodu zem šīs rindas (nelieto -- koda priekšā).





--
-- UZDEVUMA BEIGAS 18
-- ===========================================================================================


-- ###########################################################################################
-- D. Papildu datu analīze  (10 punkti)
-- ###########################################################################################

-- ===========================================================================================
-- UZDEVUMS 19  |  4 punkti
-- -------------------------------------------------------------------------------------------
-- Parādi tās preces, kuru pamatcena ir lielāka par visu preču vidējo pamatcenu. Rezultātā jābūt
-- preces nosaukumam un cenai, sākot ar dārgāko.
--
-- SQL KODS:
-- Raksti kodu zem šīs rindas (nelieto -- koda priekšā).





--
-- UZDEVUMA BEIGAS 19
-- ===========================================================================================

-- ===========================================================================================
-- UZDEVUMS 20  |  3 punkti
-- -------------------------------------------------------------------------------------------
-- Atrodi visus klientus, kuri nav veikuši nevienu pasūtījumu. Parādi identifikatoru, vārdu un
-- uzvārdu.
--
-- SQL KODS:
-- Raksti kodu zem šīs rindas (nelieto -- koda priekšā).





--
-- UZDEVUMA BEIGAS 20
-- ===========================================================================================

-- ===========================================================================================
-- UZDEVUMS 21  |  3 punkti
-- -------------------------------------------------------------------------------------------
-- Atrodi valstis, kurās ir reģistrēts vismaz viens piegādātājs. Katras valsts nosaukumu parādi
-- tikai vienu reizi, alfabētiskā secībā.
--
-- SQL KODS:
-- Raksti kodu zem šīs rindas (nelieto -- koda priekšā).





--
-- UZDEVUMA BEIGAS 21
-- ===========================================================================================


-- ###########################################################################################
-- E. Jaunu tabulu un ierakstu pārvaldība  (20 punkti)
-- ###########################################################################################

-- ===========================================================================================
-- UZDEVUMS 22  |  8 punkti
-- -------------------------------------------------------------------------------------------
-- Veikala datubāzē izveido jaunu klientu apkalpošanas programmu uzskaiti no divām tabulām.
-- Pirmā tabula kd_programmas: automātisks unikāls id; obligāts, neatkārtojams nosaukums līdz 70
-- zīmēm; aktivitātes pazīme ar noklusēto vērtību 1; obligāts izveides datums. Otrā tabula
-- kd_pieteikumi: automātisks unikāls id; obligāta atsauce uz programmu; obligāta atsauce uz
-- esošu veikala klientu; obligāts pieteikšanās datums; izvēles piezīme līdz 150 zīmēm. Vienu
-- klientu vienai programmai drīkst pieteikt tikai vienreiz. Nedrīkst izdzēst programmu vai
-- klientu, kam ir pieteikumi.
--
-- SQL KODS:
-- Raksti kodu zem šīs rindas (nelieto -- koda priekšā).





--
-- UZDEVUMA BEIGAS 22
-- ===========================================================================================

-- ===========================================================================================
-- UZDEVUMS 23  |  4 punkti
-- -------------------------------------------------------------------------------------------
-- Jaunajā programmu uzskaitē ievadi programmas «VIP aprūpe», «Garantijas konsultācija» un
-- «Preču izvēles palīdzība», katrai izveides datums 2026-11-01. Reģistrē četrus pieteikumus: 1.
-- klients — VIP aprūpe (2026-11-01); 2. klients — VIP aprūpe (2026-11-02); 3. klients —
-- Garantijas konsultācija (2026-11-03); 3. klients — Preču izvēles palīdzība (2026-11-04).
-- Pārbaudi, ka ir trīs programmas un četri pieteikumi.
--
-- SQL KODS:
-- Raksti kodu zem šīs rindas (nelieto -- koda priekšā).





--
-- UZDEVUMA BEIGAS 23
-- ===========================================================================================

-- ===========================================================================================
-- UZDEVUMS 24  |  2 punkti
-- -------------------------------------------------------------------------------------------
-- Nomaini programmas «Garantijas konsultācija» nosaukumu uz «Garantijas atbalsts». Pārējos
-- ierakstus nemaini.
--
-- SQL KODS:
-- Raksti kodu zem šīs rindas (nelieto -- koda priekšā).





--
-- UZDEVUMA BEIGAS 24
-- ===========================================================================================

-- ===========================================================================================
-- UZDEVUMS 25  |  4 punkti
-- -------------------------------------------------------------------------------------------
-- Tabulai kd_pieteikumi pievieno neobligātu tālruņa lauku talrunis (līdz 20 zīmēm). Pārdēvē to
-- par kontakttalrunis un palielini atļauto garumu līdz 30 zīmēm. Pievieno arī pagaidu_piezime
-- (līdz 50 zīmēm) un pēc tam šo pagaidu lauku noņem. Saglabā visus pieteikumu ierakstus.
--
-- SQL KODS:
-- Raksti kodu zem šīs rindas (nelieto -- koda priekšā).





--
-- UZDEVUMA BEIGAS 25
-- ===========================================================================================

-- ===========================================================================================
-- UZDEVUMS 26  |  1 punkti
-- -------------------------------------------------------------------------------------------
-- Izdzēs tikai 3. klienta pieteikumu programmai «Preču izvēles palīdzība». Pārbaudi, ka pārējie
-- trīs pieteikumi ir saglabāti.
--
-- SQL KODS:
-- Raksti kodu zem šīs rindas (nelieto -- koda priekšā).





--
-- UZDEVUMA BEIGAS 26
-- ===========================================================================================

-- ===========================================================================================
-- UZDEVUMS 27  |  1 punkti
-- -------------------------------------------------------------------------------------------
-- Mēģini reģistrēt pieteikumu programmai «VIP aprūpe» ar neeksistējošu klienta identifikatoru
-- 999999. Saglabā vai pieraksti saņemto kļūdu un paskaidro, kādēļ ieraksts netika pievienots.
-- Nederīgo ierakstu datubāzē neatstāj.
--
-- RAKSTISKA ATBILDE:
-- Kļūdas paziņojums: 
-- Kāpēc ierakstu nevar pievienot: 
--
-- SQL KODS:
-- Izpildāms kļūdains vaicājums šajā failā nav jāatstāj.
-- Ja vēlies saglabāt pārbaudīto vaicājumu, ieraksti to komentārā:
--
--
-- UZDEVUMA BEIGAS 27
-- ===========================================================================================


-- ###########################################################################################
-- F. Veiktspēja, drošība un darījumi  (8 punkti)
-- ###########################################################################################

-- ===========================================================================================
-- UZDEVUMS 28  |  3 punkti
-- -------------------------------------------------------------------------------------------
-- Izpēti, kā sistēma meklētu pieteikumus pēc pieteikšanās datuma, izmantojot vienu konkrētu
-- datumu, piemēram, 2026-11-01. Uzlabo iespēju veikt šādu meklēšanu un atkārtoti apskati
-- izpildes plānu. Pieraksti, kas plānā mainījās vai kādēļ nelielai tabulai atšķirība var nebūt
-- redzama.
--
-- RAKSTISKA ATBILDE:
-- Izpildes plāna novērojumi pirms/pēc: 
--
-- SQL KODS:
-- Raksti kodu zem šīs rindas (nelieto -- koda priekšā).





--
-- UZDEVUMA BEIGAS 28
-- ===========================================================================================

-- ===========================================================================================
-- UZDEVUMS 29  |  2 punkti
-- -------------------------------------------------------------------------------------------
-- Veic izmēģinājumu: uz laiku atzīmē programmu «VIP aprūpe» kā neaktīvu, apskati izmaiņu, pēc
-- tam to atcel tā, lai programma atkal būtu aktīva. Fiksē vērtību pirms un pēc atcelšanas.
--
-- RAKSTISKA ATBILDE:
-- Sākotnējā vērtība: 
-- Vērtība pēc atcelšanas: 
--
-- SQL KODS:
-- Raksti kodu zem šīs rindas (nelieto -- koda priekšā).





--
-- UZDEVUMA BEIGAS 29
-- ===========================================================================================

-- ===========================================================================================
-- UZDEVUMS 30  |  2 punkti
-- -------------------------------------------------------------------------------------------
-- Atzīmē programmu «Preču izvēles palīdzība» kā neaktīvu un saglabā izmaiņu galīgi. Atkārtoti
-- pārbaudot ierakstu, vērtībai jāpaliek 0.
--
-- SQL KODS:
-- Raksti kodu zem šīs rindas (nelieto -- koda priekšā).





--
-- UZDEVUMA BEIGAS 30
-- ===========================================================================================

-- ===========================================================================================
-- UZDEVUMS 31  |  1 punkti
-- -------------------------------------------------------------------------------------------
-- Īsi paskaidro, ar ko atšķiras šīs četras darbības: (a) viena konkrēta ieraksta izdzēšana; (b)
-- visu tabulas ierakstu izdzēšana, saglabājot tabulu; (c) tabulas pilnīga iztukšošana ar
-- numerācijas atiestatīšanu; (d) pašas tabulas izdzēšana kopā ar struktūru. Šīs darbības neveic
-- ar veikala sākotnējiem datiem.
--
-- RAKSTISKA ATBILDE:
-- a) 
-- b) 
-- c) 
-- d) 
--
-- UZDEVUMA BEIGAS 31
-- ===========================================================================================

-- DARBA BEIGAS
