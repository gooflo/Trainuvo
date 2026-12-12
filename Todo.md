# Trainuvo – Aufgaben und Testbefunde

Neue und zurückgestellte Einträge stehen unter **Open**. Umgesetzte Einträge stehen unter **Done** mit der internen Trainuvo-Version. Ausstehende Prüfungen stehen beim jeweiligen Eintrag.

## Open

### t45 – Öffentliche App-Store-Veröffentlichung (Prio 5)

- Erste öffentliche Veröffentlichung von Trainuvo vorbereiten und gemeinsam durchführen; separat von TestFlight.
- App-Store-Texte, Screenshots, Support-/Datenschutzangaben, App-Informationen und erforderliche Compliance-Angaben vervollständigen. Händlerstatus und vorgesehene Länder einschließlich Deutschland vor Freigabe prüfen.
- Getesteten Build auswählen, App Review und Veröffentlichung begleiten; tatsächliche öffentliche Verfügbarkeit anschließend kontrollieren.
- Öffentlichen Versions-/Buildstand mit interner Version, Tag/Commit und Datum in AppStoreRelease.md dokumentieren. Bisher keine öffentliche Veröffentlichung bestätigt.
- Dieser Eintrag ist eine Planungsaufgabe, noch kein Auftrag zum Einreichen oder Veröffentlichen.

### t57 – UI-Tests auf Laufzeit und Zuverlässigkeit prüfen (Prio 5)

- Status: noch zu bearbeiten; auf Wunsch von Florian zurückgestellt.
- Die wiederholt fehlgeschlagenen Import-Layouttests und die sehr lange Laufzeit der Scroll-/Warte-Suche gemeinsam untersuchen. Tatsächliche Accessibility-Struktur, Elementauswahl, sichtbare Bereiche, Simulatorgröße und Scrollverhalten prüfen.
- Den Test mit sehr großer Schrift vorerst aus dem ausführbaren Testumfang entfernt. Spätere Wiedereinführung erst mit zuverlässigem, kurzem Ablauf abstimmen; große Schrift in der App weiterhin unterstützen.
- Komplexe Einstiegssuche mit bis zu zwölf Drags, Warteprüfungen und Zusatzdiagnose zurückgenommen. Normaler Importtest bleibt mit kurzer Existenzprüfung, maximal einem Einstiegsswipe und unveränderten Dialogprüfungen erhalten. Ein weiterhin fehlgeschlagener Normaltest gilt nicht als behoben oder abgenommen.
- Tests später gezielt überarbeiten und auf dem Mac messen; keine unnötig langen Wiederholungen und kein Verschleiern echter Bedienfehler. Hier mangels Xcode keine Laufzeitmessung oder automatisierte Abnahme.

### t24 – Zweisprachigkeit Deutsch und Englisch (Prio 9, zurückgestellt)

- Auf Wunsch von Florian zurückgestellt. App-Oberfläche, Hilfe und Fehlermeldungen später auf Deutsch und Englisch bereitstellen.

## Done

### t65 – Sichtbare Gewichte skalieren und Ziel grün markieren (Prio 3)

- In 0.27.2 für TestFlight 1.0.0 (22) umgesetzt. Beim Ändern des sichtbaren Zeitraums passt sich die kg-Skala an. Das Ziel erscheint innerhalb der Skala als grüne gestrichelte Linie und außerhalb mit einem Richtungspfeil neben der Zielangabe.
- Signierter Simulator-Build und alle 82 Unit-Tests erfolgreich. Auf dem iPhone 17 Pro Max (iOS 27.2) mit synthetischen Daten geprüft: 60 und 65 kg im sichtbaren Monat, 140 kg außerhalb, grüne Linie bei 63 kg und Pfeil nach oben bei 90 kg. Die Gestenprüfung steht aus. In Xcode auf dem iPhone zu älteren Trainings wischen und hineinzoomen. Die Skala muss den jeweils sichtbaren Werten folgen.

### t64 – Gewichtsdiagramm mit einem Monat öffnen (Prio 3, abgenommen)

- Implementiert in 0.27.1 für TestFlight 1.0.0 (21). Das Gewichtsdiagramm öffnet mit „1 Monat“ und zeigt den kalendarischen Zeitraum bis einschließlich heute.
- Signierter Xcode-Build und alle 80 Unit-Tests auf dem iPhone 17 Pro Max (iOS 27.2) erfolgreich, einschließlich der 13 Diagrammtests.
- Florian hat die Änderung am 11.12.2026 abgenommen.

### t62 – Trainingstage nach Übung auswerten (Prio 3, abgenommen)

- Implementiert in 0.27.0 für TestFlight 1.0.0 (20). Ein Tipp auf die Anzahl öffnet „Trainingstage je Übung“. Pro Übung und lokalem Kalendertag zählt ein Trainingstag. Ausgeblendete Übungen zählen mit. Sortierung nach Tageszahl absteigend, bei Gleichstand alphabetisch.
- Signierter Xcode-Build und alle 80 Unit-Tests auf dem iPhone 17 Pro Max (iOS 27.2) erfolgreich. Der Regressionstest prüft Mehrfachtrainings, mehrere Übungen an einem Tag, Satzgruppen, reine Notiztage, ausgeblendete Übungen und die Sortierung.
- Florian hat t62 am 07.12.2026 auf dem iPhone und dem iPad abgenommen. Prüfschritte in [DeveloperDocu.md](DeveloperDocu.md#trainingstage-auf-der-startseite).

### t63 – Letztes Ergebnis für Übungen ohne Ziel anzeigen (Prio 3, abgenommen)

- Implementiert in 0.27.0 für TestFlight 1.0.0 (20). Startkarten ohne Ziel zeigen das jüngste Ergebnis gemäß dem gespeicherten Übungstyp. Bei Krafttraining steht das Arbeitsgewicht bei einem Ziel neben dem Prozentwert. Bei wenig Platz steht dasselbe Gewicht in einer zweiten Zeile.
- Signierter Xcode-Build und alle 80 Unit-Tests auf dem iPhone 17 Pro Max (iOS 27.2) erfolgreich. Die Regressionstests prüfen die Gewichtsanzeige auf der Karte, die jüngste Auswahl, gleichnamige Übungen und die Anzeige nach einem Typwechsel.
- Florian hat t63 am 07.12.2026 auf dem iPhone und dem iPad abgenommen. Prüfschritte in [DeveloperDocu.md](DeveloperDocu.md#zielkarten-auf-der-startseite).

### t61 – Absturz in der Tagesübersicht nach geräteübergreifendem Training (Prio 1)

- Implementiert in 0.26.2 für TestFlight 1.0.0 (19).
- Befund 04.12.2026: Training auf dem iPhone neu angelegt; beim Wechsel zurück zum iPad Absturzmeldung (iPad16,4, iPadOS 27.2.1, TestFlight 1.0.0 (18), intern 0.26.1). Crash auf Hauptthread: EXC_BREAKPOINT (SIGTRAP), SwiftData `_InvalidFutureBackingData.getValue` während SwiftUI-View-Update. Mit passendem dSYM symbolisiert. `DayTrainingRow.body` ruft `workingGroup` auf; die Sortierung liest `SetGroup.position` und löst den Abbruch aus. Der iCloud-Abgleich ist ein plausibler Auslöser. Wie die Referenz ungültig wurde, bleibt offen. Crashlog mit privaten Daten bleibt außerhalb des Repositorys.
- Die Tagesübersicht lädt gespeicherte Satzgruppen separat und rendert fertige Anzeigewerte. Ein Training bleibt sichtbar, solange seine Arbeitsgruppe in der lokalen Abfrage fehlt. Regressionstest für die nachträglich zugeordnete Arbeitsgruppe mit separaten SwiftData-Kontexten ergänzt.
- Xcode-Build und alle 78 Unit-Tests einschließlich t61 auf dem iPad Pro 11″ (M5) mit iPadOS 27.2 erfolgreich. Der Regressionstest deckt auch den Fall ab, dass das Gruppenergebnis der gespeicherten Zuordnung hinterherläuft.
- Gerätevalidierung am 07.12.2026 durch Florian bestätigt. Prüfszenario: Tagesübersicht am iPad öffnen, iPad inaktiv werden lassen, am iPhone ein Krafttraining mit Aufwärm- und Arbeitsgruppe speichern und zum iPad zurückkehren. Stabilität und Anzeige der richtigen Arbeitsgruppe nach dem Sync prüfen. Mit aktiver iPad-Ansicht sowie nach Bearbeiten und Löschen wiederholen.

| ID | Priorität | Beschreibung | Status |
| --- | ---: | --- | --- |
| t60 | 5 | Anzahl der Trainingstage neben „Trainings“ (0.26.0) | App-Build und 77 Unit-Tests erfolgreich. Verifiziert: Florian hat die Anzeige in Xcode am 01.12.2026 abgenommen (0.26.1). |

### t59 – Reine Tagesnotizen direkt anlegen (0.25.0; abgenommen)

- Abnahme am 30.11.2026: Florian bestätigt den Punkt als erfolgreich verifiziert. Historische Testnotizen bleiben erhalten; ein gesonderter automatisierter Testlauf ist nicht bestätigt.

- Notiz-Plus neben Trainings immer sichtbar. Datum frei wählbar, heute vorbelegt; bestehende Notiz laden. Beim Wechsel zum anderen Datum getrennte Entwürfe erhalten, nur gewählte Notiz speichern. Kein Training oder Übung nötig. Leerer Text nicht speicherbar; Löschen weiterhin nur bestätigt.
- Ursprüngliche Prüfliste: Xcode-Build, TrainingDayNoteTests und Simulatorprüfung (leere App, früheres Datum, Datumswechsel, bestehende Notiz, Abbrechen). Kein Modellwechsel.

### t52 – Tagesnotizen per CSV exportieren und importieren (0.24.0; abgenommen)

- Abnahme am 30.11.2026: Florian bestätigt, dass die Funktion funktioniert. Einzelne automatisierte Testläufe nicht separat bestätigt.

- Neunte Spalte Tagesnotiz, pro Kalendertag dedupliziert; seit 0.25.1 Export nur einmal in erster Zeile des Datums, Regressionstest ergänzt; reine Notizzeilen lassen alle Felder außer Datum und Tagesnotiz leer. Altes Acht- und Vier-Spaltenformat weiterhin importierbar.
- Gesamtexport enthält alle Notiztage, Einzelexport die Notizen der exportierten Trainingstage. Sonderzeichen und Zeilenumbrüche erhalten.
- Notizen separat auswählbar, auch bei identischen Trainings. Konflikte zunächst abgewählt; ausdrückliche Auswahl einer Dateivariante oder vorhandene Notiz behalten. Aktuellen Bestand vor atomarem Save erneut prüfen.
- Ursprüngliche Prüfliste: Xcode-Build, TrainingCSVImportTests, Roundtrip, Notiz-Nachimport, Konfliktwahl und Abbruch im Simulator/auf Gerät. Modell V4 unverändert.

### t50 – Test mit Florians eigenen Trainingsdaten (0.23.0; erledigt)

- Status: erledigt. Florian erklärt t50 am 29.11.2026 ausdrücklich für abgeschlossen.
- Import der korrigierten Trainingsdatei, Export-/Datenvergleich und Wiederimport-/Duplikaterkennung mit den eigenen Trainingsdaten abgenommen. Die vorher noch ausstehende Gesamtvalidierung dieses Todos ist damit abgeschlossen.
- Im geprüften Gesamtexport: 791 übernommene historische Trainings mit sämtlichen Gruppen/Werten unverändert, insgesamt 804 Trainings und 1.730 Satzgruppen einschließlich 13 zusätzlicher Trainings. Drei nicht übernommene historische Zusatzeinträge hatte Florian ausdrücklich als unerheblich akzeptiert; keine Nachbearbeitung erforderlich.
- Vollständig identischer Wiederimport wird erkannt: keine auswählbaren Trainings, Importieren deaktiviert. Persönliche Trainingsdateien bleiben außerhalb des Repositorys.
- Finder-Dateiaustausch über die allgemeine lokale Dateien-Ablage des Simulators war am 28.11.2026 erfolgreich; Anleitung bleibt in DeveloperDocu.md.
- Die gesonderten Todo-Abnahmen für Diagramm/Pinch, Bereichslöschung, Dialogabschluss und UI-Tests werden durch den Abschluss von t50 nicht pauschal mit erledigt.


### t58 – Sichtbare Diagramm-Zeitraumwahl und eigener Von–Bis-Zeitraum (0.23.0; vorläufig abgenommen)

- Status: vorläufig abgenommen. Nach der Bedienfreigabe „passt so“ bestätigt Florian am 29.11.2026 t51/t58 erneut: Wischen ist gut; die noch nicht optimale Zoom-Geste ist vorerst akzeptiert. Kein aktueller Änderungsauftrag.
- Menü-Picker zeigt 1/3/6 Monate, 1 Jahr, Alles oder Eigener Zeitraum. Wischen erhält die Länge und Dropdown-Auswahl. Nur ein Zoom mit tatsächlicher Längenänderung oder eine übernommene eigene Von–Bis-Auswahl wechselt auf Eigener Zeitraum; wirkungsloser Pinch an einer Grenze erhält die Auswahl.
- Von–Bis-Dialog mit Übernehmen/Abbrechen; Datumsbereich unter dem Picker jederzeit editierbar. Entwurf gilt erst nach Übernehmen, beide lokalen Kalendertage exakt einschließlich. Einzelne Sommerzeit-Tage und frühe leere Bereiche unterstützt; umgekehrte/zukünftige Bereiche gesperrt. Voreinstellungen setzen die eigene Achserweiterung zurück.
- Reine Berechnungstests für exakte Tage, Sommerzeit, kurze und ungültige Bereiche ergänzt. Vorläufige Bedienabnahme ist keine pauschale Bestätigung sämtlicher automatisierter oder Sonderfalltests.
- Native Chartgesten erhalten; keine neue Touch-Fläche oder lange UI-Testautomatik. t57 bleibt separat mit Prio 5 zurückgestellt.

### t56 – Exportdialoge nach erfolgreichem Export schließen (0.22.0; abgenommen)

- Abnahme am 30.11.2026: Florian bestätigt den Punkt als erfolgreich verifiziert. Historische Testnotizen bleiben erhalten; ein gesonderter automatisierter Testlauf ist nicht bestätigt.

- Gemeldeten Test-Compilerfehler Cannot use mutating member on immutable value korrigiert: alle mutierenden Zustandsaufrufe aus #expect herausgezogen, Rückgabewerte separat geprüft. Prüfungsumfang/Exportablauf unverändert; ⌘ B/⌘ U erneut ausführen. Hier kein Swift/Xcode, Kompilierung und Tests weiter unbestätigt.

- Florian meldet nach erfolgreichem Datei-Export zwei verbleibende Dialoge. UIActivityViewController lieferte bisher keine Abschlussrückmeldung an die App.
- completionWithItemsHandler auswerten: nur completed ohne Fehler beendet die Kette. Nach Schließen des Teilen-Menüs schließt sich der Dateinamendialog; erst nach dessen onDismiss schließt die Exportansicht. Einstellungen bzw. aufrufende Übungsansicht bleiben geöffnet. Abbrechen behält die Exportbearbeitung, Fehler werden angezeigt.
- Trainingsdaten/Dateiformate unverändert. Reine Zustandslogik berücksichtigt beide Reihenfolgen von Ergebnis und Sheet-Ende, einmaligen Verbrauch sowie alte/doppelte Rückmeldungen. Tests dafür ergänzt.
- Historischer Prüfstand vor der bestätigten Abnahme. Xcode ⌘ B/⌘ U und iPhone/iPad: CSV/TXT/Excel/JSON über In Dateien sichern erfolgreich exportieren, direkte Rückkehr zu Einstellungen bzw. Übung, Datei öffnen, Teilen abbrechen, Dateinamen abbrechen, Wiederholung und Fehler prüfen. Hier nur statische Prüfung, kein Xcode verfügbar. Nachbesserung in laufender 0.22.0, Build 15 unverändert vorgesehen.


### t54 – Importdialoge nach erfolgreichem Import schließen (0.22.0; abgenommen)

- Abnahme am 30.11.2026: Florian bestätigt, dass die Funktion funktioniert. Einzelne automatisierte Testläufe nicht separat bestätigt.

- Gesamt-/Einzelimport schließen ihr Sheet nach erfolgreichem Save automatisch. Zusammenfassung per Callback an Einstellungen/Übungsansicht und einmalige Rückmeldung erst nach onDismiss; bisherige zusätzliche Abschlussansicht entfernt. Aufrufende Ansicht bleibt geöffnet.
- Abbrechen setzt kein Ergebnis, Fehler lassen den Import zur Korrektur offen; kein zusätzlicher Save durch die Rückmeldung. Keine Änderung am CSV-Format oder Modell.
- Historischer Prüfstand vor der bestätigten Abnahme. Xcode ⌘ B/⌘ U und iPhone/iPad: Erfolg, Fehler, Abbrechen, erneutes Öffnen/Importieren und genau eine Zusammenfassung aus beiden Einstiegen prüfen. Hier kein Xcode-/Gerätetest möglich.

### t53 – Trainings in einem Datumsbereich löschen (0.22.0; abgenommen)

- Abnahme am 30.11.2026: Florian bestätigt, dass die Funktion funktioniert. Einzelne automatisierte Testläufe nicht separat bestätigt.

- Einstellungen → Trainings nach Zeitraum löschen: Von–Bis einschließlich beider lokalen Kalendertage, alle Übungen/Typen, Anzahl in Vorschau und Zeitraum/Anzahl in ausdrücklicher Löschbestätigung mit sichtbarem Abbrechen. Leere/ungültige Bereiche gesperrt. iCloud-Löschwirkung angezeigt.
- Isolierter Kontext ohne Autosave, vor Mutation erneuter ID-Vergleich mit Vorschau; bei geändertem Bestand aktualisieren/erneut bestätigen. Ein atomarer Save, Rollback bei Fehler. Trainings/Gruppen entfernen, Übungen, Ziele, Vorlagen, Sichtbarkeit, Reihenfolge, Tagesnotizen und Trainings außerhalb erhalten. Erfolg schließt nur Lösch-Sheet und meldet Anzahl in Einstellungen.
- Synthetische Tests ergänzt: Kalender-/Tagesgrenzen und Sommerzeit, mehrere Übungen/alle Typen, letzte Trainings/Elternerhalt, leere/ungültige Bereiche, Vorschau ohne Mutation, veraltete Vorschau bei gleicher Anzahl, Savefehler und CSV-Wiederimport samt Duplikaterkennung.
- Historischer Prüfstand vor der bestätigten Abnahme. Auf Mac ⌘ B/⌘ U, dann iPhone/iPad mit kleinem zuvor exportiertem Testzeitraum: Abbrechen, bestätigte Anzahl, Löschung, Notiz-/Übungserhalt, Wiederimport und iCloud-Abgleich prüfen. Tests hier mangels Swift/Xcode nicht ausgeführt.


### t55 – Import-/Exportbeschriftungen und sichtbare Aktionen (0.20.1; abgenommen)

- Abnahme am 30.11.2026: Florian bestätigt den Punkt als erfolgreich verifiziert. Historische Testnotizen bleiben erhalten; ein gesonderter automatisierter Testlauf ist nicht bestätigt.

- Aktueller Testumfang in 0.22.0 auf Wunsch vereinfacht: Großschrift-Test und aufwendige Scroll-/Diagnosehelfer entfernt, normale Schrift bleibt kurz geprüft. Weitere Testanalyse unter t57 (Prio 5). Die folgenden Testnotizen dokumentieren die vorherigen Versuche; keine erfolgreiche automatische Abnahme behauptet.

- Erneuter Testbefund und Nachbesserung 0.22.0: Beide Layouttests scheiterten am Einstieg; Florian sah den Button mit großer Schrift teilweise abgeschnitten. Ursache ohne Laufzeit-Accessibility-Baum noch nicht abschließend nachgewiesen. Suche jetzt auf settingsForm begrenzt, Identifikator-/Beschriftungssuche, kleine gezielte Scrollschritte mit Gegenrichtung bei überlaufendem oberen Rand, volle Sichtbarkeit und Antippbarkeit verlangen. Importlabel mehrzeilig ohne feste Höhenbegrenzung. Screenshot, Form-Elementbaum und Schrittprotokoll bei Suchfehler im Xcode-Bericht. Große Schrift nicht deaktiviert; beide Tests erneut ausführen und Button vollständig ins Bild scrollen. Version 0.22.0 wie von Florian bestätigt beibehalten.

- Nachbesserung 0.21.0: Florian bestätigt den manuell vorhandenen Import-Button trotz fehlgeschlagenem Großschrift-UI-Test. Test sucht jetzt vor dem Existenz-/Erreichbarkeitsfehler durch bis zu sechs Scrollschritte mit Warteprüfung, auch nach Abbrechen. Beide Layouttests erneut in Xcode ausführen; automatische Validierung bleibt ausstehend.

- Krafttrainings exportieren (CSV), Krafttrainings importieren (CSV) und Krafttrainings (CSV) als gewünschte Beschriftungen in Einstellungen/Übungsmenü/Formatwahl. Export- und Importhinweise jeweils direkt bei der Aktion; andere Exportformate erhalten.
- Dateinamendialog: Sichern/Exportieren unten, Abbrechen oben. CSV-Import: vollständige Inhaltsüberschrift Krafttrainings aus einer CSV-Datei importieren, kurzer Navigationstitel und feste Importieren-Aktion unten; Abbrechen statt Abbrechen / Cancel. Gültigkeitsprüfung bleibt unverändert, identische Wiederimporte weiterhin gesperrt.
- Punkt 7 geprüft: keine öffentliche API für eine vorgegebene Listenansicht in Apples iOS-Dateiauswahl; Systemdialog beibehalten, Liste kann dort vom Nutzer gewählt werden. Automatisches Schließen nach Erfolg (t54) ist seit 0.22.0 umgesetzt; Gerätevalidierung ausstehend.
- Historischer Prüfstand vor der bestätigten Abnahme. UI-Tests für normale/sehr große Schrift, sichtbare Importaktion nach Scrollen, Abbrechen und erneutes Öffnen ergänzt. Xcode ⌘ B/⌘ U, iPhone/iPad inklusive großer Schrift und Tastatur sowie Datei speichern/Import bestätigen/abbrechen prüfen.
- Build 14 laut Florian bereits erfolgreich hochgeladen; nächste Zuordnung intern 0.20.1 / extern 1.0.0 (15), noch kein Upload bestätigt.

### t51 – Trainingsdaten visualisieren (0.20.0; Gesten bis 0.23.0; vorläufig abgenommen)

- Status: vorläufig abgenommen. Florian bestätigt am 29.11.2026 für t51/t58: Wischen ist gut; die Zoom-Geste ist noch nicht optimal, wird aber vorerst als akzeptabel angenommen. Die zuvor offene manuelle Gestenabnahme ist damit für diese Testrunde abgeschlossen.
- Verbleibende Einschränkung: Bedienkomfort der Zoom-Geste könnte verbessert werden. Aktuell keine weitere Korrektur oder zusätzliche Aufgabe beauftragt.
- Diagramm je Kraftübung: höchstes Arbeitsgewicht je lokalem Kalendertag, Zielwert gestrichelt, Tagesdetails mit allen zugehörigen Trainings, Satzvorgaben und Bewertungen. Aufwärmgruppen bleiben unberücksichtigt; keine kg-Auswertung für Satzübung/Andere.
- Zeitraumauswahl und eigener Von–Bis-Bereich siehe t58. Wischen verschiebt bei gleicher Länge; Zoom verändert den Ausschnitt. Diagrammüberschrift Trainingsverlauf, ohne doppelten Listenheader oder erklärenden Absatz unter dem Chart.
- Die frühere Meldung vollständig ausgefallener Wisch-/Zoomgesten und die spätere noch offene Zoomabnahme sind durch diese Rückmeldung überholt. Technische Korrekturen und frühere Testbefunde bleiben im Changelog dokumentiert.
- Berechnungstests ergänzt; diese Rückmeldung bestätigt keine getrennte Ausführung aller automatisierten Tests, Sommerzeit-/Fehlerfälle oder Accessibility-Prüfungen. Keine Änderungen an Trainingsdaten, Modell V4 oder CloudKit-Schema.

### t49 – Gemeinsamer CSV-Import/-Export mit allen Satzgruppen (0.19.0; Bedienung 0.19.1, Buildkorrektur 0.19.2)

- 0.19.2: Gemeldeten SettingsView-Buildfehler mit expliziter Section-Header-Closure korrigiert. Florian bestätigt am 28.11.2026 anschließend „das funktioniert“; Buildfehler damit behoben. CSV-Roundtrip, vollständige Geräte-/Sync-Abnahme und Upload von Build 14 nicht separat bestätigt.
- 0.19.1: Gesamtexport und CSV-Gesamtimport gemeinsam in Einstellungen unter Import und Export. Export-Symbol von Startseite entfernt, Einzelaktionen im Übungsmenü erhalten. Sichtprüfung beider Einstiege/Abbrechen und Zeitraum-/Dateinamenfluss auf iPhone/iPad ausstehend.

- Acht Spalten mit Trainings-ID, Übung, Datum, Gruppennummer, Satzvorgabe, kg, Arbeitsmarkierung und Bewertung. Alle Gruppen einschließlich 0 kg, Nummerierung/Arbeitsmarkierung streng prüfen. Legacy-Format weiterhin lesbar.
- Export für alle Kraftübungen auf Exportseite und je Übung über Menü, inklusive Zeitraum/Dateinamenwahl. Gesamtimport in Einstellungen mit Namenszuordnung und expliziter Neuanlage; Einzelimport mit Namensabweichungsbestätigung und Mehrübungsdatei-Sperre.
- Vollständige Trainings vergleichen, UUIDs erhalten, erneuten Import überspringen, zusätzliche/abweichende Trainings nur ausdrücklich ergänzen. Isolierter atomarer Save, erneute Prüfung, niemals überschreiben.
- Tests für Legacy/Quotes/Mehrzeilen/0 kg, ungültige Gruppierung, Mehrübungs-Roundtrip einschließlich zwei identischer Trainings mit unterschiedlichen UUIDs, erneuten Import, geänderte Aufwärmgruppen/ID-Konflikte, Namenszuordnung, Datenerhalt ergänzt. Statische Syntax-/Versionsprüfung; Xcode ⌘ B/⌘ U und iPhone-/iPad-Geräteabnahme ausstehend (Dateiwahl, Abbrechen, Namenszuordnung/Neuanlage, Zeitraum/Dateiname, Roundtrip und Zwei-Geräte-Abgleich).
- Intern 0.19.2 / extern 1.0.0 (14) geplant. Modell V4 unverändert, kein Schema-Deployment. Graphen weiterhin nicht umgesetzt.

### t48 – CSV-Dateiimport pro bestehender Kraftübung (0.18.0)

- Historischer erster Implementierungsstand; ab 0.19.0 durch t49 erweitert. Das einfache Format bleibt unterstützt, aktuelle Duplikatprüfung umfasst vollständige Trainings statt nur Arbeitsgruppen.

- Menü … → Trainings importieren: Dateiauswahl, Übungsname und Formatbeschreibung, Vorschau mit Zeilennummern. Format Datum;Sätze;Gewicht;Bewertung, ein Training/eine Arbeitsgruppe je Zeile.
- Semikolon, UTF-8/UTF-16 mit BOM, Anführungszeichen/CRLF, Dezimalkomma/-punkt, optionale endgültige Bewertung --/-/o/+/++. Strikte Datenprüfung, 2 MB/10.000 Trainings. Dateifehler sperren den gesamten Import.
- Identische Arbeitsgruppen samt Tag/Bewertung innerhalb Datei und Datenbestand überspringen. Abweichende Einträge am gleichen Tag nur nach expliziter Auswahl zusätzlich importieren. Bestätigung mit Abbrechen / Cancel; vor Save erneut prüfen. Isolierter Kontext/atomarer Save, kein Überschreiben und keine Modelländerung.
- Tests für Parser, Duplikate, Konfliktfreigabe, wiederholten Import, erhaltene Ziele/Vorlagen/Notizen/andere Übungen und unabhängige ungespeicherte Änderungen ergänzt. Statisch geprüft; Xcode ⌘ B/⌘ U und Geräteprüfung inklusive Datei aus iCloud Drive, Vorschau/Abbrechen, Wiederholungsimport, Fehlerdatei und Zwei-Geräte-Abgleich ausstehend.
- Intern 0.18.0 / extern 1.0.0 (14) geplant. Kein neues Schema. Diagramm und OneNote-Datenkonvertierung nicht Bestandteil dieser Umsetzung.

### t47 – Zweistellige externe Versionierung zurückgenommen (0.17.0; abgeschlossen)

- Die Umstellung auf 1.0 (12) wurde hochgeladen und zunächst abgeschlossen; Tag v0.17.0-build12 zeigt auf ed96d47397ecd985ced9c3fd7143897df9605d16.
- Auf Florians Wunsch wieder dreiteilige externe Versionierung verwenden: nächster Upload 1.0.0 (13), intern unverändert 0.17.0. Projektkonfiguration, Regeln und aktuelle Dokumentation angepasst. Keine weitere Umstellung auf zwei Komponenten geplant.
- Build 12 und bestehende Tags bleiben erhalten. Florian bestätigt am 28.11.2026 den Abschluss der Tag-/Uploadrunde für Build 13. Remote-Tag v0.17.0-build13 geprüft: Commit 26780ada897bc29c3cd0f452ca02fe573281e7d0. Zusätzliche Gerätetests und Testgruppen-Verfügbarkeit nicht separat bestätigt.

### t46 – Separater Zielgewichtsrechner (0.17.0)

- Einstellungen → Zielgewichte berechnen: Körpergewicht in kg eingeben; Kniebeuge 100 %, Press 40 %, Kreuzheben 130 %, Bankdrücken 75 % direkt anzeigen.
- Dezimalkomma/-punkt, positive endliche Eingaben; Anzeige mit maximal zwei Nachkommastellen ohne Rundung auf Hantelscheiben. Körpergewicht als lokale Geräteeinstellung speichern und nach erneutem Öffnen bzw. App-Neustart vorbelegen; keine iCloud-Synchronisierung.
- Übungen und Zielgewichte ausschließlich manuell eintragen; keinerlei automatische Änderung bestehender Daten.
- Abgestimmten Text zur Herkunft der Werte von Work it Training Hamburg und persönliche Empfehlung durch Florian, Entwickler von Trainuvo, unter den Ergebnissen anzeigen. Offizieller Link https://workittraining.de/.
- Hilfe/Dokumentation sowie Tests für vier Faktoren, Dezimaleingaben und ungültige Werte ergänzt. Statische Prüfungen durchgeführt; Xcode-Build/⌘ U, Tastatur/Fertig, Ergebnisdarstellung und Link auf iPhone/iPad ausstehend.
- Build 11 (extern 1.0.0, intern 0.17.0) laut Florian hochgeladen; Build 12 (1.0) ebenfalls hochgeladen, Tag-/Uploadrunde nach Rücknahme der Formatumstellung extern 1.0.0 (13), intern 0.17.0, von Florian abgeschlossen bestätigt. Kein neues Datenmodell/CloudKit-Schema. Nachbesserung: lokale Körpergewichtsspeicherung ergänzt; Wiederöffnen, App-Neustart und Löschen der Eingabe auf dem Gerät prüfen.

### t41 – Bewertung kompakter beschriften (0.16.0)

- Überschrift „Bewertung (sehr schwer ... sehr leicht)“, darunter ausschließlich --, -, o, +, ++ ohne Einzelbeschriftungen. Farben, Auswahlrahmen, Entfernen und VoiceOver-Bedeutung erhalten.
- Statisch geprüft; Xcode-Build und Sichtprüfung für alle Übungstypen, Hell/Dunkel und große Schrift ausstehend.

### t42 – Überschrift Trainings auf der Startseite stärker absetzen (0.16.0)

- Horizontale Trennlinien oberhalb und unterhalb von Trainings mit Abstand und Überschrift für VoiceOver.
- Statisch geprüft; Xcode-Build und Sichtprüfung mit/ohne Trainings ausstehend.

### t43 – Trainingsdatum unter die Satzgruppen verschieben (0.16.0)

- Datum in eigener Section unter Satzgruppen/Trainingseinheiten und Bewertung. Vorbelegung, Nachtragen, Bearbeiten und Eingabefokus erhalten.
- Statisch geprüft; Xcode-/Gerätetest mit Tastatur für alle drei Übungstypen ausstehend.

### t44 – Übungskarten auf dem iPhone kompakter darstellen (0.16.0)

- iPhone zeigt Namen, Prozentwert und Plus mit schmalem Fortschrittsbalken; Detailangaben entfallen. Ohne numerischen Fortschritt kompakte Namenszeile mit Plus. Ausgeblendet-Plakette und Kennzeichnung erreichter Ziele bleiben.
- iPad behält bisherige Karteninformationen. Ziel, erreichter Wert und Datum in der Übungsansicht; Datum beim aktuellen Fortschritt, ohne Prozentfortschritt als Letztes Training.
- Statisch geprüft; iPhone-15-/iPad-Sichtprüfung mit langen Namen, großer Schrift, allen Übungstypen und ein-/ausgeblendeten Karten ausstehend.

### t40 – Einzelne Sätze während des Trainings abhaken (0.15.0)

- In Krafttraining und Satzübungen je Satz eine Checkbox direkt in der Erfassungszeile, unabhängig von den Wiederholungen: 1×5 → eine, 3×5 → drei, 5×5/5×3 → fünf. Abhaken und wieder abwählen; ab sechs Kästchen horizontal scrollen. Keine Kästchen für Andere oder nicht eindeutig auswertbaren Freitext.
- Häkchen mit dem Training speichern und beim erneuten Bearbeiten übernehmen; neue Trainings aus Vorlagen oder letztem Training starten leer. Abbrechen verwirft Änderungen. Entfernte Satznummern beim Verkleinern der Vorgabe verwerfen. Gewicht, Satzvorgabe und Fortschrittsberechnung bleiben unverändert.
- Optionales SetGroup.completedSetsRawValue in V4; V3 unverändert eingefroren, Lightweight V3→V4. Alte Trainings starten ohne Häkchen. Abhakstatus per iCloud synchronisieren und zusätzlich als completedSets (Satznummern ab 1) in JSON exportieren; Text/Excel unverändert.
- Parser-, V3-Migrations-, Persistenz-/Wiederöffnungs- und JSON-Tests für Krafttraining/Satzübung ergänzt; vorhandene Migrationstests auf V4 erweitert. Swift-Syntax statisch geprüft.
- Abnahme laut Florian am 25.11.2026: iPhone-Test erfolgreich, anschließend auch iPad-/Abgleichstest erfolgreich bestätigt. t40 damit für die aktuelle Testrunde abgenommen. Einzelne automatisierte Testergebnisse sowie Sonderprüfungen mit großer Schrift, Offline-Nachholen und Löschkonflikten wurden nicht separat protokolliert.
- Schema-Initialisierung funktionierte nach Anmeldung des Simulators bei iCloud laut Florian. Veröffentlichungsrunde intern 0.15.0 / extern 1.0.0 (9); Production-Deployment und Verteilung wurden begleitet. Keine öffentliche App-Store-Veröffentlichung damit behauptet.

### t26 – Übungsziele ausblenden und Trainings erhalten (0.14.0; ergänzt bis 0.14.3)

- Auf Wunsch von Florian als Sichtbarkeitseinstellung statt Löschen umsetzen. Seit 0.14.2 direkt über Training erfassen: Schalter „Einblenden auf Startseite“. An zeigt die Karte, Aus verbirgt sie; Detailansicht bleibt geöffnet.
- Seit 0.14.1 auch in der Löschabfrage: Nur auf Startseite ausblenden, Übung und alle Trainings löschen oder Abbrechen. Ausblenden setzt immer true, auch bei bereits versteckter Übung. Bedienprüfung aller drei Wege ausstehend.
- Seit 0.14.3 zusätzlich angezeigte ausgeblendete Karten mit eye.slash und „Ausgeblendet“ kennzeichnen; sichtbare Karten ohne Plakette. Sichtprüfung mit gemischten Karten ausstehend.
- Im Stift-Menü „Ausgeblendete Übungen anzeigen“ anbieten. Auch wenn alle Karten verborgen sind, bleibt Wiederherstellen erreichbar.
- Übung, Ziel, Reihenfolge, Vorlagen, Trainings und Tagesnotizen bleiben erhalten; Verlauf, Tagesübersicht und Exporte werden nicht gefiltert. Einstellung pro Übung per iCloud synchronisieren.
- Optionales Feld hiddenFromHome in neuem V3 mit V2→V3-Lightweight-Migration. Bestehende Datensätze sind sichtbar.
- Tests für dauerhafte Sichtbarkeit, Daten-/ID-Erhalt und Exporte sowie Migration aus alten Modellmengen ergänzt.
- Statische Prüfungen durchgeführt. **Ausstehend:** Xcode-Build/⌘ U, Update auf Bestandsinstallation, Aus-/Einblenden (auch alle Karten), Verlauf/Export und Abgleich auf iPhone/iPad. Development-Schema initialisieren, Feld prüfen und nach Production deployen, bevor Build 8 über TestFlight verteilt wird.

### t39 – Wochentag und kurzes Datum in Trainingsüberschriften (0.13.3)

- Auf der Startseite beispielsweise „Mittwoch, 18.11.2026“ anzeigen, auch bei Tagen mit ausschließlich Kommentar. Ausgeschriebener deutscher Wochentag zuerst; Tag/Monat zweistellig, Jahr vierstellig, lokale Zeitzone.
- Hilfe aktualisiert. Statisch geprüft; Xcode-Build und Sichtprüfung auf iPhone/iPad, mit langen Wochentagen und großer Schrift ausstehend.

### t38 – Älteren Fünf-Modell-Store im Migrationsplan berücksichtigen (0.13.2)

- iPhone unter iOS 27.2.1: Build 4/5 konnte den vorhandenen Store wegen 134504 nicht öffnen. iPad-Update mit bestehenden Daten funktioniert laut Florian.
- Diagnose aus 1.0.0 (5) zeigt exakt die fünf alten Entitäten Exercise, ExerciseSetTemplate, Item, SetGroup, TrainingEntry; TrainingDayNote fehlt. Alle fünf Hashes stimmen mit den eingefrorenen alten Entitäten überein. Gesamt-Prüfsumme: fUgx1q3CFT6KcSI2Oh1JRNA1XDK5EFVY+Gm0LIZ6zNg=.
- Historisches Schema vor Tageskommentaren ergänzen; Lightweight-Folge BeforeDayNotes → V1 → V2. V1/V2 nicht verändern, Store/IDs erhalten. Kein neues CloudKit-Schema.
- Neue dateibasierte Tests bilden den exakten Fünf-Modell-Fingerprint nach und prüfen Migration, Daten-/Beziehungserhalt, neue Tagesnotiz und Wiederöffnen. Sechs-Modell-V1-Tests sowie aktualisiertes V2 weiter prüfen.
- Diagnose und temporäre Kopie aus 0.13.1 bleiben verfügbar. Die nachgebesserten Diagnosetests wurden von Florian als erfolgreich bestätigt; neue Migrationstests sind davon nicht abgedeckt.
- Florian hat erfolgreichen Build/Deployment und iPhone-Start mit Build 6 bestätigt. Am 24.11.2026 wurde auch der iCloud-Abgleich zwischen iPhone und iPad als funktionierend bestätigt. Einzelne Offline-/Löschtests und neue Migrationstest-Ergebnisse wurden nicht separat protokolliert.

### t05 – Trainingsdaten per iCloud synchronisieren (0.13.0)

- Private CloudKit-Datenbank für den Apple-Account aktivieren; Übungen, Ziele, Sortierung, Vorlagen, Trainings, Satzgruppen, Bewertungen und Tageskommentare abgleichen. Lokal und offline weiterarbeiten.
- Ausgeliefertes Modell als V1 sichern, CloudKit-kompatibles V2 und leichtgewichtigen Migrationsplan ergänzen. Optionalen Beziehungen sichere Listen-Zugriffe geben; bestehenden Store ohne Reset weiterverwenden.
- Accountstatus in Einstellungen, Hinweis zu zeitversetztem Abgleich und geräteübergreifenden Löschungen ergänzen.
- Development-Schema nur im Debug-Build mit getrenntem temporären Store initialisieren. Entitlements und Hintergrundbenachrichtigungen vorbereiten.
- Regressionstests für echte dateibasierte unversionierte und versionierte V1-Stores, Daten-/ID-Erhalt, erneutes Öffnen und Löschen des letzten Trainings ergänzt.
- Stand 24.11.2026 laut Florian: Xcode-/Unit-Tests erfolgreich, Signierung/Container eingerichtet, Development-Schema initialisiert und nach Production deployed. Bestandsdaten auf dem Simulator und iPad sichtbar. iPhone-Öffnungsfehler t38 mit Build 6 behoben und von Florian bestätigt. Der iCloud-Abgleich zwischen iPhone und iPad wurde am 24.11.2026 als funktionierend bestätigt. Offline-Nachholen und geräteübergreifende Löschungen wurden nicht separat als Einzelszenarien protokolliert.

### t37 – Dateinamen analog Cashuvo anpassen (0.12.0)

- Vor TXT-/Excel-/JSON-Teilen editierbaren Namen mit fester Endung anbieten. Standard Trainuvo_Export.<Endung>.
- Validierung, Abbrechen und System-Teilen analog Cashuvo. Text kopieren unverändert.
- Tests ergänzt, Xcode-Build, Swift-Tests und Teilen/Speichern auf iPhone/iPad ausstehend.

### t36 – Überschrift Trainings verwenden (0.11.2)

- Trainingstage auf der Startseite und in der Hilfe durch Trainings ersetzen.
- Statisch geprüft, Xcode-Build und Sichtprüfung ausstehend.

### t35 – Startseitenüberschrift kürzen (0.11.1)

- Übungen statt Deine Übungen anzeigen; Verweise in Hilfe und Dokumentation anpassen.
- Statisch geprüft, Xcode-Build und Sichtprüfung ausstehend.

### t27 – Kommentar für den gesamten Trainingstag (0.11.0)

- Unabhängige Tagesnotiz für alle Übungen, über Notizsymbol am Datum erfassen/bearbeiten, unter Übungen anzeigen und bestätigt löschen.
- Notizen bleiben beim Löschen von Trainings/Übungen erhalten. Notiztage ohne Trainings bleiben sichtbar und exportierbar.
- OneNote/TXT, JSON und Excel enthalten Tageskommentare; Alles löschen entfernt sie ebenfalls.
- Xcode-Build, Swift-Tests, Store-Update über 0.10.2 und Gerätetest einschließlich Neustart und Löschabläufen ausstehend.

### t19 – Export als JSON, Excel und formatierten Text (0.10.0; angepasst in 0.10.1 und 0.10.2)

- Zeitraumwahl Monat/Jahr und Von–Bis analog Cashuvo.
- Seit 0.10.2 ohne Erklärungstext unter den Exportaktionen.
- Seit 0.10.1 neueste Tage zuerst in allen Formaten; Text kopieren, Textdatei, Excel und JSON gemeinsam unter Export.
- OneNote-Text: ein Absatz pro Trainingstag, neueste zuerst, Übungsreihenfolge, Bewertung vor Angaben, nur Arbeitsgruppen bei Satztypen und alle freien Einheiten bei Andere.
- Vorschau, Text kopieren und Textdatei ergänzen. JSON und XLSX enthalten sämtliche Satzgruppen und Einheiten des Zeitraums.
- Tests für Zeitraum, Text, JSON und XLSX ergänzt. Xcode-Build, Swift-Tests, Öffnen in Excel, Dateidialog auf iPhone/iPad und Einfügen in OneNote ausstehend.

### t34 – Farbige Trainingsbewertungen (0.9.1)

- -- Dunkelrot, - Rot, o Grau, + Grün und ++ Dunkelgrün bei allen drei Übungstypen in Auswahl, Tagesübersicht und Verlauf anzeigen.
- Auswahl über kräftigen Rahmen in derselben Farbe und dezenten Hintergrund kennzeichnen; Symbole und VoiceOver erhalten.
- Adaptive Hell-/Dunkelfarben verwenden. Xcode-Build und Sichtprüfung bei beiden Darstellungen, großer Schrift und VoiceOver ausstehend.

### t31 – Drei Übungstypen und Satzübung (0.9.0)

- Auswahl auf Krafttraining, Satzübung und Andere reduzieren. Satzübungen behalten Satzgruppen und Arbeitsmarkierung, rechts steht Freitext ohne kg; optionales Freitextziel ohne Prozentberechnung.
- Bisherige Typen Ergometer, Schwimmen und Joggen mit Texten und Vorlagen als Andere erhalten.
- Xcode-Build, Swift-Tests, Update über 0.8.0 und Geräteprüfung ausstehend.

### t32 – Zwei Felder je freier Trainingseinheit (0.9.0)

- Für Andere links und rechts freie Angaben erfassen, z. B. 200 W und 30 min.
- Vorlagen dürfen eines oder beide Felder vorgeben. Neue Trainings übernehmen beide Angaben; vorhandene Einträge bleiben unabhängig.
- Tests für Speicherung, Vorlagen, Typwechsel und Löschen ergänzt. Xcode-Ausführung und Sichtprüfung ausstehend.

### t33 – Bewertung für jeden Übungstyp (0.9.0)

- Alle fünf Bewertungen für Krafttraining, Satzübung und Andere anbieten, speichern, bearbeiten und entfernen.
- Bewertung gilt für den gesamten Trainingseintrag und wird einmal angezeigt: vor der Arbeitsgruppe bzw. der ersten freien Einheit.
- Xcode-Tests und Geräteprüfung ausstehend.

### t29 – Symmetrische Bewertung und Position (0.8.0)

- -- Sehr schwer, - Schwer, o Neutral, + Leicht und ++ Sehr leicht anbieten.
- Bewertung in der Tagesübersicht und im Verlauf links vor den Sätzen anzeigen.
- Bestehende Rohwerte und Symbole erhalten. Xcode-Build, Swift-Tests und Sichtprüfung mit fünf Flächen ausstehend.

### t30 – Vorlagen für Freitext-Trainingseinheiten (0.8.0)

- Geordnete, bearbeitbare Trainingseinheiten in der Übung hinterlegen und bei neuen Trainings übernehmen.
- Vorlagen pro Übungstyp speichern; vorhandene Krafttrainingsvorgaben und Trainings erhalten.
- Xcode-Build, Swift-Tests, Update über 0.7.0, Typwechsel und Geräteprüfung ausstehend.

### t28 – Weitere Übungsarten neben Krafttraining (0.7.0)

- Übungstypen Krafttraining, Ergometer, Schwimmen, Joggen und Andere anbieten.
- Ergometer, Schwimmen, Joggen und Andere als frei formulierte Trainingseinheiten erfassen, bearbeiten, anzeigen und löschen.
- Typ in jedem Trainingseintrag speichern. Bestehende Einträge ohne Typ gelten als Krafttraining. Typwechsel erhalten bisherige Trainings und Krafttrainingsvorgaben.
- Startbereich in Deine Übungen umbenannt. Karten, Tagesübersicht und Verlauf berücksichtigen den gespeicherten Typ.
- Xcode-Build, Swift-Tests, Update-Test über 0.6.9 und Sichtprüfung mit gemischten Typen ausstehend.

### t22 – Darstellung der Arbeitsgewicht-Bewertung verbessern (0.6.9)

- Vier direkt antippbare Auswahlflächen mit Symbol und kurzer Beschriftung anzeigen: -- Sehr schwer, - Schwer, o OK und + Leicht.
- Auswahl blau hervorheben, ausgeschriebene Bewertung darüber anzeigen und Entfernen über X ermöglichen.
- Bei großen Bedienungshilfen-Schriften die Auswahl in zwei Spalten anzeigen.
- Xcode-Build, Sichtprüfung auf iPhone 15 mit vier Satzgruppen und Tastatur sowie VoiceOver-Prüfung ausstehend.

### t25 – Abgeschnittene Überschrift der Trainingserfassung korrigieren (0.6.6)

- Training erfassen bzw. Training bearbeiten unterhalb der oberen Buttonleiste anzeigen.
- Den Übungsnamen direkt darunter als eigene große Überschrift anzeigen.
- Xcode-Build und Sichtprüfung auf dem Gerät ausstehend.

### t20 – Logo und App-Icon mit Langhantel (0.6.6)

- Gewünschtes Logo in 0.6.7 korrigiert: schräge weiße Langhantel auf blauem Verlauf.
- Als deckendes RGB-PNG mit 1024 × 1024 Pixeln in AppIcon eingebaut.
- Xcode-Build und Darstellung auf dem Home-Bildschirm ausstehend.

### t21 – Übung bei der Trainingserfassung eindeutig anzeigen (0.6.5)

- Übungsname als große, eigenständige Überschrift oberhalb des Formulars anzeigen. Die Überschrift bleibt beim Scrollen und bei geöffneter Tastatur sichtbar.
- Datum separat mit „Datum“ beschriften. Lange Übungsnamen dürfen über mehrere Zeilen laufen. Gilt für neue und bestehende Trainings.
- Xcode-Build und Sichtprüfung auf iPhone 15 mit vier Satzgruppen, offener Tastatur und langen Namen ausstehend.

### t23 – Blaue Akzentfarbe (0.6.3)

- Bedienelemente, Fortschrittsanzeigen und Arbeitsgewicht-Markierungen auf Blau umstellen und AccentColor für helle/dunkle Darstellung hinterlegen.
- Xcode-Build und Sichtprüfung ausstehend.

### t18 – Startseitenaktionen und direkte Trainingserfassung (0.6.0)

- Zahnrad und Fragezeichen rechts oben anzeigen.
- Stift neben Deine Ziele mit Übung anlegen und Übungen sortieren anbieten.
- Eigenes Plus pro Zielkarte öffnet sofort ein neues Training für diese Übung.
- Erstes kg-Feld nach dem Aufbau der Maske automatisch aktivieren, numerische Tastatur mit Fertig-Taste zeigen. Fokus pro Gruppe und Feld eindeutig unterscheiden.
- Xcode-Build, iPhone-15-Sichtprüfung mit vier Zielkarten und Tastaturtest auf dem Gerät ausstehend.

### t17 – Einzelnes Training über sichtbaren Button löschen (0.5.3)

- Tageszeile öffnet direkt das zugehörige Training. Im bestehenden Training „Dieses Training löschen“ anbieten und bestätigen lassen.
- Die Löschung verwendet deleteKeepingExercise und schließt den Editor erst nach erfolgreichem Speichern. Bei Fehlern zurückrollen und Meldung zeigen.
- Den letzten Eintrag einer Übung löschen und den Erhalt von Übung, Ziel, Standardsätzen und Reihenfolge auf dem Gerät prüfen. Abbrechen ebenfalls prüfen.
- Xcode-Build und Geräteprüfung ausstehend. Vorhandene Regressionstests für das Löschen einzelner und letzter Trainings bleiben relevant.

### t16 – ForEach-Compilerfehler bei SetGroup korrigieren (0.5.2)

- Gemeldeter Fehler in ContentView: ForEach über Satzgruppen verlangt Identifiable-Konformität.
- Satzgruppen und weitere gespeicherte Modelle über ihre vorhandene UUID explizit identifizieren.
- Swift-Syntax geprüft. Xcode-Build und Sichtprüfung ausstehend.

### t15 – Zweiter Beispieltrainingstag am 14.11.2026 (0.5.1)

- Je Übung ein weiteres Training mit 2 kg weniger beim Arbeitsgewicht ergänzen: Press 50, Kniebeuge 88, Bankdrücken 83, Kreuzheben 98 kg.
- Gleiche Satztexte und Aufwärmgewichte wie am 17.11.2026 verwenden.
- Bestehende Beispieldaten über erneuten Import um den fehlenden Tag ergänzen.
- Xcode-Build, Swift-Tests und Sichtprüfung ausstehend.

### t12 – Trainingstage kompakt zusammenfassen (0.5.0)

- Alle Trainings auf der Startseite nach Kalendertag bündeln, neueste Tage zuerst.
- Pro Eintrag nur Übung, Arbeits-Satzgruppe, Gewicht und optionale Bewertung zeigen. Tageszeilen folgen der Übungsreihenfolge. Vollständige Satzgruppen bleiben im Übungsverlauf zugänglich.
- Mehrere Trainings derselben Übung am selben Tag ergeben mehrere Zeilen.
- Xcode-Build, Tests, Datumsgrenzen und Sichtprüfung mit vier Übungen ausstehend.

### t13 – Trainings löschen und Übungen erhalten (0.5.0)

- Gemeldeter Fehler: Nach dem Löschen von Trainings wurde auch die Übung gelöscht.
- Trainings-Löschpfad trennt vor dem Löschen die Übungsbeziehung. Rückbeziehungen explizit nullify. Bestätigungsaktionen für Training und Übung eindeutig zugeordnet.
- Regressionstests für einzelne und letzte Trainings, Erhalt von Ziel, Reihenfolge und Standardsätzen ergänzt.
- Exakte Ursache auf dem Gerät noch nicht abschließend nachgewiesen. Xcode-Build, Tests und erneute Löschprüfung mit bestehenden Daten ausstehend.

### t14 – Einstellungen, Alles löschen und Beispieldaten (0.5.0)

- Zahnrad mit Einstellungsseite, bestätigtem Alles löschen und Beispieldaten anlegen.
- Die vier vorgegebenen Übungen samt Standardsätzen und Trainings vom 17.11.2026 anlegen. Kreuzheben erhält drei Gruppen, die jeweils letzte Gruppe dient als Arbeitsgewicht.
- Gleichnamige Übungen wiederverwenden, identische Beispieltrainings überspringen, Import und Löschen gemeinsam speichern und bei Fehlern zurückrollen.
- Xcode-Build, Tests, Abbrechen/Bestätigen und wiederholter Import auf dem Gerät ausstehend.

### t11 – Anstrengung des Arbeitsgewichts bewerten (0.4.0)

- Pro Training optional -- (sehr schwer), - (schwer), o (OK) oder + (leicht, Steigerung möglich) auswählen.
- Unter den Satzgruppen Symbol und Bedeutung im Menü anbieten. Jedes neue Training beginnt ohne Bewertung.
- Im Verlauf und in der Startseiten-Zusammenfassung nur beim Arbeitsgewicht das Symbol links vor dem Gewicht anzeigen. Symbolplatz reservieren, sodass Gewichte ausgerichtet bleiben.
- Bewertung nachtragen, ändern und entfernen können.
- Xcode-Build, Swift-Tests, Update mit bestehenden Daten und Sichtprüfung mit vier Satzgruppen auf dem iPhone 15 ausstehend.

### t10 – Vier Satzgruppen kompakt erfassen (0.3.1)

- Vier Satzgruppen bei Standardtextgröße im iPhone-15-Hochformat gemeinsam anzeigen.
- Je Gruppe eine Zeile mit Arbeitsgewicht-Markierung, Satztext, Vorauswahl und kg-Eingabe. Übungsname und Datum in einer Zeile.
- Entfernen über das Satzmenü oder Wischgeste.
- Xcode-Build und Sichtprüfung mit vier Gruppen, geöffneter/geschlossener Tastatur, langen Satztexten und großer Textgröße ausstehend.

### t08 – Übungen auf der Startseite sortieren (0.3.0)

- Über „Sortieren“ neben „Deine Ziele“ die Reihenfolge per Griff ändern und speichern.
- Reihenfolge dauerhaft speichern. Vorhandene Übungen zunächst alphabetisch, neue Übungen am Ende anzeigen.
- Xcode-Build, Update-Test, Abbrechen, Speichern und Neustart auf dem Gerät ausstehend.

### t09 – Arbeitsgewicht links markieren und Gewichte ausrichten (0.3.0)

- Zielscheiben-Symbol links neben dem Arbeitsgewicht anzeigen. Bei anderen Gruppen denselben Symbolplatz reservieren und Gewichte rechtsbündig ausrichten.
- Gilt für Trainingsverlauf und Zusammenfassungen des letzten Trainingstags.
- Sichtprüfung mit mehreren Satzgruppen und unterschiedlichen Gewichten auf dem Gerät ausstehend.

### t07 – Standardsätze pro Übung und erweiterte Vorauswahl (0.2.0)

- Satzgruppen wie 1 × 5, 1 × 5, 3 × 5, 1 × 5 in dieser Reihenfolge pro Übung hinterlegen und umordnen.
- Eine Gruppe als Arbeitsgewicht vormerken. Neue Trainings übernehmen Gruppen und Markierung mit leeren Gewichtsfeldern, sodass nur die kg einzutragen sind.
- 1 × 3 und 1 × 5 zusätzlich als Vorauswahl anbieten.
- Xcode-Build, automatisierte Tests, Update-Test mit bestehenden Trainings und Simulator-/Gerätetest ausstehend.

### t06 – Vier kompakte Übungsziele auf dem iPhone 15 (0.1.1)

- Zielgewicht, erreichtes Arbeitsgewicht und letztes Trainingsdatum in einer Zeile darstellen.
- Prozentwert in der Titelzeile, kleinere Innenabstände und Kartenabstände. Ziel sind vier sichtbare Übungsziele im iPhone-15-Hochformat bei Standardtextgröße.
- Sichtprüfung mit vier Übungen, langen Namen, fehlenden Zielgewichten/Trainings sowie großer Textgröße und Xcode-Build ausstehend.

### t01 – Übungen und Zielgewichte verwalten (0.1.0)

- Übungen anlegen und bearbeiten. Pro Übung optional ein Zielgewicht hinterlegen.
- Den Fortschritt aus dem letzten Training der Übung berechnen: Arbeitsgewicht ÷ Zielgewicht × 100. Beispiel: 60 kg bei 100 kg Zielgewicht ergeben 60 %.

### t02 – Training pro Übung erfassen (0.1.0)

- Das aktuelle Datum vorbelegen und ein anderes Datum für nachgetragene Trainings zulassen.
- Für Sätze und Wiederholungen die Vorauswahlen 3 × 5, 3 × 3 und 5 × 3 sowie Freitext anbieten.

### t03 – Unterschiedliche Gewichte im selben Training erfassen (0.1.0)

- Gewicht pro Satz oder Satzgruppe erfassen, damit Aufwärm- und Arbeitssätze gemeinsam dokumentiert werden können.
- Beispiel: 1 × 5 mit 50 kg, 1 × 5 mit 70 kg und 3 × 5 mit 100 kg Arbeitsgewicht.

### t04 – Ziele und Training auf dem Startbildschirm anzeigen (0.1.0)

- Den Fortschritt pro Übung übersichtlich darstellen, einschließlich des Zielgewichts und des erreichten Prozentsatzes. Erreichte Ziele sichtbar hervorheben.
- Das aktuelle bzw. letzte Training auf dem Startbildschirm anzeigen.

Prüfstand für t01–t04: Umsetzung in 0.1.0 vorhanden. Xcode-Build, automatisierte Tests und Simulator-/Gerätetest ausstehend. Abnahmeschritte stehen in DeveloperDocu.md.
