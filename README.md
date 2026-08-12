# Multiman

Aplicație web care conectează clienți cu meseriași pentru servicii locale — clienții caută meseriași după specializare, iar meseriașii își creează cont și postează anunțuri cu serviciile pe care le prestează.

Proiect dezvoltat individual în cadrul stagiului de practică **Selir Learning Lab**, ca exercițiu de aprofundare a Programării Orientate pe Obiecte și a dezvoltării web full-stack.

## Funcționalități

- **Autentificare și conturi** — înregistrare, login, resetare/modificare parolă, două tipuri de utilizatori (client și meseriaș), plus panou de administrare
- **Profil utilizator** — editare profil, adăugare adresă, specializări (pentru meseriași)
- **Anunțuri de servicii** — meseriașii pot adăuga, edita, dezactiva și vizualiza anunțuri cu serviciile prestate
- **Căutare și vizualizare** — clienții pot vizualiza și filtra anunțurile disponibile
- **Recenzii** — sistem de evaluare a meseriașilor
- **Documente** — generare/descărcare de documente asociate lucrărilor

## Tehnologii folosite

- **Backend:** Java (Servlets), arhitectură pe entități + DAO
- **Frontend:** JSP, HTML, CSS, JavaScript
- **Bază de date:** MariaDB
- **Server:** Apache Tomcat (aplicație web Java EE, structură `.war`)

## Structură proiect

```
src/main/java/multiman/       → clase Java (entități + acces la date)
  Admin, Client, Mester, Cont, Adresa, Anunt, Lucrare, Recenzie, Specializare
  DatabaseHelper + XxxDatabaseHelper (conexiune și interogări SQL)

src/main/webapp/              → pagini JSP (interfața aplicației)
  login.jsp, procesareInregistrare.jsp, profil.jsp,
  adaugaAnunt.jsp, vizualizareAnunturi.jsp, adminDashboard.jsp, ...
```

## Configurare locală

Aplicația necesită o bază de date MariaDB. Conexiunea se configurează în `DatabaseHelper.java`:

```java
private static final String URL = "jdbc:mariadb://localhost:3306/multiman";
private static final String USER = "your_username";
private static final String PASSWORD = "your_password";
```

Proiectul se rulează pe un server Apache Tomcat (fișier `.war` sau deploy direct din IDE).

## Context

Proiect realizat ca parte a stagiului de practică Selir Learning Lab (2025), axat pe aprofundarea conceptelor de POO și dezvoltare de aplicații web full-stack (front-end HTML/CSS/JS, back-end Java).
