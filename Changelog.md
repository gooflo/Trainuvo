# Changelog

## 0.27.2 – Diagrammskala und grüne Ziellinie

- Das Gewichtsdiagramm passt die kg-Skala beim Wechsel des sichtbaren Zeitraums an die kleinsten und größten sichtbaren Arbeitsgewichte an. Das Zielgewicht erscheint als grüne, gestrichelte Linie oder bei einem Ziel außerhalb der Skala mit einem Richtungspfeil neben der Zielangabe (t65).
- TestFlight-Zuordnung 1.0.0 (22), am 12.12.2026 erfolgreich hochgeladen.

## 0.27.1 – Kürzerer Startzeitraum im Gewichtsdiagramm

- Das Gewichtsdiagramm startet mit einem Monat bis einschließlich heute (t64).
- TestFlight-Zuordnung: 1.0.0 (21).

## 0.27.0 – Trainingstage je Übung und Arbeitsgewicht auf Startkarten

- Die Anzahl der Trainingstage auf der Startseite öffnet eine Auswertung der Trainingstage je Übung (t62).
- Startkarten zeigen das letzte Ergebnis bei Übungen ohne Ziel und neben dem Prozentwert bei Kraftübungen mit Ziel. Kraftübungen zeigen das Arbeitsgewicht, bei wenig Platz in einer zweiten Zeile (t63).
- Die Prozentzahl auf Zielkarten geht zwischen 50 % und 100 % stufenlos von der normalen Textfarbe in Grün über.
- TestFlight-Zuordnung: 1.0.0 (20).

## 0.26.2 – Tagesübersicht bei fehlender Arbeitsgruppe stabilisiert

- Die Tagesübersicht bleibt bedienbar, wenn die Arbeitsgruppe eines Trainings vorübergehend fehlt, und übernimmt die Satzangaben, sobald die Gruppe in der lokalen Abfrage verfügbar ist (t61).
- TestFlight-Zuordnung: 1.0.0 (19).

## 0.26.1 – Anzeige der Trainingstage abgenommen

- Florian hat die Anzeige der Trainingstage in Xcode verifiziert. Archivstand: 1.0.0 (18).

## 0.26.0 – Anzahl der Trainingstage auf der Startseite

- Rechts neben „Trainings“ steht klein und in Sekundärfarbe die Anzahl der Kalendertage mit mindestens einem Training.

## 0.25.1 – Tagesnotiz nur einmal je Datum exportieren

- CSV enthält den Tageskommentar nur in der ersten Datenzeile des Datums, alle weiteren Notizfelder bleiben leer. Reine Notiztage, vorhandene Importformate und vollständiges Quoting bleiben erhalten. Regressionstest ergänzt; Xcode-Test ausstehend.
- Für TestFlight bestätigt als extern 1.0.0 (17), intern 0.25.1, Tag v0.25.1.

## 0.25.0 – Tagesnotizen direkt anlegen

- Notiz-Plus neben Trainings öffnet den Tageskommentar mit frei wählbarem Datum, auch ohne vorhandene Trainings oder Übungen. Heute vorbelegt; vorhandene Notiz des gewählten Tages wird angezeigt, Entwürfe bleiben beim Datumswechsel getrennt.
- Leere Notizen nicht speichern; Löschen weiterhin ausdrücklich bestätigen. Kein Schemawechsel. Test für reine Notizpersistenz ergänzt; Xcode-/Simulatortest ausstehend.
- Intern 0.25.0 / extern 1.0.0 (17) vorbereitet, sofern Build 17 noch nicht hochgeladen wurde. Letzter bestätigter Upload: 1.0.0 (16), intern 0.23.0.

## 0.24.0 – Tagesnotizen per CSV austauschen

- CSV um Tagesnotiz erweitert; Export wiederholt die Notiz pro Satzgruppe, reine Notiztage werden separat dargestellt. Vorherige Acht- und Vier-Spaltenformate bleiben lesbar.
- Import kann Notizen unabhängig von Trainings übernehmen, identische Notizen überspringen und abweichende Notizen ausdrücklich auswählen. Konflikte zunächst abgewählt; vorhandene Notizen nicht still ersetzen. Gemeinsamer atomarer Save.
- Tests für Roundtrip mit Sonderzeichen, reine Notiztage, Nachimport und Konflikte ergänzt. Xcode-Build und Tests auf dem Mac ausstehend. Kein neues SwiftData-/CloudKit-Schema.
- Intern 0.24.0 / extern 1.0.0 (17) vorbereitet; erfolgreicher Upload von 1.0.0 (16), intern 0.23.0, durch Florian bestätigt. Noch keine öffentliche Version.

## 0.23.0 – Diagrammzeitraum sichtbar auswählen und Von–Bis festlegen

- Nachbesserung innerhalb der laufenden 0.23.0: Scrollposition wieder direkt binden, keine Modusänderung beim Wischen. Ein an der Zoomgrenze wirkungsloser Pinch erhält die Auswahl ebenfalls. Statisch geprüft; Xcode-/Gestentest ausstehend.

- Menü-Picker mit sichtbarer Auswahl statt dauerhaftem Zeitraum-Button. Bestehende Voreinstellungen plus Eigener Zeitraum. Präzisierung nach Florians Rückmeldung: Wischen erhält die gewählte Länge und Dropdown-Anzeige; nur Zoom mit tatsächlicher Längenänderung oder übernommene Von–Bis-Auswahl schalten auf Eigener Zeitraum.
- Von–Bis-Dialog mit unverbindlichem Entwurf, Übernehmen und Abbrechen. Den Datumsbereich unter dem Picker jederzeit zum Bearbeiten öffnen. Beide Kalendertage exakt einschließlich, auch einzelne Tage und Sommerzeitwechsel; umgekehrte/zukünftige Bereiche sperren. Frühere eigene Bereiche ohne Trainings sind möglich, die Achse wird entsprechend erweitert.
- Kurze explizite Bereiche bleiben exakt und springen beim nächsten Pinch nicht auf sieben Tage. Voreinstellungen/gewöhnlicher Pinch behalten die Sieben-Tage-Grenze; erneutes Erscheinen der Zeile setzt eine eigene Auswahl nicht pauschal zurück. Kein zusätzlicher Touch-Overlay-Layer; native Gestenregistrierung aus 0.22.1 erhalten.
- Synthetische Tests für Von–Bis, einzelne 23-/24-/25-Stunden-Tage, frühe leere Bereiche, ungültige/zukünftige Daten und Stabilität kurzer Fenster ergänzt. Statisch geprüft; kein Swift/Xcode verfügbar, automatisierte Tests und Sicht-/Gestenprüfung auf Gerät ausstehend. Keine neue langsame UI-Testschleife, t57 bleibt Prio 5.
- Intern 0.23.0 / extern 1.0.0 (16) vorbereitet. Letzter bestätigter Upload 1.0.0 (15), intern 0.22.0; kein neuer Upload bestätigt, weiterhin eigener Test. Keine öffentliche App-Store-Version. Datenmodell/CloudKit-Schema unverändert.

## 0.22.1 – Gesten im Trainingsdiagramm korrigieren

- Florian meldet nicht funktionierendes Wischen und Pinch-Zoom auf Simulator und iPhone. Die interaktive, transparente Tap-Fläche über dem nativen Chart wird als plausible Konfliktquelle entfernt; Ursache hier nicht durch einen Gerätelauf bewiesen.
- Punktwahl über chartXSelection und selectXValue, Tap und Zoom gemeinsam über chartGesture anbinden. Auswahl weiter auf den nächsten sichtbaren Trainingstag abbilden. Native horizontale Navigation, bestehende Zoomgrenzen, Kalender-Voreinstellungen und vertikales Listenscrollen erhalten.
- Statische Ablauf-/Scope-/Versionskontrolle durchgeführt. Kein Swift/Xcode verfügbar: weder kompiliert noch Gesten auf Simulator/Gerät ausgeführt, erneute Abnahme erforderlich. Keine zusätzlichen langen UI-Testläufe; t57 bleibt Prio 5. Keine Modell-/CloudKit-Änderung.
- Intern 0.22.1 / extern 1.0.0 (16) vorbereitet. Erfolgreicher Upload von 1.0.0 (15), intern 0.22.0, durch Florian bestätigt; Release-Tag v0.22.0 unverändert. Weiterhin nur eigener Test vorgesehen, keine öffentliche App-Store-Veröffentlichung bestätigt.

## 0.22.0 – Trainings nach Zeitraum löschen und Import abschließen

- Compilerkorrektur in TrainingExportShareStateTests: mutierende complete-/takeResultAfterDismissal-Aufrufe vor #expect ausführen und den gespeicherten Rückgabewert prüfen. Vermeidet Cannot use mutating member on immutable value bei der Makroexpansion; Reihenfolge und sämtliche Prüfungen bleiben erhalten. Keine Änderung am Exportverhalten. Xcode-Neulauf ausstehend, weiterhin 0.22.0.

- Auf Florians Wunsch die langsame Import-Testsuche zurückgenommen und den Großschrift-UI-Test vorerst entfernt. Normaler Test bleibt mit kurzer Suche und höchstens einem Einstiegsswipe erhalten; zusätzliche Scroll-/Viewport-/Diagnosehelfer entfernt. Unbenutzte settingsForm-Testkennung entfernt. Überprüfung der UI-Tests als t57 mit Prio 5 aufgenommen. Version 0.22.0 in der laufenden Abnahme beibehalten; Xcode-Laufzeitprüfung ausstehend.

- t56: Nach erfolgreichem Datei-Export auch Dateinamendialog und Exportansicht automatisch schließen. Native Abschlussrückmeldung des Teilen-Menüs auswerten; nur Erfolg ohne Fehler schließt die Kette nacheinander bis zu Einstellungen/Übung. Abbrechen und Fehler behalten die Bearbeitung. Tests für vertauschte Rückmeldungsreihenfolge, Wiederholung, Abbruch/Fehler und alte/doppelte Rückmeldungen ergänzt; Xcode-/Geräteprüfung ausstehend. Nachbesserung innerhalb 0.22.0.

- Nachbesserung nach erneutem UI-Testbefund, vereinbart ohne Versionswechsel: Import-Layouttests scrollen gezielt in der markierten Einstellungsliste mit kurzen, bei Bedarf umgekehrten Bewegungen. Einstieg erst vollständig im sichtbaren Listenbereich und antippbar akzeptieren; lokalisierte Button-Beschriftung als zusätzliche Suche. Importbeschriftung darf bei großer Schrift mehrzeilig wachsen. Beide Schriftgrößen und Dialogprüfungen bleiben erhalten. Suchfehler speichern Screenshot, Accessibility-Baum und Scrollprotokoll im lokalen Xcode-Testbericht; erneuter Xcode-Testlauf ausstehend.

- t53: Neue Aktion in Einstellungen: Trainings nach Zeitraum löschen. Von–Bis einschließlich beider lokalen Kalendertage für alle Übungen und Typen, Anzahl in der Vorschau und abschließende Löschbestätigung mit Abbrechen. Übungen, Ziele, Vorlagen, Tagesnotizen und Trainings außerhalb des Bereichs bleiben erhalten.
- Bereichslöschung mit isoliertem Kontext, erneutem Vergleich der bestätigten Datensätze, einem Save und Rollback bei Fehler. Geänderte Auswahl verlangt neue Bestätigung. Sommerzeit durch Kalendergrenzen berücksichtigen; Löschungen werden über iCloud weitergegeben.
- t54: CSV-Import schließt nach erfolgreichem Save für Gesamt- und Einzelimport automatisch. Einmalige Erfolgsrückmeldung erst nach Sheet-onDismiss in Einstellungen/Übungsansicht; Fehler halten den Import offen, Abbrechen meldet keinen Erfolg. Bisherige zusätzliche Abschlussseite entfällt.
- Synthetische Tests für Datumsgrenzen, alle Typen, Eltern-/Notizerhalt, leere/ungültige Auswahl, veraltete Vorschau, atomaren Speicherfehler und CSV-Wiederimport ergänzt. Statisch geprüft; hier kein Swift/Xcode, automatisierte Tests und iPhone-/iPad-/Sync-Abnahme ausstehend. Keine Datenmodell-/CloudKit-Schemaänderung.
- Intern 0.22.0; extern 1.0.0 (15) weiter vorbereitet. Letzter bestätigter Upload 1.0.0 (14), intern 0.20.0; keine öffentliche App-Store-Veröffentlichung bestätigt.

## 0.21.0 – Trainingsverlauf verschieben und zoomen

- Nachbesserung nach Testbefund: Import-Layouttest sucht den Einstieg bei sehr großer Schrift durch begrenztes Scrollen mit Warteprüfung nach jedem Schritt, auch nach Abbrechen. Kein vorzeitiger Existenz-Assert vor dem Scrollen. Florian bestätigt, dass der Button manuell vorhanden war. Vereinbart ohne Versionswechsel; erneuter Xcode-Testlauf ausstehend.

- Horizontales Wischen navigiert durch die gesamte Trainingshistorie. Zwei-Finger-Zoom verändert den zeitlichen Ausschnitt um seine Mitte; mindestens sieben Tage, höchstens die gesamte Achse bis heute. Der tatsächliche Datumsbereich bleibt sichtbar.
- Zeitraummenü setzt auf die jüngsten 1/3/6 Monate, ein Jahr oder Alles zurück. Tagesdetails und VoiceOver berücksichtigen sichtbare Trainings; automatische Gewichtsskala beim Navigieren stabil. Überschrift Trainingsverlauf und entfernter Erklärungstext aus 0.20.2 bleiben erhalten.
- Zeitfenster-/Zoomlogik und synthetische Tests ergänzt. Statische Prüfung durchgeführt; Xcode-Build, automatisierte Tests und Gesten-/Scrollprüfung auf iPhone/iPad ausstehend. Keine Modell-/CloudKit-Änderung.
- Intern 0.21.0, extern 1.0.0 (15) vorbereitet; letzter bestätigter Upload 1.0.0 (14), intern 0.20.0. Noch keine öffentliche App-Store-Version bestätigt.

## 0.20.2 – Trainingsverlauf übersichtlich beschriften

- Diagrammüberschrift in der Kraftübungsansicht von Gewichtsverlauf in Trainingsverlauf geändert. Der darunterliegende Listenabschnitt wiederholt die Überschrift nicht; andere Übungstypen behalten ihre Listenüberschrift.
- Erklärenden Satz unter dem Diagramm entfernt. Zielgewicht, Tagesdetails, Datum, Satzvorgaben und Bewertungen bleiben erhalten; VoiceOver-Bezeichnung folgt der neuen Überschrift.
- Reine Darstellungsänderung, keine Änderung an Berechnung, Gesten, Daten oder Schema. Wischen/Zoom technisch geprüft; eigenständiger Vorschlag, noch nicht umgesetzt.
- Intern 0.20.2 / extern 1.0.0 (15) weiter vorbereitet, kein Upload von Build 15 bestätigt. Letzter bestätigter Upload 1.0.0 (14), intern 0.20.0. Statisch geprüft; Xcode-Build und Sichtprüfung ausstehend.

## 0.20.1 – Import und Export klarer beschriften

- Einstellungen und Kraftübungsmenü: Krafttrainings exportieren (CSV) / Krafttrainings importieren (CSV); CSV-Formataktion Krafttrainings (CSV). Separate Hinweise direkt unter Export und Import; bestehende Text-/Excel-/JSON-Exporte erhalten.
- Dateinamendialog mit sichtbarem Sichern/Exportieren am unteren Rand und kurzem Abbrechen. Bestehendes iOS-Systemmenü mit In Dateien sichern unverändert.
- Import mit vollständiger Inhaltsüberschrift, kurzem Navigationstitel CSV-Import und dauerhaft sichtbarem Importieren am unteren Rand. Verhindert das Ausweichen der primären Aktion ins Toolbar-Überlaufmenü. Ohne gültige Auswahl weiterhin deaktiviert.
- Apple bietet im iOS-System-Dateidialog keine öffentliche Vorgabe für Listen-/Symbolansicht; vorhandenen Systemdialog beibehalten. t54 (nach Erfolg schließen) weiterhin offen.
- UI-Tests für sichtbare Importaktion, Scrollen, Abbrechen und erneutes Öffnen bei normaler und sehr großer Schrift ergänzt. Statische Prüfung erfolgt; Xcode-Build/Tests und iPhone-/iPad-Sichtprüfung ausstehend.
- Intern 0.20.1 / extern 1.0.0 (15) vorbereitet. Erfolgreicher Upload von 1.0.0 (14), intern 0.20.0, durch Florian bestätigt. Kein Modell-/CloudKit-Schemawechsel; Freigabe für weitere Tester oder öffentliche Veröffentlichung nicht bestätigt.

## 0.20.0 – Gewichtsverlauf je Kraftübung

- t51: Blaues Liniendiagramm oberhalb des Trainingsverlaufs mit dem höchsten Arbeitsgewicht je lokalem Kalendertag. Alle zugehörigen Trainings bleiben in den Tagesdetails mit Arbeits-Satzvorgabe und Bewertung sichtbar. Aufwärmgruppen werden nicht ausgewertet.
- Zeitraumwahl 1/3/6 Monate, 1 Jahr oder Alles bis heute, Standard 6 Monate. Aktuelles Zielgewicht als gestrichelte Linie, leere Zeiträume und einzelne Punkte berücksichtigt. Antippen und VoiceOver-Anpassung wählen einen Trainingstag. Satzübungen und Andere erhalten kein kg-Diagramm.
- Berechnungstests für Tagesmaximum, Detail-/Datenerhalt, Kalendergrenzen, lokalen Tag bei Sommerzeit, Typwechsel, ungültige Gruppen und Punktauswahl ergänzt. Xcode-Build/Tests und iPhone-/iPad-Sichtprüfung ausstehend; kein Apple-SDK in dieser Umgebung.
- Intern 0.20.0 / extern 1.0.0 (14) vorbereitet, Buildnummer unverändert. Letzter bestätigter Upload 1.0.0 (13), intern 0.17.0. Modell V4 unverändert, kein Schema-Deployment erforderlich.

## 0.19.2 – Buildfehler im Einstellungsabschnitt korrigieren

- Section mit Titel und Footer in SettingsView über explizite content/header/footer-Closures aufbauen. Die Kombination Section("Import und Export") mit zusätzlichem footer verwendet keinen passenden SwiftUI-Initializer und verhinderte den Build.
- Übrige neue Import-/Exportabschnitte auf dieselbe Initializer-Kombination geprüft; kein weiterer Treffer. Statische Syntax-/Konfigurationsprüfung erfolgt, Xcode-Build hier nicht möglich.
- Intern 0.19.2 / extern 1.0.0 (14) vorbereitet; Build unverändert. Letzter bestätigter Upload 1.0.0 (13), intern 0.17.0. Keine Datenmodell-/Schemaänderung.

## 0.19.1 – Import und Export in den Einstellungen

- Gesamtexport in Einstellungen unter Import und Export direkt beim CSV-Import anbieten. Teilen-Symbol, Exportzustand und Export-Sheet von der Startseite entfernen. Einzelaktionen im Übungsmenü und bisherige Exportformate/Zeiträume/Dateinamen bleiben erhalten.
- Hilfe und Dokumentation aktualisiert. Intern 0.19.1, extern 1.0.0 (14) weiterhin vorbereitet; letzter bestätigter Upload 1.0.0 (13), intern 0.17.0. Statisch geprüft, Xcode-/Sichtprüfung ausstehend. Keine Modell-/Schemaänderung.

## 0.19.0 – Gemeinsamer CSV-Import und -Export

- t49: Einheitliches Acht-Spalten-Format für einzelne und mehrere Kraftübungen. Training-ID verbindet alle Satzgruppen; Aufwärmsätze einschließlich 0 kg, Reihenfolge, Arbeitsgruppe und Bewertung bleiben erhalten.
- CSV auf bestehender Exportseite mit Monat/Von–Bis und editierbarem Dateinamen; zusätzlicher Exportzugang in der Übungsansicht. Gesamtimport in Einstellungen mit sichtbarer Übungszuordnung, expliziter Anlage neuer Kraftübungen und Namensprüfung beim Einzelimport.
- Vollständige Trainings statt nur Arbeitsgruppe vergleichen; exportierte UUIDs bei neuen Trainings erhalten, legitime weitere Trainings separat prüfbar. Keine Überschreibungen bei ID-/Inhaltskonflikten. Legacy-Vierspaltenformat bleibt lesbar.
- CSV-Parser mit mehrzeiligen zitierten Feldern, strikter Trainings-/Gruppenvalidierung und 2 MB/10.000-Gruppen-Limit; UTF-8-BOM beim Export. Synthetische Mehrübungsdatei und Roundtrip-/Konflikt-/Zuordnungstests ergänzt.
- Intern 0.19.0; extern 1.0.0 (14) bleibt vorgesehen, da kein Upload von Build 14 bestätigt ist. Letzter bestätigter Upload 1.0.0 (13), intern 0.17.0. Kein neues Modell/CloudKit-Schema. Statische Prüfungen, Xcode-/Geräteabnahme ausstehend. CSV umfasst keine Ziele, Vorlagen, Kommentare, Satzhäkchen oder Uhrzeiten.


## 0.18.0 – CSV-Import pro Kraftübung

- t48: Dateiauswahl im Übungsmenü, sichtbare Übungszuordnung, CSV-Formatbeschreibung und Vorschau mit Zeilennummern/Fehlermeldungen. Eine Arbeitsgruppe pro Training; Datum, Satzvorgabe, kg und optionale Bewertung.
- Identische Einträge überspringen; mögliche Doppelimporte am selben Tag standardmäßig abwählen und nur ausdrücklich zusätzlich anlegen. Keine bestehenden Trainings, Ziele, Vorlagen oder Notizen überschreiben. Dateifehler blockieren die Übernahme; Speichern erst nach Bestätigung mit sichtbarem Abbrechen / Cancel.
- Isolierter Kontext ohne Autosave, erneute Prüfung vor atomarem Save. BOM/UTF-8/UTF-16, Anführungszeichen, CRLF, Dezimalkomma/-punkt, Dateigrößen-/Zeilenlimits und strikte Datums-/Gewichts-/Bewertungsprüfung. Synthetische Beispieldatei und Parser-/Importtests ergänzt.
- Intern 0.18.0, nächster Upload extern 1.0.0 (14); letzter bestätigter Upload 1.0.0 (13), intern 0.17.0. Keine Modell-/CloudKit-Änderung, kein Schema-Deployment. Statische Syntax-/Konfigurationsprüfung; Xcode-Build, Swift-Tests und Geräteabnahme ausstehend. Kein Diagramm in dieser Runde.

## 0.17.0 – Zielgewichte anhand des Körpergewichts berechnen

- 28.11.2026: Abschluss der Tag-/Uploadrunde für 1.0.0 (13) durch Florian bestätigt. Remote-Tag v0.17.0-build13 auf Commit 26780ad geprüft. Reine Statusdokumentation, Versionswerte unverändert. Testgruppen- und öffentliche Verfügbarkeit nicht daraus ableiten.

- Zweistellige externe Versionierung auf Florians Wunsch zurücknehmen: nächster Upload wieder 1.0.0, Build 13 (Build 12 bereits hochgeladen). Intern bleibt 0.17.0. Regeln, aktuelle Versionsanzeige-Beispiele und t47 aktualisiert; bestehende Builds und Tags erhalten. Historische Angaben zu Build 12 bleiben dokumentiert. Xcode-/Archiv-/Uploadprüfung noch ausstehend.

- 28.11.2026: Florian bestätigt erfolgreichen Upload von 1.0 (12) und Abschluss von t47. Release-Tag v0.17.0-build12 auf Commit ed96d47 geprüft. Reine Statusdokumentation, keine Änderung der Versionswerte.

- t47: Nach bestätigtem Upload von 1.0.0 (11) auf ausdrücklichen Auftrag den nächsten Upload als 1.0 (12) vorbereiten. Externe Version künftig zweistellig; interne Version für diese Formatumstellung unverändert 0.17.0. Hilfe übernimmt die Bundlewerte. Build 11 und bestehende Tags erhalten; Archiv-/Uploadvalidierung und App-Store-Connect-Zuordnung noch zu prüfen.

- Vor dem ersten Einstellungseintrag einen zusätzlichen 16-pt-Abstand einfügen. Versionen unverändert.

- Nachbesserung auf ausdrücklichen Wunsch bei unveränderten Versionen: iCloud-Accountstatus und Prüfbutton aus den Einstellungen entfernen. Nur den kurzen Synchronisierungshinweis am Seitenende zeigen. Keine Änderung am eigentlichen Datenabgleich.

- Nachbesserung vor Abnahme: Körpergewicht lokal per AppStorage merken, einschließlich Dezimaltrenner; Löschen der Eingabe entfernt die Vorbelegung. Version und geplanter Build bleiben 0.17.0 / 1.0.0 (11). Wiederöffnen und Neustart auf dem Gerät noch prüfen.

- t46: Separaten Rechner über die Einstellungen ergänzen. Körpergewicht in kg eingeben; Kniebeuge 100 %, Press 40 %, Kreuzheben 130 %, Bankdrücken 75 % direkt anzeigen. Bis zu zwei Nachkommastellen, Dezimalkomma/-punkt und Fertig für die Tastatur.
- Hinweis zur manuellen Anlage von Übungen/Zielgewichten sowie abgestimmte Herkunftsangabe und Florians persönliche Empfehlung mit Link zu Work it Training Hamburg. Keine Änderung bestehender Übungen. Das eingegebene Körpergewicht wird lokal auf dem Gerät gespeichert und beim nächsten Öffnen wieder angezeigt; keine iCloud-Synchronisierung.
- Build 11 (intern 0.17.0 / extern 1.0.0) laut Florian hochgeladen; nächster Upload extern 1.0 (12), intern 0.17.0. Freie Buildnummer vor Upload prüfen.
- Berechnungs-/Validierungstests ergänzt, Hilfe/Dokumentation aktualisiert. Swift-Syntax und Konfiguration statisch geprüft; Xcode-Build/Swift-Tests und iPhone-/iPad-Sichtprüfung ausstehend. Kein neues CloudKit-Schema.

## 0.16.0 – Kompaktere Übersicht und Trainingserfassung

- Erreicht in der Übungsansicht mit vollständiger Arbeitsgruppe anzeigen (z. B. 3 × 5 @ 100 kg, bei Satzübungen Sätze und freie rechte Angabe). Andere zeigt alle zuletzt erfassten Einheiten mit linker und rechter Angabe ebenfalls unter Erreicht. Datum jeweils darunter. Intern 0.16.0 / geplant 1.0.0 (10) unverändert.

- In der Übungsansicht das Datum direkt unter dem erreichten Wert bei Erreicht anzeigen; Aktueller Fortschritt zeigt nur den Prozentwert. Auch Satzübungen ohne Prozentwert erhalten das Datum bei Erreicht. Version/Build unverändert.

- Überschrift Trainings mittig zwischen den beiden kräftigen Trennlinien ausrichten. Version und geplanter Build unverändert.

- Titelkorrektur nach Rückmeldung: Trainuvo wieder in großer fetter Schrift (largeTitle) und zentriert über dem Inhalt statt als kleiner Inline-Titel. Linien bei Übungen wieder entfernt; die beiden kräftigen Trainingslinien bleiben. Intern 0.16.0 / geplant 1.0.0 (10) unverändert.

- Startseitentitel Trainuvo als zentrierten Inline-Titel in der Navigationsleiste anzeigen. Bestehende Toolbar-Aktionen erhalten; intern 0.16.0 / geplant 1.0.0 (10) unverändert.

- Übungsüberschrift samt Stift-Menü ebenfalls mit identischen 3-pt-Linien oberhalb/unterhalb einfassen; gleicher Farbton und Abstand wie bei Trainings. Version/Build bleiben innerhalb der aktuellen Runde unverändert.

- Nachbesserung vor Abnahme: Trainingsüberschrift mit zwei 3 pt starken Linien statt dünner Divider abgrenzen, adaptiv sekundär eingefärbt. Intern 0.16.0 / geplant 1.0.0 (10) bleiben unverändert.

- t41: Bewertungsüberschrift „Bewertung (sehr schwer ... sehr leicht)“, darunter nur fünf farbige Symbole ohne Einzelbeschriftungen. Auswahl/Entfernen und VoiceOver erhalten.
- t42: Überschrift Trainings mit horizontalen Linien oben/unten deutlicher vom Übungsbereich absetzen.
- t43: Datum unter Satzgruppen/Einheiten und Bewertung verschieben; Vorbelegung und Nachtragen unverändert.
- t44: Auf dem iPhone kompakte Übungskarten ohne Ziel-/Erreicht-/Datumszeile. Name, Prozentwert, Plus, Fortschrittsbalken und Statusmarkierungen erhalten. iPad behält Detailangaben. Übungsansicht ergänzt erreichten Wert und Datum des letzten Trainings beim Fortschritt.
- Intern 0.16.0, extern 1.0.0 (10) geplant; Build 9 ist laut Florian bereits veröffentlicht. Alle Targets auf Build 10, Verfügbarkeit vor Upload prüfen.
- Hilfe und Dokumentation angepasst. Statische Prüfung; Xcode-Build und Sichtprüfung auf iPhone/iPad mit offener Tastatur, langen Namen und großer Schrift ausstehend. Keine Modell-/Schemaänderung und kein erneutes CloudKit-Deployment erforderlich.

## 0.15.0 – Satz-Checkboxen und Versionsanzeige

- t40: Pro Satz eine Checkbox direkt in der Trainingszeile für Krafttraining/Satzübung. Häkchen einzeln setzen/entfernen, speichern und wieder laden; neue Trainings beginnen leer. Nicht eindeutiger Freitext und Andere ohne Kästchen. Kompakte Bedienung, mehr als fünf Checkboxen horizontal scrollbar.
- Optionales SetGroup.completedSetsRawValue in V4, eingefrorenes V3 und Lightweight-Migration ergänzen. Bestandsdaten bleiben erhalten. JSON enthält zusätzlich completedSets als Satznummern ab 1; Text/Excel bleiben unverändert.
- Versionszeile analog Cashuvo: Version 1.0.0 (9), v0.15.0, klein und sekundär in eigener Section oberhalb der übrigen Hilfe. Intern ausdrücklich weiterhin 0.15.0; Zwischenstand 0.15.1 für diese Runde abgelöst, Build 9 unverändert geplant.
- Parser-, dateibasierte V3→V4-, Speicher-/Wiederöffnungs- und JSON-Tests ergänzt; bestehende Tests auf V4 erweitert. Quelltext/Konfiguration statisch geprüft, Xcode-Build/⌘ U und Geräte-/Sync-Prüfung ausstehend.
- Vor TestFlight neues Feld CD_SetGroup.CD_completedSetsRawValue in Development initialisieren und prüfen, anschließend nach Production deployen. Dann freien Build 9 prüfen und verteilen.

- Interne Version auf ausdrücklichen Wunsch auf 0.15.0 setzen; extern 1.0.0 (9) bleibt für den nächsten Upload geplant.
- Benutzerdefinierten Schlüssel TrainuvoInternalVersion ausdrücklich in Trainuvo-Info.plist eintragen und über die Build-Einstellung TRAINUVO_INTERNAL_VERSION befüllen. Bisherige alleinige INFOPLIST_KEY-Einstellung ersetzen.

## 0.14.5 – Buildnummer in der Hilfe

- Neben der internen Version auch die Buildnummer in der Hilfe anzeigen, z. B. Trainuvo 0.14.5 (Build 9). Beide Werte kommen aus dem installierten App-Bundle; hart codierten Versions-Fallback entfernt.
- Allgemeine Vorgabe zur Anzeige von interner Version und Buildnummer auch im Cashuvo-Repository festgehalten; Cashuvos Hilfe zeigt beide Angaben bereits.
- Intern 0.14.5; nächster Upload extern 1.0.0 (9) geplant, Buildnummer unverändert gegenüber 0.14.4. Verfügbarkeit vor Upload prüfen.
- Quelltext und Versionskonsistenz statisch geprüft. Xcode-Build und Sichtprüfung der Hilfe ausstehend. Keine Änderung an Datenmodell oder CloudKit-Schema.

## 0.14.4 – Neutrale Kopierbestätigung

- Nach „Text kopieren“ im Export „Text in die Zwischenablage kopiert“ anzeigen, ohne OneNote-Verweis. Exportinhalt und Kopierfunktion unverändert.
- Intern 0.14.4; extern 1.0.0 (9) für den nächsten Upload geplant. Freie Buildnummer vor Upload prüfen.
- Textänderung und Versionswerte statisch geprüft; Xcode-Build und Sichtprüfung der Kopierbestätigung auf dem Mac ausstehend. Keine Modell-/CloudKit-Änderung.

## 0.14.3 – Zusätzlich angezeigte ausgeblendete Karten kennzeichnen

- Buildzuordnung auf ausdrücklichen Wunsch korrigiert: Letzte Veröffentlichung 1.0.0 (7), nächster Upload 1.0.0 (8), intern weiterhin 0.14.3. Die zwischenzeitlich vorgesehenen Builds 9–11 wurden nicht als veröffentlicht bestätigt.

- Ausgeblendete Karten bei aktivierter Anzeige im Stift-Menü unter dem Übungsnamen mit „Ausgeblendet“ und eye.slash markieren. Regulär sichtbare Karten behalten ihre Darstellung; beim dauerhaften Einblenden entfällt die Kennzeichnung.
- Kompakte Plakette innerhalb der bestehenden Titelzeile, mit Text/Symbol und VoiceOver-Beschriftung. Hilfe und Dokumentation angepasst.
- Intern 0.14.3 / extern 1.0.0 (8) vorbereitet; freie Buildnummer vor Upload prüfen.
- Statische Syntax-/Versionsprüfung durchgeführt; Xcode-Build und Sichtprüfung mit gemischten Karten, Hell/Dunkel und großer Schrift ausstehend. Keine Modell-/Schemaänderung gegenüber 0.14.0.

## 0.14.2 – Sichtbarkeit direkt per Schalter einstellen

- In der Übungsansicht direkt über Training erfassen den Schalter „Einblenden auf Startseite“ anbieten. An = sichtbar, Aus = verborgen. Nach dem Umschalten bleibt die Ansicht geöffnet.
- Die bisherige Sichtbarkeitsaktion im …-Menü durch den Schalter ersetzen. Die Alternative in der Löschabfrage bleibt erhalten und setzt ausdrücklich verborgen.
- Hilfe/Dokumentation angepasst. Intern 0.14.2 / extern 1.0.0 (10) vorbereitet; Buildnummer vor Upload prüfen. Modelle und Migration unverändert gegenüber 0.14.0.
- Swift-Syntax, Schalterzuordnung und Versionswerte statisch geprüft; Xcode-Build und Sichtprüfung ausstehend. Erstmaliges V3-CloudKit-Deployment vor TestFlight bleibt erforderlich, falls noch nicht erfolgt.

## 0.14.1 – Beim Löschen alternativ ausblenden

- Löschabfrage einer Übung bietet „Nur auf Startseite ausblenden“, „Übung und alle Trainings löschen“ sowie Abbrechen. Der Text erklärt den Datenerhalt beziehungsweise das dauerhafte Löschen.
- Ausblenden setzt ausdrücklich true und erhält daher auch bei bereits versteckten Übungen deren Zustand. Derselbe Save-/Rollback-Pfad wie beim direkten Ausblenden wird verwendet.
- Hilfe und Dokumentation angepasst. Intern 0.14.1 / extern 1.0.0 (9) vorbereitet; Buildnummer vor Upload prüfen.
- Swift-Syntax und Aktionszuordnung statisch geprüft; Xcode-Build und Bedienprüfung aller drei Auswahlwege ausstehend. Modelle/Migration unverändert gegenüber 0.14.0; dessen V3-CloudKit-Deployment bleibt vor der ersten Verteilung erforderlich.

## 0.14.0 – Übungsziele aus- und einblenden

- Übungskarten über … aus der Startseite ausblenden und wieder einblenden. Ziel, Übung, Vorlagen, Reihenfolge und Trainingseinträge behalten. Verlauf, Tagesübersicht und Exporte enthalten ausgeblendete Übungen weiterhin.
- Im Stift-Menü ausgeblendete Übungen vorübergehend anzeigen; Hinweis bei vollständig ausgeblendeten Karten. Hilfe ergänzen.
- Optionales Exercise.hiddenFromHome in neuem Schema V3 ergänzen. nil gilt als sichtbar. Ausgeliefertes V2 unverändert sichern; Lightweight V2→V3 an bestehenden historischen Migrationsplan anhängen.
- Migrationstests für fünf/sechs Modelle und V2 auf aktuelles V3 erweitern; dateibasierte Aus-/Einblendtests für alle drei Übungstypen mit Daten-/ID-/Export-Erhalt ergänzen.
- Intern 0.14.0 / extern 1.0.0 (8) vorbereiten. Build 8 vor Upload auf Verfügbarkeit prüfen.
- Statisch geprüft; Xcode-Build/Tests, Update- und Zwei-Geräte-Test ausstehend. Vor TestFlight neues optionales CloudKit-Feld in Development initialisieren und nach Production deployen.

## 0.13.3 – Wochentag vor dem Trainingsdatum anzeigen

- Tagesüberschriften der Trainings auf der Startseite als „Mittwoch, 18.11.2026“ anzeigen: deutscher ausgeschriebener Wochentag, zweistelliger Tag/Monat und vierstelliges Jahr. Gilt auch für Tage mit ausschließlich Tageskommentar.
- Hilfe und Dokumentation nachziehen. Intern 0.13.3 / extern 1.0.0 (7) vorbereiten; Build 7 vor Upload auf Verfügbarkeit prüfen.
- Florian hat den erfolgreichen iPhone-Start mit Build 6 bestätigt. Der vollständige Zwei-Geräte-Sync-Test bleibt separat offen.
- Datumsformat und Änderung statisch geprüft. Kein Xcode/Apple-SDK verfügbar; Build und Sichtprüfung auf iPhone/iPad ausstehend.

## 0.13.2 – Update älterer Stores ohne Tageskommentar-Modell ermöglichen

- Ursache aus dem Diagnosebericht eingegrenzt: iPhone-Store enthält fünf bekannte Entitäten, aber kein TrainingDayNote. Die fehlende historische Modellmenge führte zu „Cannot use staged migration with an unknown model version“ (134504).
- TrainuvoSchemaBeforeDayNotes mit den fünf unveränderten V1-Typen und zusätzlicher Lightweight-Stufe nach V1 ergänzen. Danach gilt die bestehende Migration nach V2. Eingefrorenes V1 und aktuelles V2 unverändert lassen.
- Regressionstests für den gemeldeten Fünf-Modell-Fingerprint, alle drei Übungstypen, Erhalt von IDs/Zielen/Vorlagen/Gruppen/Bewertungen, Löschen des letzten Trainings, Wiederöffnen und nachträgliche Tagesnotizen ergänzen. Bestehende V1-Tests erhalten und V2-Wiederöffnung mit erweitertem Plan prüfen.
- Diagnose zeigt zusätzlich die historische Fünf-Modell-Referenz. Kein Löschen von Stores, kein Ausweichen auf unbekannte Schemata. CloudKit-Produktionsschema unverändert.
- Intern 0.13.2, extern 1.0.0 (6) vorbereitet. Build 5 ist laut Diagnose auf dem iPhone installiert; Build 6 vor Upload auf Verfügbarkeit prüfen.
- Historische Quelldeklarationen gegen 0.10.2 sowie Swift-Syntax, Migrationsfolge und Versionskonsistenz statisch geprüft. Kein Apple-SDK vorhanden; Xcode-Build, neue Swift-Tests und betroffener iPhone-Update-/Production-Sync-Test stehen aus.

## 0.13.1 – Öffnungsfehler auf dem iPhone diagnostizierbar machen

- Nachbesserung vor Upload von Build 5: Metadaten nur aus einer temporären Kopie von Store/WAL/Journal lesen. SQLite öffnet bei der Diagnose nie den Originalpfad. Byte-Erhaltungsprüfung auf explizit geschlossene Testdatenbank und sämtliche Store-Dateien erweitern; temporäre Kopie anschließend entfernen.

- Im Fehlerbildschirm Diagnose kopieren/teilen und aufklappbare technische Details ergänzen. Betriebssystem/App-Version, Fehlercodes und schreibgeschützt gelesene Modellhashes mit V1/V2 vergleichen; Trainingsinhalte, Accountkennungen, Store-UUID und Dateipfade aus dem Bericht weglassen.
- iPhone-TestFlight-Fehler 134504 unter t38 als offen erfassen; keine bestätigte Fehlerbehebung. Erfolgreichen iPad-Update-Test sowie Schema-Deployment und Xcode-Tests laut Florian dokumentieren.
- Datenmodelle, Migrationsplan und CloudKit-Schema bleiben unverändert. Kein automatischer Reset, kein Ausweichstore und kein Versuch, einen unbekannten Store ohne bekannten Migrationspfad zu öffnen.
- Intern 0.13.1, extern 1.0.0 (5) als nächster Diagnosebuild vorbereitet. Verfügbarkeit von Build 5 vor Upload prüfen. Kein Tag/Upload durch den Assistenten.
- Tests für schreibgeschütztes Lesen ohne Änderung der Store-Datei, Erhalt gespeicherter Daten, fehlenden Store und Ausschluss privater Inhalte ergänzt. Statische Prüfungen durchgeführt; Xcode-Build/Swift-Tests und Prüfung auf dem betroffenen iPhone ausstehend.

## 0.13.0 – Privater iCloud-Abgleich

- SwiftData mit privater CloudKit-Datenbank verbinden: Übungen, Ziele, Reihenfolge, Vorlagen, Trainings, Bewertungen und Tageskommentare auf eigenen Geräten synchronisieren. Lokale Offline-Nutzung bleibt möglich.
- Das ausgelieferte Datenmodell aus v0.12.0 (identisch zum Modell in 0.12.1) als unveränderliches V1 sichern. V2 macht Listenbeziehungen optional und gibt Item.timestamp einen Default; Modell-/Feldnamen und IDs bleiben erhalten. Leichtgewichtigen Migrationsplan ergänzen, bisherigen Store weiterverwenden.
- Accountstatus und Sync-Hinweise in Einstellungen/Hilfe anzeigen. Löschbestätigungen erklären die Wirkung auf andere Geräte.
- Entitlements, Hintergrundbenachrichtigungen und isolierte Debug-Schema-Initialisierung vorbereiten. Migrationstests mit dateibasierten Bestandsdaten ergänzen.
- Intern 0.13.0, extern weiterhin 1.0.0; nächster Build 4 vorbereitet. Vor Upload prüfen, dass Build 4 in App Store Connect frei ist.
- Statische Prüfungen durchgeführt. Xcode-Build, Swift-Tests, reale Migration und Zwei-Geräte-Abgleich sowie Apple-Einrichtung/Production-Schema ausstehend. Kein Archiv, Upload oder Tag erstellt.


## 0.12.1 – Nächsten Upload vorbereiten

- Nächsten Upload auf ausdrückliche Vorgabe intern 0.12.1 / extern 1.0.0 (3) festgelegt. Build 2 ist laut Florian bereits belegt; alle Targets verwenden Buildnummer 3.
- Vorhandene Export-Compliance-Einstellung NO und App-Mindestversion 17.6 übernommen und dokumentiert.
- Interne Version und Hilfe bleiben 0.12.1. Keine Funktionsänderung.
- Cashuvos TestFlight-Checkliste und WhatsApp-Format in Trainuvos Projektregeln übernommen.
- Versionen und Einstellungserhalt statisch geprüft; Archivierung und Upload auf dem Mac ausstehend.

## 0.12.0 – Dateinamen vor dem Teilen anpassen

- Cashuvos Dateinamen-Dialog für Textdatei, Excel und JSON übernommen; feste Endung neben dem editierbaren Namen, anschließend System-Teilen.
- Standardnamen Trainuvo_Export.txt, Trainuvo_Export.xlsx und Trainuvo_Export.json ohne Datumsbereich.
- Namen validieren und passende Endungen nicht doppelt anhängen. Text kopieren bleibt direkt verfügbar.
- Tests und Dokumentation angepasst, t37 erledigt. Swift-Syntax und statische Konsistenz geprüft; Xcode-Build, Swift-Tests und iPhone-/iPad-Teilen ausstehend.

## 0.11.2 – Trainings als Überschrift

- Überschrift Trainingstage auf der Startseite und in der Hilfe in Trainings umbenannt.
- Reine Textänderung statisch geprüft; Xcode-Build und Sichtprüfung ausstehend.

## 0.11.1 – Kürzere Überschrift

- Startseitenüberschrift von Deine Übungen auf Übungen gekürzt. Hilfe und Dokumentation angepasst.
- Reine Textänderung statisch geprüft; Xcode-Build und Sichtprüfung ausstehend.

## 0.11.0 – Gemeinsamer Kommentar pro Trainingstag

- Notizsymbol neben dem Tagesdatum mit eigenständigem Kommentar-Editor, lokalem Entwurf und bestätigtem Löschen.
- Kommentare unter den Übungen anzeigen. Notizen bleiben bei Trainings-/Übungslöschung erhalten, auch als Tag ohne Trainings.
- Text/TXT ergänzen Notiz am Tagesende, JSON schemaVersion 2 enthält dayNotes, Excel eine Tageskommentar-Spalte. Notiztage ohne Trainings sind exportierbar.
- Eigenständiges SwiftData-Modell TrainingDayNote ergänzt; Alles löschen berücksichtigt es.
- t27 erledigt, Hilfe und Dokumentation sowie Speicher-/Exporttests ergänzt.
- Swift-Syntax und statische Konsistenz geprüft. Xcode-Build, Swift-Tests, Store-Update über 0.10.2 und Geräteprüfung ausstehend.

## 0.10.2 – Exportansicht vereinfachen

- Erklärungstext unter den vier Exportaktionen entfernt. Die Vorschau folgt direkt.
- Entfernten Footer und Versionskonsistenz statisch geprüft. Xcode-Build und Sichtprüfung ausstehend.

## 0.10.1 – Exportreihenfolge und gemeinsame Aktionen

- Neueste Trainingstage zuerst in Text, Vorschau, JSON und Excel; innerhalb eines Tages die Übungsreihenfolge der Startseite.
- Text kopieren, Textdatei, Excel und JSON unmittelbar untereinander unter Export; Vorschau darunter.
- Bestehende Exporttests und Dokumentation angepasst. Swift-Syntax und statische Konsistenz geprüft; Xcode-Build, Swift-Tests und Geräteprüfung ausstehend.

## 0.10.0 – Zeitraumexport für OneNote, JSON und Excel

- Exportseite über das Teilen-Symbol ergänzt. Monat/Jahr oder freies Von–Bis wie in Cashuvo; beide Randtage vollständig eingeschlossen.
- Vorschau und Text kopieren mit einem Absatz je Trainingstag, chronologisch aufsteigend, Übungen in ihrer Reihenfolge. Nur Arbeitsgruppen bei Satztypen, alle Einheiten bei Andere, Bewertungszeichen vor den Angaben.
- Textdatei, JSON mit sämtlichen Trainingsgruppen und IDs sowie echte XLSX-Datei mit einer Zeile je Gruppe/Einheit. Dateinamen Trainuvo_Export_<Start>_<Ende>.
- Cashuvos ZIP-/XML-Erzeugung für XLSX übernommen; Freitexte werden als Textzellen geschrieben. Keine Modell- oder Datenänderung.
- t19 erledigt. Tests für Zeitraumgrenzen einschließlich Zeitumstellung, Text, JSON und XLSX-Struktur/CRC/XML ergänzt.
- Swift-Syntax und statische Konsistenz geprüft. Xcode-Build, Swift-Tests, Excel-Öffnen und Einfügen in OneNote ausstehend.

## 0.9.1 – Farbige Trainingsbewertungen

- -- Dunkelrot, - Rot, o Grau, + Grün und ++ Dunkelgrün in Auswahl, Tagesübersicht und Verlauf eingeführt.
- Ausgewählte Bewertung durch einen kräftigen farbigen Rahmen und dezenten Hintergrund hervorgehoben. Zeichen, Beschriftungen und VoiceOver-Auswahlstatus bleiben erhalten.
- Gemeinsame Farbzuordnung mit Hell-/Dunkelvarianten im Assetkatalog; gespeicherte Daten und Bewertungswerte unverändert.
- Hilfe und Dokumentation aktualisiert, t34 erledigt.
- Swift-Syntax, Farbassets und statische Konsistenz geprüft. Xcode-Build und Sichtprüfung auf dem Gerät ausstehend.

## 0.9.0 – Satzübungen und freie Einheiten mit zwei Feldern

- Auswahl auf Krafttraining, Satzübung und Andere beschränkt. Bisherige Typwerte ergometer, swimming und jogging werden als Andere gelesen; Daten und Vorlagen bleiben erhalten.
- Satzübungen bieten Sätze, Vorauswahl, Arbeitsgruppe und freie rechte Angaben ohne kg. Ein optionales Freitextziel wird ohne Prozentwert angezeigt.
- Andere verwendet zwei freie Felder je Einheit, etwa 200 W / 30 min. Vorlagen unterstützen ein oder beide Felder. Neue Trainings übernehmen beide Angaben als unabhängige Kopien.
- Alle fünf Bewertungen für jeden Übungstyp aktiviert. Die Bewertung gilt für den gesamten Eintrag und steht vor den Sätzen bzw. der ersten freien Einheit.
- Optionale Felder detailText an SetGroup und ExerciseSetTemplate sowie targetDescription an Exercise ergänzt. Bestehende Gewichte und Beziehungen unverändert.
- t31–t33 erledigt, Hilfe, Dokumentation und Tests angepasst.
- Swift-Syntax und statische Konsistenz geprüft. Xcode-Build, Swift-Tests, Store-Update und Geräteprüfung ausstehend.

## 0.8.0 – Symmetrische Bewertung und Freitextvorlagen

- Bewertung auf -- Sehr schwer, - Schwer, o Neutral, + Leicht und ++ Sehr leicht erweitert. Bestehende Rohwerte und Symbole bleiben erhalten.
- Bewertung in Tagesübersicht und Verlauf links vor die Sätze verschoben; Gewichtsspalte bleibt rechtsbündig.
- Geordnete Vorlagen für Freitext-Trainingseinheiten in der Übungsbearbeitung ergänzt. Neue Trainings übernehmen die passenden Texte; bestehende Trainings bleiben unabhängig.
- Vorlagen speichern ihren Typ als optionales Feld. Bestehende Vorlagen gelten als Krafttraining; Typwechsel erhalten die Vorlagen anderer Typen.
- t29 und t30 erledigt, Hilfe, Tests und Dokumentation aktualisiert.
- Swift-Syntax und statische Konsistenz geprüft. Xcode-Build, Swift-Tests, Store-Update und Geräteprüfung ausstehend.

## 0.7.0 – Weitere Übungstypen mit Freitext

- Übungstypen Krafttraining, Ergometer, Schwimmen, Joggen und Andere ergänzt.
- Die vier zusätzlichen Typen verwenden freie Trainingseinheiten mit normaler Tastatur. Mehrere Einheiten sind möglich.
- Karten, Tagesübersicht und Verlauf zeigen passende Texte bzw. Krafttrainingsdaten. Der Startbereich heißt Deine Übungen.
- Übung und Trainingseintrag speichern ihren Typ als optionalen String. Datensätze ohne Typ gelten als Krafttraining. Jeder neue Eintrag erhält seinen eigenen Typ, damit spätere Änderungen der Übung bestehende Trainings erhalten.
- Krafttrainingsvorgaben werden bei Typwechsel beibehalten. Der Beispieldatenimport überspringt gleichnamige Übungen mit einem anderen Typ.
- Hilfe, Dokumentation und Tests aktualisiert. t28 unter Done verschoben.
- Swift-Syntax geprüft. Xcode-Build, Swift-Tests, Update-Test und Geräteprüfung ausstehend.

## 0.6.9 – Bewertung direkt auswählen

- Vier direkt antippbare Flächen mit --, -, o und + sowie kurzen Beschriftungen eingeführt.
- Die Auswahl wird blau hervorgehoben, die vollständige Bedeutung steht darüber. X entfernt die Bewertung.
- Bei großer Bedienungshilfen-Schrift werden zwei Spalten verwendet. VoiceOver erhält die volle Bedeutung und den Auswahlstatus.
- t22 unter Done verschoben. Hilfe und Dokumentation aktualisiert.
- Xcode-Build und Geräteprüfung ausstehend.

## 0.6.8 – Weitere Übungsarten vorgemerkt

- Weitere Übungsarten neben Krafttraining mit Prio 2 in Todo.md aufgenommen. Übungstypen mit passenden Einheiten und ein freier Typ Andere sind als offene Alternativen dokumentiert.

## 0.6.7 – Gewünschtes Logo eingebaut

- App-Icon durch die schräge weiße Langhantel auf blauem Verlauf ersetzt.
- Logo-Beschreibung in Projektregeln und technischer Dokumentation korrigiert.
- Iconformat geprüft. Xcode-Build und Darstellung auf dem Gerät ausstehend.

## 0.6.6 – App-Icon und Überschrift

- Ausgewähltes Logo 3 als App-Icon eingebaut: blaue Langhantel mit Fortschrittsring auf Weiß.
- Training erfassen bzw. Training bearbeiten unter die obere Buttonleiste verschoben, mit dem Übungsnamen direkt darunter.
- Ziele löschen mit Erhalt der Trainings und einen gemeinsamen Tageskommentar mit Prio 3 in Todo.md aufgenommen.
- Swift-Syntax, Iconformat und Assetverknüpfung geprüft. Xcode-Build und Sichtprüfung auf dem Gerät ausstehend.

## 0.6.5 – Übung bei der Trainingserfassung deutlich anzeigen

- Übungsname als eigenständige große Überschrift oberhalb der Eingabemaske ergänzt. Er bleibt beim Scrollen und bei geöffneter Tastatur sichtbar.
- Datum separat beschriftet. Lange Übungsnamen können mehrzeilig angezeigt werden. Gilt für neue und bestehende Trainings.
- t21 unter Done verschoben und Hilfe sowie technische Dokumentation aktualisiert.
- Swift-Syntax geprüft. Xcode-Build und Sichtprüfung auf dem Gerät ausstehend.

## 0.6.4 – Zweisprachigkeit vorgemerkt

- Deutsch und Englisch für App-Oberfläche, Hilfe und Fehlermeldungen mit Prio 3 in Todo.md aufgenommen.

## 0.6.3 – Blaue Akzentfarbe

- Bedienelemente, Fortschrittsanzeigen und Arbeitsgewicht-Markierungen auf Blau umgestellt.
- AccentColor für helle und dunkle Darstellung mit Blau belegt und Farbvorgabe in den Projektregeln festgehalten.
- Xcode-Build und Sichtprüfung auf dem Gerät ausstehend.

## 0.6.2 – Weitere Verbesserungen vorgemerkt

- Eindeutige Übungsanzeige bei der Trainingserfassung mit Prio 1 in Todo.md aufgenommen.
- Überarbeitung der Darstellung der Arbeitsgewicht-Bewertung mit Prio 2 aufgenommen.

## 0.6.1 – Export und Logo vorgemerkt

- JSON-, Excel- und formatierten Text-Export für OneNote unter Prio 2 in Todo.md aufgenommen.
- Logo und App-Icon mit Langhantelmotiv unter Prio 2 vorgemerkt.

## 0.6.0 – Training direkt von der Zielkarte erfassen

- Zahnrad und Hilfe nach rechts oben verschoben.
- Stift neben Deine Ziele öffnet die Verwaltung zum Anlegen und Sortieren von Übungen.
- Jede Zielkarte erhält einen eigenen Plus-Button für die direkte Trainingserfassung.
- Neue Trainings fokussieren nach dem Aufbau der Maske das erste kg-Feld mit numerischer Tastatur und Fertig-Taste, analog zum Cashuvo-Ablauf.
- Tastaturfokus nach Satzgruppe und Eingabefeld eindeutig zugeordnet. Hilfe, Dokumentation und Projektregeln aktualisiert.
- Xcode-Build und Sicht-/Tastaturprüfung auf dem Gerät ausstehend.

## 0.5.3 – Einzelnes Training sichtbar löschen

- Im geöffneten bestehenden Training einen sichtbaren Button „Dieses Training löschen“ mit Bestätigung ergänzt.
- Tageszeilen auf der Startseite öffnen direkt den jeweiligen Trainingseintrag.
- Der Löschbutton verwendet denselben abgesicherten Löschpfad mit getrennter Übungsbeziehung. Die Übung, Standardsätze und andere Trainingseinträge werden erhalten.
- Vollständiges Durchwischen im Übungsverlauf deaktiviert, sodass die Löschaktion bewusst ausgewählt wird.
- Hilfe und Dokumentation aktualisiert. Xcode-Build und Geräteprüfung ausstehend.

## 0.5.2 – Explizite Identifizierung in SwiftUI-Listen

- Die Satzgruppen-Schleife in TrainingSummary verwendet die gespeicherte UUID explizit als ForEach-ID. Damit benötigt diese Schleife keine abgeleitete Identifiable-Konformität des Elements.
- Weitere ForEach-Schleifen über gespeicherte Übungen und Trainings ebenfalls auf explizite IDs umgestellt.
- Swift-Syntaxprüfung erfolgt. Xcode-Build und Sichtprüfung auf dem Mac ausstehend.

## 0.5.1 – Zweiter Beispieltrainingstag

- Beispieltrainings vom 14.11.2026 ergänzt. Die Arbeitsgewichte liegen jeweils 2 kg unter denen vom 17.11.2026: Press 50 kg, Kniebeuge 88 kg, Bankdrücken 83 kg, Kreuzheben 98 kg.
- Erneuter Beispieldatenimport ergänzt den fehlenden Tag und überspringt identische vorhandene Einträge.
- Hilfe, Dokumentation und Importtests aktualisiert. Xcode-Build, Swift-Tests und Sichtprüfung auf dem Mac ausstehend.

## 0.5.0 – Trainingstage und Einstellungen

- Startseite nach Trainingstag zusammengefasst. Pro Trainingseintrag eine kompakte Zeile mit Übung, Arbeits-Satzgruppe, Gewicht und optionaler Bewertung.
- Löschablauf überarbeitet. Die Verbindung vom Training zur Übung wird vor dem Löschen gelöst, die Rückbeziehungen sind explizit nullify. Eine eindeutig zugeordnete Bestätigung unterscheidet Training und Übung.
- Regressionstests für das Löschen einzelner und letzter Trainings mit Erhalt der Übung und ihrer Standardsätze ergänzt. Die genaue Ursache des auf dem Gerät beobachteten Fehlers ist ohne Xcode-Lauf nicht abschließend nachgewiesen.
- Einstellungsseite über Zahnrad mit bestätigtem Alles löschen und wiederholt nutzbarem Beispieldatenimport.
- Press, Kniebeuge, Bankdrücken und Kreuzheben mit den vorgegebenen Zielen, Standardsätzen und Trainings vom 17.11.2026 ergänzt. Kreuzheben verwendet die drei aufgeführten Gruppen. Die letzte Gruppe ist jeweils das Arbeitsgewicht.
- Dokumentation und Hilfe aktualisiert. Xcode-Build, Swift-Tests, Update-Test und Geräteprüfung sind ausstehend.

## 0.4.0 – Anstrengung beim Arbeitsgewicht

- Optionale Bewertung pro Training ergänzt: -- Sehr schwer, - Schwer, o OK und + Leicht – Steigerung möglich.
- Kompakte Menüauswahl unter den Satzgruppen. Neue Trainings beginnen ohne Bewertung, bestehende Bewertungen lassen sich bearbeiten und entfernen.
- Bewertungssymbol links vor dem Arbeitsgewicht im Verlauf und in der Startseiten-Zusammenfassung. Feste, mit der Textgröße skalierende Symbolspalte erhält die Ausrichtung der Gewichte.
- Trainingsmodell additiv um ein optionales Bewertungsfeld erweitert. Bestehende Einträge bleiben zunächst unbewertet.
- Hilfe, Dokumentation und Tests aktualisiert. Xcode-Build, Swift-Tests, Update-Test und Sichtprüfung auf dem Mac ausstehend.

## 0.3.1 – Kompakte Trainingserfassung

- Jede Satzgruppe zeigt Arbeitsgewicht-Markierung, Satztext, Vorauswahl und kg-Eingabe in einer Zeile.
- Vier Satzgruppen auf einem iPhone-15-Bildschirm bei Standardtextgröße als Layoutziel. Übungsname und Datum stehen in einer Zeile.
- Entfernen über das Satzmenü oder per Wischgeste. Kurze Hinweise, Hilfe und Dokumentation angepasst.
- Swift-Syntaxprüfung erfolgt. Xcode-Build und Sichtprüfung auf dem Gerät sind ausstehend.

## 0.3.0 – Übungen sortieren und Gewichte ausrichten

- Zielkarten auf der Startseite über „Sortieren“ manuell anordnen. Die Reihenfolge wird dauerhaft gespeichert, neue Übungen werden angehängt.
- Bestehende Übungen starten alphabetisch, bis eine Reihenfolge gespeichert wird.
- Arbeitsgewicht-Markierung links neben das Gewicht verschoben. Die Gewichte stehen rechtsbündig untereinander, auch bei mehreren Satzgruppen.
- Hilfe und Dokumentation aktualisiert.
- Xcode-Build, automatisierte Tests, Update- und Sichtprüfung sind auf dem Mac ausstehend.

## 0.2.0 – Standardsätze pro Übung

- Satzgruppen in fester Reihenfolge pro Übung hinterlegen und mit Pfeilen umordnen.
- Standardsatzgruppe als Arbeitsgewicht markieren. Neue Trainings übernehmen die Gruppen und Markierung mit leeren Gewichtsfeldern.
- Vorauswahl 1 × 3 und 1 × 5 in Übungsverwaltung und Trainingserfassung ergänzt.
- Bestehende Trainings behalten ihre Satzgruppen und Gewichte. Ohne hinterlegte Standardsätze bleibt das letzte Training der Vorschlag.
- Datenmodell um ExerciseSetTemplate ergänzt. Hilfe, Dokumentation und Testfälle erweitert.
- Xcode-Build, automatisierte Tests, Update-Test über 0.1.1 und Sichtprüfung auf dem Mac ausstehend.

## 0.1.1 – Kompakte Zielkarten

- Zielgewicht, erreichtes Arbeitsgewicht und Trainingsdatum in einer gemeinsamen Zeile.
- Prozentwert in die Titelzeile verschoben und Kartenabstände reduziert, damit vier Übungsziele bei Standardtextgröße auf einen iPhone-15-Bildschirm im Hochformat passen.
- Hilfe und Dokumentation angepasst.
- Sichtprüfung auf dem iPhone 15 und Xcode-Build ausstehend.

## 0.1.0 – Erste Vorabversion

- Übungen und optionale Zielgewichte verwalten.
- Trainings mit Datum und frei formulierbaren Satzgruppen erfassen, bearbeiten und löschen.
- Vorauswahl für 3 × 5, 3 × 3 und 5 × 3 sowie unterschiedliche Gewichte für Aufwärm- und Arbeitssätze.
- Arbeitsgewicht pro Training markieren und daraus den Zielfortschritt berechnen.
- Startseite mit Zielkarten und letztem Trainingstag sowie Verlauf pro Übung.
- Lokale SwiftData-Speicherung und Hilfe in der App.
- README und gemeinsame technische Dokumentation angelegt.
- Git ignoriert lokale Finder- und Xcode-Benutzereinstellungen.

### Prüfstand

Quelltexte und Projektverknüpfung statisch geprüft. Xcode-Build, automatisierte Swift-Tests und Simulator-/Gerätetest sind auf dem Mac ausstehend. Die konkreten Schritte stehen in DeveloperDocu.md.
