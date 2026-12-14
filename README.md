# Komplex tanszéki folyamatok automatizálása (n8n + DaviCal + PostgreSQL)

Szakdolgozati melléklet – Szegedi Tudományegyetem, Informatikai Intézet (2026)  
**Készítette:** Sándor Ferenc (Gazdaságinformatika BSc)  
**Témavezető:** Dr. Balogh Gergő

## Rendszerarchitektúra

A projekt egy UX-alapú igényfelmérésre és BPMN folyamatmodellezésre épülő, önkiszolgáló teremfoglaló prototípus megvalósítását tartalmazza:

 **n8n (Docker konténerben):** Központi munkafolyamat-vezérlés (Orchestration), webes űrlapok kiszolgálása, ütközésvizsgálat és HTML e-mail generálás.
 **PostgreSQL (host szerveren):** A termek kapacitásadatainak tárolása (`booking_system.rooms`), valamint a DaviCal háttéradatbázisa.
 **DaviCal (host szerveren):** Nyílt szabványú CalDAV naptárszerver a foglalások tárolására és kliensoldali (pl. Thunderbird) szinkronizálására.
 A prototípus a https://sandorferencpr.hu:5678/form/e34fad5b-594b-456a-81f6-2659472ac710 linken érhető el.

## Mappák tartalma

 `/docker` – Az n8n konténer `docker-compose.yml` konfigurációja.
 `/database` – A `booking_system` séma és a teremkapacitásokat tároló `rooms` tábla létrehozó és mintaadatokat betöltő SQL szkriptjei (`setup.sql`, `schema_and_seed.sql`, `booking_system.rooms.sql`).
 `/workflow` – Az importálható n8n munkafolyamat (`teremfoglalas_workflow.json`) és az elkészült BPMN folyamatmodellek (`as_is_folyamat.bpmn`, `to_be_folyamat.bpmn`, `fejlesztesi_folyamat.bpmn`).
 `/docs` – A kutatási és validációs szakaszban használt Google Forms kérdőívek (a tanszéki dolgozók anonimitása érdekében a belső felmérések egyedi válaszai nélkül).
