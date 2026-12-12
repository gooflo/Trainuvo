# Trainuvo

## Einstieg in einen neuen Chat

Diese Datei ist der zentrale Einstieg für Trainuvo in Codex und ChatGPT Work. Lies zu Beginn jedes neuen Projektchats mit Zugriff auf das Repository die [allgemeinen Projektregeln](AGENTS_general.md) und ermittle ausgehend vom Repository-Hauptverzeichnis alle weiteren `AGENTS*.md`-Dateien, die für den Auftrag gelten. Lies auch diese vollständig, einschließlich der Regeln in betroffenen Unterverzeichnissen.

Lies danach die aktuelle [Chat-Übergabe](HandoverChat.md) vollständig. Prüfe den lokalen Arbeitsbaum, den Stand von `main` und den Stand des Remotes. Gleiche die Übergabe mit [README.md](README.md), [DeveloperDocu.md](DeveloperDocu.md), [Changelog.md](Changelog.md), [Todo.md](Todo.md) und [AppStoreRelease.md](AppStoreRelease.md) ab. Pflege die Übergabe nach den allgemeinen Projektregeln.

## Entwicklung und Git

- Trainuvo ist eine native iOS- und iPadOS-App zur Dokumentation von Krafttraining und Trainingszielen. Verwende SwiftUI und SwiftData.
- Unterstützte Übungstypen sind Krafttraining, Satzübung und Andere. Krafttraining verwendet kg, Satzübung dieselben Satzgruppen mit einer freien rechten Angabe ohne feste Einheit und Andere zwei freie Felder je Trainingseinheit. Frühere Typwerte ergometer, swimming und jogging werden ohne Datenverlust als Andere gelesen. Jeder Trainingseintrag speichert seinen Typ, sodass spätere Änderungen der Übung frühere Einträge erhalten.
- Verwende Blau als primäre Akzentfarbe für Bedienelemente, Arbeitsgewicht-Markierungen und Fortschrittsanzeigen.
- Das ausgewählte Logo zeigt eine schräge weiße Langhantel auf blauem Verlauf. Das App-Icon liegt im Assetkatalog unter AppIcon.
- Halte die lokale Arbeitskopie auf dem Mac außerhalb von iCloud Drive. Arbeite direkt auf `main` im privaten GitHub-Repository. In ChatGPT Work committet der Assistent vereinbarte Änderungen. Florian testet in Xcode. Für einen nötigen Pull gelten die gemeinsamen Git-Regeln. Anschließend setzt und pusht Florian das Release-Tag. In Codex gilt der Abschnitt [Codex-spezifischer Entwicklungs- und Release-Prozess](AGENTS_general.md#codex-spezifischer-entwicklungs--und-release-prozess).
- Beschreibe Bedienungsschritte zuerst für Xcode. Gib bei der Übergabe einen konkreten Simulator- oder Gerätetest an und vermerke, wenn kein Xcode-Build oder Gerätetest möglich war.
- Verwende für Simulator-Builds, App-Starts und Tests die normale Xcode-Signierung mit den CloudKit-Entitlements des Trainuvo-Targets. Setze weder in Xcode noch in `xcodebuild` die Signierung außer Kraft, insbesondere nicht mit `CODE_SIGNING_ALLOWED=NO`. Bei einem Signierungsfehler zuerst die Ursache in Xcode unter **Signing & Capabilities** und in den Build-Argumenten prüfen. Den Lauf erst mit regulärer Signierung wiederholen.

## Versionierung und Veröffentlichung

- Versionsanzeige in der Hilfe analog Cashuvo als eine dezente Textzeile in einem eigenen Abschnitt oberhalb der übrigen Hilfe: Version <extern> (<Build>), v<intern>. Alle Werte aus Bundle.main lesen.

- Pflege die interne SemVer-Version in README und Changelog. `0.x.x` bezeichnet Vorstufen, `1.0.0` die erste nutzbare Version.
- Externe App-Store-/TestFlight-Versionen wieder dreiteilig als Major.Minor.Patch führen (z. B. 1.0.0); interne SemVer bleibt ebenfalls dreiteilig, mit eigenständiger Buildnummer. Die Rückkehr zum dreiteiligen Format für Build 13 behält intern 0.17.0. Führe die externe App-Store-Version und die Buildnummer separat. Stimme Änderungen der externen Version ab und ordne jeden hochgeladenen Build einem Commit oder Tag zu.
- TestFlight und die öffentliche App-Store-Veröffentlichung separat abstimmen.

## Bedienung und Sicherheitsabfragen

- Bei Sicherheitsabfragen vor Export, Import, Löschen oder anderen folgenreichen Aktionen stets eine sichtbare Abbrechen-Schaltfläche zusätzlich zur eigentlichen Aktion anbieten (in einer späteren englischen Oberfläche Cancel, keine kombinierte Beschriftung Abbrechen / Cancel), auch auf dem iPad. Nicht allein auf Tippen außerhalb eines Popovers als Abbruch verlassen.

## Trainingsdaten

- Erhalte vorhandene Trainingseinheiten, Übungen, Sätze und Ziele bei Updates. Prüfe Änderungen am SwiftData-Modell mit Daten aus einer älteren App-Version, sobald eine solche Version verteilt wurde.
- Verwende in Tests Beispieldaten und prüfe bei Änderungen an der Trainingserfassung auch den Verlauf und die davon betroffenen Ziele.

- Das Löschen eines Trainings erhält die zugehörige Übung und ihre Standardsätze, auch beim letzten Training. Eine Übung wird über ihre separate Löschaktion oder das bestätigte „Alles löschen“ entfernt. Löschänderungen mit einem Test für den letzten Trainingseintrag absichern.

- Neue Trainings über das Plus auf der Zielkarte direkt öffnen. Bei Krafttraining das erste kg-Feld mit numerischer Tastatur, bei Satzübungen die erste rechte Angabe mit normaler Tastatur fokussieren. Andere fokussiert links, bei nur links vorbelegter Vorlage rechts. Die Tastaturen bieten „Fertig“. Die automatische Fokussierung soll vorhandene Benutzereingaben nicht überschreiben.

- Die optionale Bewertung gilt für den gesamten Trainingseintrag und ist bei allen drei Übungstypen verfügbar. Bewertungen verwenden -- Sehr schwer (Dunkelrot), - Schwer (Rot), o Neutral (Grau), + Leicht (Grün) und ++ Sehr leicht (Dunkelgrün). Die Farben gelten in Auswahl und Zusammenfassungen mit Varianten für Hell/Dunkel. Die ausgewählte Bewertung hat einen kräftigen Rahmen in ihrer Farbe; die Symbole und VoiceOver-Bedeutungen bleiben erhalten. Im Verlauf und in der Tagesübersicht stehen sie links vor den Sätzen bzw. der ersten freien Trainingseinheit.
- Vorlagen für Satzgruppen bzw. freie Trainingseinheiten gelten pro Übung und Übungstyp. Typwechsel erhalten die Vorlagen anderer Typen; Vorlagenänderungen verändern keine bestehenden Trainings.

## Aufgaben und Testbefunde

- Führe Aufgaben und Testbefunde in [Todo.md](Todo.md). Vergib fortlaufende Kennungen wie `t01` und behalte sie bei.
- Führe neue und zurückgestellte Einträge unter **Open**. Verschiebe umgesetzte Einträge mit der internen Trainuvo-Version nach **Done** und vermerke ausstehende Prüfungen beim Eintrag.
- Jede Todo-Übersicht als kompakte Tabelle mit ID, Priorität, Beschreibung und Status (Validierung/Freigabe ausstehend, in Bearbeitung, noch zu bearbeiten oder zurückgestellt) ausgeben. Bei offenen Validierungen den konkret ausstehenden Test bzw. die Freigabe nennen; bei teilweise umgesetzten Todos auch noch nötige Arbeiten nennen. Nach Priorität sortieren.

## Dokumentation

- Pflege `README.md` als kompakten Einstieg mit Zweck, aktuellem Funktionsumfang, Voraussetzungen, Nutzung, interner Version und Entwicklungsstand sowie Links zur weiteren Dokumentation.
- Führe Änderungen pro interner Version in `Changelog.md`.
- Führe die gesamte technische Dokumentation gemeinsam in `DeveloperDocu.md`. Sie umfasst Entwicklungsumgebung und Einrichtung, Architektur und Datenmodell, Geschäftsregeln und technische Abläufe, Build und Tests sowie Veröffentlichung.
- Pflege `DeveloperDocu.md` bei Änderungen an diesen Themen im selben Commit mit. Lege README, Changelog und DeveloperDocu mit der ersten App-Version an.

- Exporte verwenden Monat/Jahr oder Von–Bis analog Cashuvo. OneNote-Text enthält einen Absatz je Trainingstag, absteigende Tage, Übungsreihenfolge und Bewertung vor den Angaben; nur Arbeitsgruppen bei Satztypen, alle freien Einheiten bei Andere. JSON und Excel enthalten alle Gruppen. Standardname für TXT/XLSX/JSON: Trainuvo_Export.<Endung>. Vor dem System-Teilen den Dateinamen wie in Cashuvo editierbar anbieten, mit fester Endung und Validierung.

- Kommentare gelten pro Trainingstag und werden unabhängig von Übungen/Trainings gespeichert. Ihre Löschung erhält Trainings; Trainings-/Übungslöschung erhält Tagesnotizen. Tage mit Notizen bleiben ohne Trainings sichtbar und exportierbar. Alles löschen entfernt auch Tagesnotizen.

## TestFlight und Ankündigungen

- Interne SemVer-Version, externe App-Version und Buildnummer getrennt führen. Während der Testphase die externe Version möglichst stabil halten; Änderungen vorher abstimmen. Die nächste Buildnummer anhand des Release-Protokolls in [AppStoreRelease.md](AppStoreRelease.md) bestimmen. Bei eindeutiger Historie nach dem letzten erfolgreichen Upload die nächste fortlaufende Nummer verwenden. Bei einer Lücke, widersprüchlichen Angaben oder einem unklaren Uploadstatus Florian zuerst nach der freien Nummer fragen. Eine routinemäßige Abfrage in App Store Connect entfällt.
- Versionsstand siehe [AppStoreRelease.md](AppStoreRelease.md). Weitere Testgruppen und öffentliche App-Store-Veröffentlichung nicht freigegeben.
- Wenn Florian „publishen“, „publizieren“, „veröffentlichen“ oder Ähnliches sagt, die kurze TestFlight-Checkliste und den vollständigen WhatsApp-Entwurf für den vorgesehenen Build in derselben Antwort ausgeben:
  1. Den Release-Commit taggen und das Tag pushen. In ChatGPT Work übernimmt Florian diesen Schritt, in Codex übernimmt ihn Codex bei entsprechender Beauftragung.
  2. Archivieren und hochladen; externe Version und Build im Organizer prüfen. Automatische Buildnummernverwaltung für eine eindeutige Zuordnung abwählen, sofern angeboten.
  3. In App Store Connect unter der vorgesehenen externen Version beim bereiten Build die Testgruppe hinzufügen. Build-Uploads kann währenddessen noch Verarbeitung läuft zeigen.
  4. Zur Prüfung übermitteln, wenn die Schaltfläche angezeigt wird.
  5. Update in WhatsApp nach den gemeinsamen TestFlight-Regeln ankündigen.
- In ChatGPT Work vor dem Upload an Tag und Push mit Include tags erinnern. In Codex den Tag gemäß dem vereinbarten Release-Ablauf auf GitHub prüfen. Bereits veröffentlichte Tags nicht verschieben. Öffentliche App-Store-Veröffentlichung separat abstimmen.
- WhatsApp-Ankündigungen nach den [gemeinsamen Regeln](AGENTS_general.md#whatsapp-ankündigungen-für-ios-apps) verfassen. TestFlight-Ankündigungen mit dem exakten Satz „Viel Spaß beim Testen!“ abschließen. Auf Rückmeldungs- und Screenshot-Aufrufe verzichten.
- Für die Verfügbarkeit gelten die gemeinsamen TestFlight-Regeln. Keine Nachrichten ohne gesonderten Auftrag versenden.

## SwiftData und CloudKit

- TrainuvoSchemaV1 entspricht dem ausgelieferten Modell aus v0.12.0 und 0.12.1 und bleibt unverändert. V2 aus 0.13.0–0.13.3 ist in TrainuvoSchemaV2.swift ebenfalls eingefroren. V3 aus 0.14.x ist in TrainuvoSchemaV3.swift ebenfalls eingefroren. Aktuelles Modell ist V4; spätere Modelländerungen als neues VersionedSchema mit Migrationsplan und Bestandsdaten-Test umsetzen.
- TrainuvoSchemaBeforeDayNotes sichert zusätzlich den historischen Fünf-Modell-Stand ohne TrainingDayNote. Bei Modelländerungen auch Installationen mit älteren Modellmengen testen; nicht nur den unmittelbar letzten App-Stand rekonstruieren. Migrationsfolge BeforeDayNotes → V1 → V2 → V3 → V4 erhalten.
- Bestehenden default.store und gespeicherte IDs erhalten. Bei Container-/Migrationsfehlern Fehlermeldung anzeigen; kein automatisches Löschen oder Ersatz durch einen leeren Store.
- Private CloudKit-Datenbank iCloud.com.vogtapps.Trainuvo verwenden. Kein gemeinsamer Familien-Datensatz. Beziehungen optional halten, Attribute optional oder mit Default; keine Unique-Constraints.
- Development-Schema nur im Debug-Modus und in einem isolierten temporären Store initialisieren. Vor TestFlight das geprüfte Schema nach Production deployen.
- Sync-Abnahme umfasst Update einer Bestandsinstallation und zwei Geräte desselben Accounts: Anlegen/Ändern, Offline-Nachholen, Bewertungen, Sortierung, Tageskommentare und Löschen eines letzten Trainings bei Erhalt von Übung/Vorlagen. Accountstatus nicht als abgeschlossenen Sync darstellen.


- t26 verwendet Exercise.hiddenFromHome (optional; nil = sichtbar), um Startkarten zu verbergen. Keine Übung oder Trainings dafür löschen. Verlauf, Tagesübersicht und Exporte behalten alle Trainings. Ausgeblendete Karten über das Stift-Menü wieder zugänglich machen; Flag synchronisiert, Ansichtsschalter lokal. V3/CloudKit-Schema vor TestFlight nach Production deployen.

- Die Löschabfrage einer Übung bietet immer auch Nur auf Startseite ausblenden mit Datenerhalt. Dieser Pfad setzt das Flag ausdrücklich auf true; nicht umschalten. Das dauerhafte Entfernen von Übung und Trainings bleibt eine separate destruktive Auswahl.

- Sichtbarkeit pro Übung über den Schalter Einblenden auf Startseite direkt über Training erfassen anbieten. Beim Umschalten bleibt die Detailansicht geöffnet. Das Stift-Menü kann ausgeblendete Karten zur Wiederherstellung anzeigen.

- Bei Anzeige ausgeblendeter Startkarten diese mit eye.slash und Ausgeblendet kennzeichnen; regulär sichtbare Karten behalten ihre Darstellung. Die Kennzeichnung folgt dem gespeicherten Flag und entfällt nach dauerhaftem Einblenden.

- t40: Satz-Checkboxen für Krafttraining/Satzübung, eine je Satz bei eindeutigem NxM (x/×), maximal 100 Sätze. SetGroup.completedSetsRawValue speichert optionale, kommaseparierte Satznummern ab 1, nil = keine Häkchen. Neue Trainings übernehmen keine Häkchen aus Vorlagen/letztem Training. Speichern/Abbrechen wie andere Trainingsfelder; Satzreduktion verwirft überzählige Häkchen. Vor TestFlight V4-Feld in Development initialisieren, prüfen und nach Production deployen.

- Seit 0.16.0 iPhone-Karten kompakt mit Namen/Prozent/Plus/Balken, ohne Detailzeile; iPad behält Detailinfos. Ziel/erreichter Wert/letztes Datum müssen in der Übungsansicht verfügbar bleiben. Bewertung zeigt nur fünf farbige Symbole unter Bewertung (sehr schwer ... sehr leicht), VoiceOver behält die Bedeutung. Trainingsdatum unter Satzgruppen/Einheiten und Bewertung.

- Zielgewichtsrechner in Einstellungen separat halten: Körpergewicht lokal per AppStorage/UserDefaults für erneutes Öffnen und App-Neustart speichern, keine iCloud-Synchronisierung, Faktoren Kniebeuge 100 %, Press 40 %, Kreuzheben 130 %, Bankdrücken 75 %. Ergebnisse anzeigen, keine Übungen/Ziele automatisch anlegen oder ändern. Abgestimmte Herkunftsangabe und persönliche Empfehlung durch Florian mit Link https://workittraining.de/ erhalten.

- Gemeinsames CSV-Format für Import/Export einzelner und mehrerer Kraftübungen: Training-ID;Übung;Datum;Satzgruppe;Sätze;Gewicht;Arbeitsgruppe;Bewertung;Tagesnotiz. Alle Satzgruppen einschließlich 0 kg erhalten; eine Zeile je Gruppe, gleiche Trainings-ID, Reihenfolge ab 1 und genau eine Arbeitsgruppe. Altes Acht- und Vier-Spaltenformat weiter importieren. Gesamtexport/-import unter Einstellungen, Einzelimport mit Namensbestätigung; Mehrübungsdateien dort sperren. Neue Übungen nur nach expliziter Auswahl. Trainingskonflikte nur zusätzlich anlegen, niemals überschreiben; UUID erhalten, bei bestätigter ID-Kollision neue UUID. Tagesnotiz beim Export nur in der ersten Zeile des Kalendertags ausgeben; identische Wiederholungen beim Import weiterhin deduplizieren; reine Notizzeilen nur Datum und Tagesnotiz. Gesamt-CSV enthält alle Notiztage, Einzel-CSV nur Notizen zu exportierten Trainingstagen. Notizen unabhängig von Trainings importierbar, abweichende Alternativen explizit auswählen oder bestehende behalten; nie still überschreiben. Vor Save aktuellen Bestand erneut prüfen; isolierter Kontext ohne Autosave/atomarer Save, Abbrechen sichtbar. UTF-8/UTF-16 mit BOM, Semikolon, Quotes/mehrzeilige Felder; 2 MB/10.000 Datenzeilen. Export im vorhandenen Zeitraum-/Dateinamenfluss, neueste Tage zuerst. CSV umfasst keine Ziele, Vorlagen, Satzhäkchen oder Uhrzeiten; kein vollständiges Backup. V4 unverändert. CSV-Export grundsätzlich sämtliche Datenfelder einschließlich leerer Tagesnotizen in doppelte Anführungszeichen setzen; enthaltene Anführungszeichen verdoppeln. Dies gilt ebenso für erzeugte Trainuvo-Importdateien.

- t51: Gewichtsdiagramm nur in aktueller Kraftübungsansicht vor dem Verlauf. Tagesmaximum ausschließlich aus Arbeitsgruppen gespeicherter Krafttrainings, Aufwärmgruppen ignorieren. Details behalten alle Trainings des Tages mit Satzvorgabe/Bewertung. Kalenderbasierte Zeiträume 1/3/6 Monate, 1 Jahr, Alles bis heute; Standard 1 Monat. Die kg-Skala folgt den sichtbaren Tageswerten mit etwas Rand. Das Ziel erscheint innerhalb der Skala als grüne, gestrichelte Linie und außerhalb mit einem Richtungspfeil neben der Zielangabe. Keine Änderungen am V4-Modell oder an gespeicherten Werten.

- Simulator-Dateiaustausch künftig zuerst per Finder über die allgemeine lokale Ablage der Dateien-App: get_app_container booted com.apple.DocumentsApp groups, zurückgegebenen Pfad für group.com.apple.FileProvider.LocalStorage auswählen, Unterordner File Provider Storage im Finder öffnen. CSV erscheint direkt unter Auf meinem iPhone. Finder-Kopieren von Florian am 28.11.2026 bestätigt; nicht pauschal rsync verlangen. Gerätespezifische Pfade neu ermitteln; Details und Grenzen in DeveloperDocu.md. Der Trainuvo-App-Documents-Ordner war in dieser Simulatorinstallation nicht zugänglich; Ursache ungeklärt.

- Import/Export seit 0.20.1: Aktionen Krafttrainings exportieren (CSV), Krafttrainings importieren (CSV), Format Krafttrainings (CSV); erklärender Text direkt bei der zugehörigen Aktion. Dateinamendialog Sichern/Exportieren, Abbruch nur Abbrechen. Im Import vollständige Inhaltsüberschrift Krafttrainings aus einer CSV-Datei importieren, kurze Navigation CSV-Import und primäre Importieren-Aktion fest unten außerhalb der Toolbar. Ohne gültige Auswahl deaktiviert lassen. System-Dateidialog weiter verwenden; iOS-Listenansicht nicht über private APIs erzwingen. t54 schließt seit 0.22.0 nach erfolgreichem Save; Erfolgsmeldung nach Sheet-onDismiss in der aufrufenden Ansicht, Fehler bleiben im Import.

- Seit 0.20.2: Diagrammsektion in der Kraftübungsansicht Trainingsverlauf nennen, gleichnamigen Header der darunterliegenden Liste dort weglassen. Erklärenden Hinweis unter dem Diagramm nicht anzeigen; Zielwertanzeige und Tagesdetails erhalten. Bei Satzübung/Andere bleibt der Trainingsverlauf-Header der Liste bestehen.

- Seit 0.21.0: Trainingsverlauf horizontal über historische Tagespunkte verschiebbar, Pinch verändert den zeitlichen Ausschnitt um dessen Mitte (mindestens sieben Tage, maximal verfügbare Achse bis heute). Kalenderbasierte Zeitraumauswahl setzt auf die jüngsten Monate zurück, Alles zeigt die gesamte Historie. Tatsächlichen Datumsbereich anzeigen, keine Gesten-Erklärung unter dem Diagramm. Punktwahl und VoiceOver wählen sichtbare Tage. Vertikales Scrollen der Übungsansicht erhalten. Keine Daten-/Schemaänderung.

- Seit 0.22.0 (t53): Einstellungen → Trainings nach Zeitraum löschen bietet Von–Bis einschließlich beider lokalen Kalendertage für alle Übungen/Typen. Anzahl und Zeitraum vor endgültiger Löschung bestätigen, Abbrechen sichtbar. Trainings mit eigenen Gruppen löschen, Übungen/Ziele/Vorlagen/Tagesnotizen/außerhalb liegende Trainings erhalten. Isolierter Kontext ohne Autosave, ein atomarer Save, Rollback bei Fehler; gespeicherte Auswahl unmittelbar davor gegen Vorschau-IDs prüfen und bei Änderung erneute Bestätigung verlangen. iCloud-Löschwirkung verständlich anzeigen. Modell V4 unverändert.

- Seit 0.22.0 (t56): Datei-Export aus Einstellungen und Übung nach erfolgreichem nativen Teilen/Sichern automatisch bis zur aufrufenden Ansicht schließen. completionWithItemsHandler muss completed und keinen Fehler melden. Teilen-Sheet vollständig schließen, dann Dateinamendialog, danach Exportansicht per onDismiss; Einstellungen/Übung erhalten. Reihenfolge von UIKit-Ergebnis und SwiftUI-onDismiss absichern, Rückmeldungen nur einmal und für den aktuellen Versuch verwerten. Abbrechen schließt keine übergeordneten Exportansichten, Fehler sichtbar anzeigen. Text kopieren bleibt beim bisherigen Rückmeldefluss.

- Seit 0.22.1: Keine interaktive chartOverlay-Fläche vor den nativen Diagrammgesten. Punktwahl über chartXSelection mit Normalisierung auf sichtbare Trainingstage; Tap und MagnifyGesture gemeinsam über chartGesture registrieren. Horizontale Navigation verbleibt bei Swift Charts, keine eigene Drag-Geste über der Liste. Gestenabnahme nach gemeldetem Fehlschlag auf Simulator/iPhone ausdrücklich noch offen.

- Seit 0.23.0: Zeitraum als Menü-Picker mit sichtbarer aktueller Auswahl (1/3/6 Monate, 1 Jahr, Alles, Eigener Zeitraum). Wischen verschiebt den Ausschnitt bei gleichbleibender Länge und erhält die Auswahl (z. B. 1 Monat). Nur ein Zoom mit tatsächlicher Längenänderung oder ein übernommener eigener Von–Bis-Bereich setzt auf Eigener Zeitraum. Eigener Zeitraum öffnet einen Von–Bis-Entwurf mit Übernehmen/Abbrechen; Abbrechen verändert das Fenster nicht. Datumsbereich unter dem Picker jederzeit zum Bearbeiten antippbar. Beide lokalen Kalendertage exakt einschließen, auch einzelne 23-/25-Stunden-Tage; ungültige/future Bereiche sperren. Ältere eigene Bereiche erweitern die Achse, ohne gespeicherte Trainings zu verändern. Kalender-Voreinstellungen setzen die eigene Achserweiterung zurück. Keine neue interaktive Diagramm-Overlay-Fläche.
