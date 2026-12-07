# Trainuvo – Chat-Übergabe

Stand: 07.12.2026. Aktuelles Projekt: native iOS-/iPadOS-Krafttrainings-App, Repository `gooflo/Trainuvo`, Branch `main`.

## Startprompt für einen neuen Chat

> Wir arbeiten an Trainuvo weiter. Bitte lies alle Markdown-Dateien im Repository, insbesondere HandoverChat.md, prüfe den aktuellen Stand und setze unsere Arbeit dort fort.

## Versions- und Release-Stand

- **Interne Entwicklungsversion** 0.27.0.
- **TestFlight** 1.0.0 (20), intern 0.27.0. Am 07.12.2026 erfolgreich hochgeladen, Verarbeitung begonnen. Für den eigenen Test vorgesehen. Geprüfter Tag v0.27.0 auf `8192b499cdb97ef230195b06a5f74a8a6d656cad`.
- **Öffentlicher App Store** noch nicht veröffentlicht.

Letzter fachlicher Commit: `8192b499cdb97ef230195b06a5f74a8a6d656cad` – Trainingstage je Übung und Arbeitsgewicht auf Startkarten. Weitere Testgruppen und die öffentliche Veröffentlichung bleiben separat freizugeben.

## Zuletzt bearbeitet

- t62: Die Anzahl der Trainingstage öffnet „Trainingstage je Übung“. Die Ansicht verwendet die Kalendertage der Tagesübersicht, zählt jede Übung pro Tag einmal und berücksichtigt ausgeblendete Übungen. Signierter Xcode-Build und 80 Unit-Tests auf dem iPhone 17 Pro Max (iOS 27.2) erfolgreich. Die Sichtprüfung steht aus. Umsetzung nach TestFlight-Build 19.

- Die Prozentzahl auf Zielkarten geht von 50 % bis 100 % stufenlos von der System-Textfarbe in Grün über. Signierter Xcode-Build und 79 Unit-Tests auf dem iPhone 17 Pro Max (iOS 27.2) erfolgreich. Die Sichtprüfung in Hell und Dunkel steht aus.

- t63: Startkarten ohne Ziel zeigen das letzte Trainingsergebnis. Kraftkarten mit oder ohne Ziel zeigen dafür einheitlich das Arbeitsgewicht, bei wenig Platz in der zweiten Zeile. Signierter Xcode-Build und 80 Unit-Tests auf dem iPhone 17 Pro Max (iOS 27.2) erfolgreich. Die Sichtprüfung steht aus. Umsetzung nach TestFlight-Build 19.

- Die lokalen Dokumentationsanpassungen wurden mit GitHub abgeglichen. Die Aufgaben t62 und t63 sind mit eigenen Kennungen erfasst.

- Gemeinsamer Arbeitsablauf für lokalen Codex und ChatGPT Work vereinbart und in `AGENTS_general.md` dokumentiert: GitHub als gemeinsame Basis, Remote-/Arbeitsbaumprüfung vor Änderungen, keine parallele Bearbeitung derselben Dateien, Work für Ideen und kleinere Änderungen, lokale Validierung und Releases bevorzugt in Codex. Offene Prüfungen und Übergaben im Repository festhalten; Release-Kurzbefehle unverändert.

- Die gemeinsame Git-Regel nennt Pull-Schritte nur, wenn der Änderungscommit in der Arbeitskopie für den Test noch fehlt.

- Die nächste TestFlight-Buildnummer ergibt sich bei eindeutiger Historie aus dem Release-Protokoll. Bei Unklarheiten fragt Codex nach. Diese Regel ist mit Cashuvo abgestimmt.

- Gemeinsame Regeln mit Cashuvo abgeglichen. Versionsübersichten sind Stichpunktlisten. Bei erfolgreichem TestFlight-Upload gilt die Verteilung an die vorgesehene Testgruppe als Regelfall. Konkrete Abweichungen werden ausgewiesen.

- Simulator-Builds und Tests verwenden laut [AGENTS.md](AGENTS.md#entwicklung-und-git) die normale Xcode-Signierung. Ein Lauf mit deaktivierter Signierung stürzte beim CloudKit-Start des Testhosts ab. Mit regulärer Signierung liefen alle 78 Unit-Tests.

- t61: Die Tagesübersicht verwendet eine separate SwiftData-Abfrage für gespeicherte Satzgruppen und übergibt Anzeigewerte an die Trainingszeilen. Trainings bleiben bei fehlender Arbeitsgruppe sichtbar. Korrektur in 0.26.2 für TestFlight-Build 19. Florian hat die Geräteprüfung am 07.12.2026 bestätigt.

- `AGENTS_general.md` ist mit Cashuvo abgeglichen. Die TestFlight- und App-Store-Ankündigungen folgen den gemeinsamen Überschriften und Referenzständen. Der Trainuvo-Schlusssatz für TestFlight bleibt dokumentiert. Der Abgleich wurde anhand der Markdown-Diffs und eines bytegenauen Dateivergleichs geprüft.

- Der Abschnitt [Codex-spezifischer Entwicklungs- und Release-Prozess](AGENTS_general.md#codex-spezifischer-entwicklungs--und-release-prozess) definiert die fünf Kurzbefehle, die Tag-Zuständigkeit und die Fortsetzung nach Fehlern. Die Regeländerung ändert keine Versionswerte.

- t60: 0.26.0 zeigt rechts neben „Trainings“ die Anzahl der lokalen Kalendertage mit mindestens einem Training. Reine Notiztage zählen nicht. Florian hat die Anzeige am 01.12.2026 in Xcode verifiziert. App-Build und 77 Unit-Tests auf iPhone 15 (iOS 27.2) erfolgreich. Eine bestehende CSV-Testassertion wurde für den Swift-Compiler umformuliert. Abnahmestand 0.26.1.

- `AGENTS.md` bündelt den Einstieg für neue Chats in Codex und ChatGPT Work. Dort stehen die Lesereihenfolge und die Vorgabe, zusätzliche aufgabenrelevante `AGENTS*.md`-Dateien einzulesen.
- Lokaler Debug-Build mit Xcode 27.2 für iPhone 15 (iOS 27.2) erfolgreich. Simulator- und Testabnahmen stehen weiterhin aus.
- t52: 0.24.0 – CSV-Import/-Export von Tagesnotizen, auch reine Notiztage und Nachimport zu vorhandenen Trainings. Konflikte ausdrücklich entscheiden; keine stillen Überschreibungen. Altes CSV-Format lesbar.
- t59: 0.25.0 – Notiz-Plus neben Trainings auch bei leerer Liste, frei wählbares Datum, vorhandene Notiz bearbeitbar. Modell V4 unverändert.
- 0.25.1: CSV exportiert Tagesnotizen nur einmal in der ersten Zeile des jeweiligen Datums. Alle Datenfelder werden gequotet, enthaltene Anführungszeichen verdoppelt; reine Notizzeilen haben nur Datum und Notiz, keine Trainings-ID.
- Persönliche Trainingshistorie: aktualisierte Datei `Trainuvo_Import_korrigiert.csv` in Florians ChatGPT-Dateien (nicht im Git-Repository). 1.705 ursprüngliche Satzgruppen unverändert, 159 Notiztage, davon 46 reine Notizzeilen. Alle ursprünglichen Notizeinträge zugeordnet. CSV-Notizimport durch Florian als funktionierend bestätigt.

## Aufgaben

| ID | Prio | Beschreibung | Status |
| --- | ---: | --- | --- |
| t62 | 3 | Detailansicht mit Trainingstagen je Übung | Sichtprüfung von Einstieg, Sortierung, leerer Ansicht und Zurücknavigation auf iPhone und iPad ausstehend |
| t63 | 3 | Letztes Ergebnis auf Startkarten ohne Ziel und neben dem Zielprozent | Sichtprüfung der beiden Gewichtspositionen sowie Bearbeiten/Löschen und Zielwechsel auf iPhone und iPad ausstehend |
| t45 | 5 | Öffentliche App-Store-Veröffentlichung | Noch zu bearbeiten |
| t57 | 5 | UI-Tests auf Laufzeit und Zuverlässigkeit prüfen | Zurückgestellt |
| t24 | 9 | Zweisprachigkeit Deutsch und Englisch | Zurückgestellt |

t52, t53, t54, t55, t56 und t59 am 30.11.2026 durch Florian abgenommen. t50 abgeschlossen; t51/t58 Wischen gut, Zoom vorläufig akzeptiert. Weitere historische ausstehende Validierungen siehe Todo.md.

## Nächster Schritt

Der signierte Simulator-Build und 80 Unit-Tests für 0.27.0 / 1.0.0 (20) waren am 07.12.2026 erfolgreich. Versionswerte im Simulator-Bundle und im Release-Archiv geprüft. Push von Commit und Tag, Archivierung, Validierung und Upload abgeschlossen. Sobald Build 20 für den eigenen Test bereitsteht, die Sichtprüfung für t62 und t63 durchführen.

## Maßgebliche Unterlagen

- [AGENTS.md](AGENTS.md), [AGENTS_general.md](AGENTS_general.md) – Projekt- und Arbeitsregeln
- [README.md](README.md), [DeveloperDocu.md](DeveloperDocu.md), [Changelog.md](Changelog.md)
- [Todo.md](Todo.md) – maßgeblicher Aufgabenstatus
- [AppStoreRelease.md](AppStoreRelease.md) – Release- und Upload-Referenz
