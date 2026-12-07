# Trainuvo – Chat-Übergabe

Stand: 07.12.2026. Aktuelles Projekt: native iOS-/iPadOS-Krafttrainings-App, Repository `gooflo/Trainuvo`, Branch `main`.

## Startprompt für einen neuen Chat

> Wir arbeiten an Trainuvo weiter. Bitte lies alle Markdown-Dateien im Repository, insbesondere HandoverChat.md, prüfe den aktuellen Stand und setze unsere Arbeit dort fort.

## Versions- und Release-Stand

| Stand | Version / Referenz |
| --- | --- |
| Interne Entwicklung | 0.26.2 |
| Aktueller TestFlight-Upload | 1.0.0 (19), intern 0.26.2, Upload erfolgreich, Verarbeitung gestartet |
| Zuletzt in TestFlight verfügbar | 1.0.0 (18), intern 0.26.1, eigener Test |
| Letzter geprüfter Release-Tag | v0.26.2, Commit `f2ec38b5ed60253273b8d29be77815fd73d3a11d` |
| Letzter fachlicher Commit | `f2ec38b5ed60253273b8d29be77815fd73d3a11d` – Tagesübersicht bei fehlender Arbeitsgruppe stabilisiert |
| Öffentlicher App Store | Noch nicht veröffentlicht |

Florian bestätigt die TestFlight-Veröffentlichung von Build 17. Tag v0.25.1 ist gepusht. TestFlight zunächst nur eigener Test; keine weitere Verteilung oder öffentliche Veröffentlichung ohne gesonderte Freigabe.

## Zuletzt bearbeitet

- Gemeinsamer Arbeitsablauf für lokalen Codex und ChatGPT Work vereinbart und in `AGENTS_general.md` dokumentiert: GitHub als gemeinsame Basis, Remote-/Arbeitsbaumprüfung vor Änderungen, keine parallele Bearbeitung derselben Dateien, Work für Ideen und kleinere Änderungen, lokale Validierung und Releases bevorzugt in Codex. Offene Prüfungen und Übergaben im Repository festhalten; Release-Kurzbefehle unverändert.

- Die gemeinsame Git-Regel nennt Pull-Schritte nur, wenn der Änderungscommit in der Arbeitskopie für den Test noch fehlt.

- Simulator-Builds und Tests verwenden laut [AGENTS.md](AGENTS.md#entwicklung-und-git) die normale Xcode-Signierung. Ein Lauf mit deaktivierter Signierung stürzte beim CloudKit-Start des Testhosts ab. Mit regulärer Signierung liefen alle 78 Unit-Tests.

- t61: Die Tagesübersicht verwendet eine separate SwiftData-Abfrage für gespeicherte Satzgruppen und übergibt Anzeigewerte an die Trainingszeilen. Trainings bleiben bei fehlender Arbeitsgruppe sichtbar. Xcode-Build und 78 Unit-Tests auf dem iPad Pro 11″ (M5), iPadOS 27.2 erfolgreich. Korrektur in 0.26.2 für TestFlight-Build 19.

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

| ID | Prio | Status |
| --- | ---: | --- |
| t61 | 1 | Tagesübersicht robuster implementiert. Gerätevalidierung des iCloud-Abgleichs ausstehend |
| t62 | 3 | Trainingstage je Übung: Detailansicht durch Antippen der Tagesanzahl; Priorität vorgeschlagen |
| t45 | 5 | Öffentliche App-Store-Veröffentlichung noch offen |
| t57 | 5 | UI-Tests zurückgestellt |
| t24 | 9 | Zweisprachigkeit zurückgestellt |

t52, t53, t54, t55, t56 und t59 am 30.11.2026 durch Florian abgenommen. t50 abgeschlossen; t51/t58 Wischen gut, Zoom vorläufig akzeptiert. Weitere historische ausstehende Validierungen siehe Todo.md.

## Nächster Schritt

Priorität 1: t61. Die Tagesübersicht auf iPhone und iPad mit synthetischen Daten und iCloud-Abgleich prüfen. Der symbolisierte Build-18-Stack und der Abnahmeschritt stehen in [Todo.md](Todo.md#t61--absturz-in-der-tagesübersicht-nach-geräteübergreifendem-training-prio-1).

Build 19 wurde am 04.12.2026 mit geprüftem Remote-Tag, signiertem Archiv und 78 erfolgreichen Unit-Tests hochgeladen. Nach der Verarbeitung die vorgesehene Testgruppe hinzufügen und gegebenenfalls zur TestFlight-Prüfung übermitteln. Weitere Testgruppen und die öffentliche Veröffentlichung bleiben separat freizugeben.

## Maßgebliche Unterlagen

- [AGENTS.md](AGENTS.md), [AGENTS_general.md](AGENTS_general.md) – Projekt- und Arbeitsregeln
- [README.md](README.md), [DeveloperDocu.md](DeveloperDocu.md), [Changelog.md](Changelog.md)
- [Todo.md](Todo.md) – maßgeblicher Aufgabenstatus
- [AppStoreRelease.md](AppStoreRelease.md) – Release- und Upload-Referenz
