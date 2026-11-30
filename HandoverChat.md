# Trainuvo – Chat-Übergabe

Stand: 30.11.2026. Aktuelles Projekt: native iOS-/iPadOS-Krafttrainings-App, Repository `gooflo/Trainuvo`, Branch `main`.

## Startprompt für einen neuen Chat

> Wir arbeiten an Trainuvo weiter. Bitte lies alle Markdown-Dateien im Repository, insbesondere HandoverChat.md, prüfe den aktuellen Stand und setze unsere Arbeit dort fort.

## Versions- und Release-Stand

| Stand | Version / Referenz |
| --- | --- |
| Interne Entwicklung | 0.25.1 |
| Nächster TestFlight-Upload | 1.0.0 (17), sofern Build 17 noch frei |
| Letzter bestätigter Upload | 1.0.0 (16), intern 0.23.0 |
| Letzter bestätigter Release-Tag | v0.23.0, Commit `52e705dda3ad632a2ec097322c676b6346976516` |
| Letzter fachlicher Commit | `663cbcca695b95b4ecadb691508d74dead406c21` – Tagesnotiz einmal pro Datum |
| Öffentlicher App Store | Noch nicht veröffentlicht |

Build 16 wurde durch Florian bestätigt. Build 17 bislang nicht als hochgeladen bestätigt. TestFlight zunächst nur eigener Test; keine weitere Verteilung oder öffentliche Veröffentlichung ohne gesonderte Freigabe.

## Zuletzt bearbeitet

- t52: 0.24.0 – CSV-Import/-Export von Tagesnotizen, auch reine Notiztage und Nachimport zu vorhandenen Trainings. Konflikte ausdrücklich entscheiden; keine stillen Überschreibungen. Altes CSV-Format lesbar.
- t59: 0.25.0 – Notiz-Plus neben Trainings auch bei leerer Liste, frei wählbares Datum, vorhandene Notiz bearbeitbar. Modell V4 unverändert.
- 0.25.1: CSV exportiert Tagesnotizen nur einmal in der ersten Zeile des jeweiligen Datums. Alle Datenfelder werden gequotet, enthaltene Anführungszeichen verdoppelt; reine Notizzeilen haben nur Datum und Notiz, keine Trainings-ID.
- Persönliche Trainingshistorie: aktualisierte Datei `Trainuvo_Import_korrigiert.csv` in Florians ChatGPT-Dateien (nicht im Git-Repository). 1.705 ursprüngliche Satzgruppen unverändert, 159 Notiztage, davon 46 reine Notizzeilen. Alle ursprünglichen Notizeinträge zugeordnet. Import auf dem Gerät noch nicht bestätigt.

## Aufgaben

| ID | Prio | Status |
| --- | ---: | --- |
| t52 | 3 | Umgesetzt, CSV-Import-/Export-Abnahme ausstehend |
| t59 | – | Umgesetzt, Simulator-/Geräteabnahme ausstehend |
| t45 | 5 | Öffentliche App-Store-Veröffentlichung noch offen |
| t57 | 5 | UI-Tests zurückgestellt |
| t24 | 9 | Zweisprachigkeit zurückgestellt |

t50 abgeschlossen; t51/t58 Wischen gut, Zoom vorläufig akzeptiert. Weitere historische ausstehende Validierungen siehe Todo.md.

## Nächster Schritt

In Xcode main pullen, Cmd+B und Cmd+U; gezielt TrainingCSVImportTests und TrainingDayNoteTests. Reine Notiztage neu anlegen (auch leere App, früheres Datum), Datumswechsel/Abbruch prüfen. Persönliche aktualisierte CSV auf vorhandenem Bestand importieren: identische Trainings nicht duplizieren, Tagesnotizen und reine Notiztage kontrollieren; exportierte CSV prüfen (einmal je Tag, leere restliche Felder, Quoting). Bei Konflikten ausdrücklich auswählen. Danach Build 17 auf Verfügbarkeit prüfen, Florian taggt und pusht nach Abnahme; TestFlight-Upload erst nach Abstimmung. Kein CloudKit-Schemawechsel erforderlich. Keine offenen Änderungsaufträge außer dieser Abnahme.

## Maßgebliche Unterlagen

- [AGENTS.md](AGENTS.md), [AGENTS_general.md](AGENTS_general.md) – Projekt- und Arbeitsregeln
- [README.md](README.md), [DeveloperDocu.md](DeveloperDocu.md), [Changelog.md](Changelog.md)
- [Todo.md](Todo.md) – maßgeblicher Aufgabenstatus
- [AppStoreRelease.md](AppStoreRelease.md) – Release- und Upload-Referenz

Bei neuem Chat zuerst alle relevanten Markdown-Dateien und den aktuellen Remote-Stand prüfen. Dieser Snapshot ersetzt diese Quellen nicht.
