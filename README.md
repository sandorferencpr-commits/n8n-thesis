# Komplex tanszéki folyamatok automatizálása (n8n + DaviCal + PostgreSQL)

Szakdolgozati melléklet, Szegedi Tudományegyetem, Informatikai Intézet (2026)  
Készítette: Sándor Ferenc (Gazdaságinformatika BSc)  
Témavezető: Dr. Balogh Gergő

## Rendszerarchitektúra

A projekt egy UX-alapú igényfelmérésre és BPMN folyamatmodellezésre épülő, önkiszolgáló teremfoglaló prototípus megvalósítását tartalmazza:

n8n (Docker konténerben): Központi munkafolyamat-vezérlés (Orchestration), webes űrlapok kiszolgálása, ütközésvizsgálat és HTML e-mail generálás.
PostgreSQL (host szerveren): A termek kapacitásadatainak tárolása (`booking_system.rooms`), valamint a DaviCal háttéradatbázisa.
DaviCal (host szerveren): Nyílt szabványú CalDAV naptárszerver a foglalások tárolására és kliensoldali (pl. Thunderbird) szinkronizálására.

## Mappák tartalma

`/docker` – Az n8n konténer `docker-compose.yml` és `.env.example` konfigurációja.
`/database` – A teremkapacitásokat tároló PostgreSQL tábla létrehozó SQL szkriptje.
`/workflow` – Az importálható n8n munkafolyamat (`teremfoglalas_workflow.json`), az elkészült BPMN diagramok exportált változatai
`/docs/kerdoivek` – A kutatási fázisban használt Google Forms kérdőívek kérdéssora, az interjúvázlat és a használhatósági tesztforgatókönyvek.