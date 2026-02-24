### Sveučilište Jurja Dobrile u Puli

### Prijediplomski sveučilišni studij Informatika

### Kolegij: Baze Podataka 2


<p>
  <img src="https://fipu.unipu.hr/_pub/themes_static/unipu2020/fipu/icons/fipu_hr.png" alt="FIPU logo" width="500">
</p>
<br><br>


# Projekt - Upravljanje proizvodnjom lijekova u farmaceutskoj tvrtki

**Ime i prezime studenta:** Igor Pavlić  
**JMBAG:** 0069012453  


**22. Siječnja 2026.**

<div style="page-break-after: always"></div>

## Sažetak

Cilj ovog projekta je razviti sustav baze podataka za upravljanje proizvodnjom lijekova u farmaceutskoj tvrtki. Sustav omogućuje praćenje sirovina, proizvodnih aktivnosti, zaposlenika, zaliha i troškova. Baza podataka implementirana je u MySQL-u te sadrži 10 tablica, poglede, procedure, okidače i transakcije.

## 1. Uvod

Farmaceutska industrija zahtijeva precizno upravljanje podacima o proizvodnji i zalihama. Ovaj projekt omogućuje jednostavno praćenje ključnih elemenata poput kategorija lijekova, dobavljača, proizvodnih procesa, kontrole kvalitete i skladištenja. Sustav je dizajniran za efikasno upravljanje troškovima i optimizaciju proizvodnih procesa.

## 2. Struktura baze podataka

Baza podataka sastoji se od sljedećih tablica:

- **Kategorija** - podaci o kategorijama lijekova (analgetici, antibiotici, vitamini)
- **Lijek** - osnovne informacije o lijekovima, uključujući naziv, oblik i cijenu
- **Dobavljač** - informacije o dobavljačima sirovina s kontakt podacima
- **Sastojak** - podaci o sirovinama potrebnim za proizvodnju lijekova
- **Sastojak_Lijek** - povezuje lijekove sa sastojcima i potrebnim količinama
- **Zaposlenik** - podaci o zaposlenicima, njihovim pozicijama i plaćama
- **Proizvodnja** - evidencija proizvodnih serija s brojem serije i statusom
- **Kontrola** - podaci o kontroli kvalitete proizvedenih serija
- **Lokacija** - informacije o lokacijama skladišta
- **Skladište** - podaci o skladištenim količinama gotovih proizvoda

## 3. ERD (Entitetsko-relacijski dijagram)

ERD prikazuje glavne entitete i njihove međusobne veze. Dijagram je osmišljen kako bi vizualizirao strukturu baze podataka i relacije između tablica.

### Glavni entiteti i relacije

1. **Kategorija → Lijek (One to Many)**
   - Opis veze: Jedna kategorija može sadržavati više lijekova, ali svaki lijek pripada samo jednoj kategoriji.
   - Primarni ključ: Kategorija.id_kategorija
   - Strani ključ: Lijek.id_kategorija

2. **Lijek → Proizvodnja (One to Many)**
   - Opis veze: Svaka proizvodnja odnosi se na jedan lijek, ali jedan lijek može imati više proizvodnih serija.
   - Primarni ključ: Lijek.id_lijek
   - Strani ključ: Proizvodnja.id_lijek

3. **Zaposlenik → Proizvodnja (One to Many)**
   - Opis veze: Jedan zaposlenik može biti odgovoran za više proizvodnih serija, ali svaka proizvodnja ima samo jednog odgovornog zaposlenika.
   - Primarni ključ: Zaposlenik.id_zaposlenik
   - Strani ključ: Proizvodnja.id_zaposlenik

4. **Dobavljač → Sastojak (One to Many)**
   - Opis veze: Jedan dobavljač može opskrbljivati više različitih sastojaka, ali svaki sastojak dolazi od samo jednog dobavljača.
   - Primarni ključ: Dobavljac.id_dobavljac
   - Strani ključ: Sastojak.id_dobavljac

5. **Lijek ↔ Sastojak (Many to Many)**
   - Opis veze: Jedan lijek koristi više različitih sastojaka, a jedan sastojak može biti korišten u više lijekova. Veza je ostvarena pomoću tablice Sastojak_Lijek.
   - Primarni ključevi: Lijek.id_lijek → Sastojak_Lijek.id_lijek, Sastojak.id_sastojak → Sastojak_Lijek.id_sastojak

6. **Proizvodnja → Kontrola (One to Many)**
   - Opis veze: Jedna proizvodna serija može imati više kontrola kvalitete, ali svaka kontrola se odnosi na samo jednu seriju.
   - Primarni ključ: Proizvodnja.id_proizvodnja
   - Strani ključ: Kontrola.id_proizvodnja

7. **Zaposlenik → Kontrola (One to Many)**
   - Opis veze: Jedan zaposlenik može izvršiti više kontrola kvalitete, ali svaku kontrolu izvršava samo jedan zaposlenik.
   - Primarni ključ: Zaposlenik.id_zaposlenik
   - Strani ključ: Kontrola.id_zaposlenik

8. **Proizvodnja → Skladište (One to Many)**
   - Opis veze: Jedna proizvodna serija može biti pohranjena u više skladišta, ali svaka stavka u skladištu odnosi se na samo jednu seriju.
   - Primarni ključ: Proizvodnja.id_proizvodnja
   - Strani ključ: Skladište.id_proizvodnja

9. **Lokacija → Skladište (One to Many)**
   - Opis veze: Jedna lokacija može imati više skladišnih stavki, ali svaka stavka pripada samo jednoj lokaciji.
   - Primarni ključ: Lokacija.id_lokacija
   - Strani ključ: Skladište.id_lokacija

![ERD](./ERD.png)

<div style="page-break-after: always"></div>

## 4. Komponente projekta

### 4.1 Indeksi

Za optimizaciju baze podataka stvoreni su indeksi na ključnim poljima:

- `idx_proizvodnja_datum` - indeks na stupac datum u tablici Proizvodnja
- `idx_lijek_kategorija` - indeks na stupac id_kategorija u tablici Lijek

### 4.2 Pogledi

Implementirani su sljedeći pogledi:

- **v_pregled_proizvodnje** - prikazuje osnovne informacije o proizvodnim serijama s nazivom lijeka i voditeljem
- **v_stanje_skladista** - prikazuje trenutno stanje skladišta s lokacijama i količinama
- **v_kontrola_kvalitete** - prikazuje rezultate kontrole kvalitete s podacima o kontrolorima

### 4.3 Procedure

Sljedeće procedure omogućuju rad s bazom podataka:

- **dodaj_proizvodnju** - unosi novu proizvodnu seriju
- **promijeni_status** - mijenja status postojeće proizvodne serije
- **izracunaj_trosak** - računa ukupne troškove proizvodnje na temelju sastojaka

### 4.4 Okidači

Sljedeći okidači osiguravaju ažuriranje podataka:

- **tr_kontrola_kvalitete** - automatski kreira kontrolu kvalitete kad je proizvod gotov
- **tr_provjeri_kolicinu** - provjerava da količina za skladištenje ne prelazi proizvedenu količinu
- **tr_azuriraj_placu** - automatski postavlja minimalnu plaću za voditelje proizvodnje

### 4.5 Transakcije

Implementirane su sljedeće transakcije:

- Kompletan proizvodni proces od narudžbe do skladištenja
- Transfer proizvoda između skladišta

<div style="page-break-after: always"></div>

### 4.6 Obrada podataka

Implementirana je funkcija za izračun troškova:

- **izracunaj_trosak_skladistenja** - računa troškove skladištenja na temelju količine i trajanja

```sql
CREATE FUNCTION izracunaj_trosak_skladistenja(
    p_kolicina INT,
    p_dana_skladistenja INT
) RETURNS DECIMAL(10,2)
BEGIN
    DECLARE v_trosak_po_danu DECIMAL(6,2) DEFAULT 0.50;
    DECLARE v_ukupni_trosak DECIMAL(10,2);
    
    SET v_ukupni_trosak = p_kolicina * v_trosak_po_danu * p_dana_skladistenja / 1000;
    
    RETURN v_ukupni_trosak;
END;
```

### 4.7 Složeni upiti

Implementirano je 5 složenih upita za analizu:

1. **Analiza troškova proizvodnje po lijekovima** - prikazuje troškove sastojaka i ukupnu proizvodnju
2. **Produktivnost zaposlenika** - analizira broj proizvodnji i kontrola po zaposlenicima
3. **Stanje skladišta po lokacijama** - prikazuje distribuciju zaliha geografski
4. **Analiza dobavljača** - vrednuje dobavljače prema vrijednosti nabave
5. **Mjesečni izvještaj proizvodnje** - prikazuje trendove proizvodnje i uspješnost

## 5. Zaključak

Razvijena baza podataka pruža funkcionalan sustav za upravljanje proizvodnim procesima u farmaceutskoj tvrtki. Omogućuje optimizaciju troškova i učinkovito praćenje resursa te je prilagodljiva budućim proširenjima. Sustav je dizajniran s naglaskom na integritet podataka, automatizaciju procesa i detaljno izvještavanje o poslovanju.