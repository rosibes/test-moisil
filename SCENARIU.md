# Demo Docker — scenariu de prezentare (~20-30 min)

Nivel: cât mai simplu. Obiectiv: să înțeleagă IDEEA de container, nu comenzi.
Ai Docker instalat și merge. Testează tot o dată diseară.

Fișiere în folder: `index.html` (o pagină), `Dockerfile` (rețeta cutiei).

═══════════════════════════════════════════════════════════
PARTEA 1 — Problema (fără laptop, ~5 min)
═══════════════════════════════════════════════════════════

Ce spui:

"Înainte de Docker, hai să vă zic o problemă reală din programare.
Un programator scrie o aplicație pe laptopul lui. La el merge perfect.
O trimite colegului — la coleg NU merge. O pun pe server — pe server NU
merge. De ce? Pentru că fiecare calculator e diferit: unul are o versiune
de program, altul alta, unuia îi lipsește ceva. Fraza asta —
«dar pe calculatorul MEU mergea» — e cel mai vechi banc din IT.

Docker rezolvă fix asta. Ideea e simplă: în loc să sper că aplicația
merge pe fiecare calculator, o pun într-o «cutie» împreună cu TOT ce-i
trebuie ca să funcționeze. Și cutia aia rulează la fel oriunde — pe
laptopul meu, al vostru, pe orice server din lume. Cutia asta se numește
CONTAINER."

Analogie de zis:
"Gândiți-vă la un container de marfă, de pe vapoare. Înainte, marfa se
încărca vraf, diferit de fiecare dată. De când există containerul
standard, orice marfă intră în aceeași cutie și orice vapor, camion sau
macara din lume o poate manevra la fel. Docker face asta cu programele."

═══════════════════════════════════════════════════════════
PARTEA 2 — Ce e Linux (scurt, ~3 min)
═══════════════════════════════════════════════════════════

Ce spui:

"Un lucru înainte să continuăm: aproape toate serverele din lume — cele
care țin internetul pornit — rulează pe Linux, nu pe Windows. Linux e un
sistem de operare, ca Windows, dar făcut pentru servere: stabil, gratuit,
și de obicei fără mouse, doar cu comenzi scrise. Iar containerele Docker
sunt, în esență, niște mini-Linux-uri foarte mici. De-asta veți vedea
acum comenzi scrise, nu butoane."

(Nu intra mai adânc. Atât ajunge pentru ei.)

═══════════════════════════════════════════════════════════
PARTEA 3 — Arăți rețeta: Dockerfile (~4 min)
═══════════════════════════════════════════════════════════

Deschide `Dockerfile` pe ecran mare. Citește-le cele 3 linii importante:

"Asta e o "rețetă" — se numește Dockerfile. Are doar 3 pași:

- FROM nginx:alpine  → «pornește de la o cutie gata făcută, un mini-Linux
  care are deja un program de servit pagini web». Nu construim de la zero.

- COPY index.html ... → «pune pagina mea în cutie».

- EXPOSE 80 → «cutia răspunde pe internet pe portul web standard».

Atât. 3 linii, și am descris o cutie completă care poate rula oriunde."

Arată-le și `index.html` scurt: "asta e pagina, doar un salut și un emoji."

═══════════════════════════════════════════════════════════
PARTEA 4 — LIVE: construiești și pornești cutia (~6 min)
═══════════════════════════════════════════════════════════

Deschide terminalul în folderul demo. Mărește fontul terminalului!

── Comanda 1: construiește cutia ──────────────────────────
    docker build -t salut-liceu .

Ce spui în timp ce rulează:
"Comanda asta CONSTRUIEȘTE cutia după rețetă. Vedeți cum descarcă
mini-Linux-ul și îl împachetează cu pagina mea. La final am o «imagine» —
cutia gata sigilată, gata de pornit."

── Comanda 2: pornește cutia ──────────────────────────────
    docker run -d -p 8080:80 salut-liceu

Ce spui:
"Acum PORNESC cutia. Gata — aplicația rulează. A durat o secundă.
Nu am instalat nimic pe calculatorul meu, n-am configurat nimic manual —
totul e în cutie."

── Arată rezultatul ───────────────────────────────────────
Deschide în browser:  http://localhost:8080

"Uitați — pagina rulează, din interiorul containerului. Tot ce vede
browserul vine din cutia aia."

── Dovada că e o cutie reală ──────────────────────────────
    docker ps

"Comanda asta arată cutiile care rulează acum. Vedeți? E acolo, pornită.
E ca și cum aș avea un mini-calculator separat, izolat, doar pentru
aplicația asta."

═══════════════════════════════════════════════════════════
PARTEA 5 — «Wow»: pornești A DOUA cutie (~3 min)
═══════════════════════════════════════════════════════════

Asta arată superputerea Docker: pornești câte vrei, instant.

    docker run -d -p 8081:80 salut-liceu

"Am pornit ACEEAȘI aplicație încă o dată, pe altă adresă. În 1 secundă.
Deschid și http://localhost:8081 — la fel. Așa funcționează site-urile
mari: când intră milioane de oameni, pornesc sute de copii identice ale
aceleiași cutii, automat. Asta e o parte uriașă din DevOps — să pornești,
oprești și multiplici cutiile astea fără muncă manuală."

═══════════════════════════════════════════════════════════
PARTEA 6 — Legătura cu DevOps (~3 min, închidere)
═══════════════════════════════════════════════════════════

Ce spui:

"Deci ce ați văzut: am luat o aplicație, am pus-o într-o cutie standard
cu tot ce-i trebuie, și cutia aia rulează identic oriunde, pornește
instant și pot face câte copii vreau.

DevOps folosește exact chestia asta ca să ducă aplicațiile de la
programator la voi, utilizatorii: împachetăm aplicația în container, iar
niște roboți o duc automat pe servere, o pornesc, o multiplică când e
nevoie. Fără «pe calculatorul meu mergea», fără instalări manuale, de
fiecare dată la fel. Asta facem noi în DevOps. Întrebări?"

═══════════════════════════════════════════════════════════
CURĂȚENIE (după prezentare)
═══════════════════════════════════════════════════════════
    docker ps          (vezi ce rulează)
    docker stop $(docker ps -q)   (oprește tot)

═══════════════════════════════════════════════════════════
DACĂ TE ÎNTREABĂ (răspunsuri scurte)
═══════════════════════════════════════════════════════════
"Care-i diferența față de o mașină virtuală?" →
  "Ambele izolează aplicații. Diferența: containerul e mult mai mic și
  pornește într-o secundă, pentru că împarte nucleul Linux cu gazda, nu
  simulează un calculator întreg. De-asta poți porni sute."

"De unde vine nginx:alpine?" →
  "Docker are un magazin online de cutii gata făcute, Docker Hub. Iei una
  de bază și adaugi ce vrei tu. Nu începi niciodată de la zero."

"Trebuie să știu Linux ca să folosesc Docker?" →
  "Ajută mult, dar poți începe cu câteva comenzi. Docker chiar te împinge
  să înveți Linux pe parcurs."

Dacă nu știi un răspuns: "Bună întrebare, nu intru în detaliu acum, dar
reținem ideea mare." E perfect ok.
