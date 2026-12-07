# Allgemeine Projektregeln

## Zusammenarbeit

- Bei Ideen, Einschätzungen und Plänen zuerst einen konkreten Vorschlag machen und auf mein Okay warten. Einen ausdrücklich erteilten Änderungsauftrag direkt umsetzen. Zusätzliche Vorhaben wie Skripte oder einen Wechsel des Arbeitsablaufs vorher abstimmen.
- Vor Änderungen den aktuellen Stand und die vorhandene Projektdokumentation prüfen. Den Auftrag mit einer möglichst kleinen, vollständigen Änderung umsetzen.
- Bestehende Daten, Konfigurationen und Arbeitsabläufe erhalten. Änderungen an Datenmodellen oder Dateiformaten auch mit Bestandsdaten und älteren Formaten prüfen.
- Für Tests synthetische oder anonymisierte Daten verwenden. Zugangsdaten, echte Exporte mit privaten Daten und personenbezogene Nutzungsdaten aus dem Repository heraushalten.
- Den betroffenen Ablauf gezielt prüfen. Bei der Übergabe festhalten, was getestet wurde und was noch offen ist.

## Chatlänge und Übergabe

- Pflege in jedem Projekt im Repository eine kompakte `HandoverChat.md` als laufende Übergabe für einen neuen Chat. Sie ist kein Chatprotokoll und ersetzt nicht die führenden Regel-, Todo-, Changelog-, Release- und Entwicklerdateien.
- Aktualisiere die Übergabe bei jedem abgeschlossenen Änderungspaket (im selben Commit) sowie bei wichtigen Zwischenständen, Entscheidungen, Testbefunden, Freigaben, Uploads oder einem Wechsel der nächsten Aufgabe. Auch bei länger laufenden Arbeiten rechtzeitig einen verwertbaren Zwischenstand festhalten; nicht erst auf einen angekündigten Chatwechsel warten.
- Inhalt: Stand/Datum, Projekt/Repository/Branch, interne Version, geplante und bestätigte externe Versionen/Builds, öffentlicher Store-Stand, letzter relevanter fachlicher Commit und Release-Tag (keine Selbstreferenz auf den Übergabe-Commit), jüngste Änderungen, offene Todos mit Priorität und Status, ausstehende Tests/Freigaben, laufende Aufgabe und nächster konkreter Schritt. Verlinke die maßgeblichen Dokumentationsdateien; private Daten, Zugangsdaten, personenbezogene Testdaten nicht übernehmen.
- Unbestätigte Angaben ausdrücklich kennzeichnen; die tatsächliche Repository-/Remote- und Release-Situation beim Neustart erneut prüfen. Bei Widersprüchen aktuelle Quelldateien und Nutzerbestätigungen heranziehen und die Übergabe korrigieren.
- Bei umfangreichen Chats frühzeitig auf einen möglichen Wechsel hinweisen. Die verbleibende Chatkapazität ist nicht verlässlich messbar; keine genaue Restlänge oder garantierte Vorwarnung versprechen. Möglichst nach einem abgeschlossenen Entwicklungsstand wechseln.
- Bei einem neuen Chat die Lesereihenfolge in `AGENTS.md` befolgen. Die einschlägigen Regeldateien und `HandoverChat.md` vollständig lesen, den lokalen und den Remote-Stand prüfen und die Übergabe mit der aktuellen Projektdokumentation abgleichen. Nur die beauftragte Arbeit fortsetzen. Ein kurzer kopierfertiger Startprompt genügt: „Wir arbeiten an <Projekt> weiter. Bitte lies die Markdown-Dateien im Repository, insbesondere HandoverChat.md, prüfe den aktuellen Stand und setze unsere Arbeit dort fort.“

## Projektgrenzen im Chat

- Jeder Projektchat ist einem bestimmten Projekt zugeordnet. Vor Änderungen prüfen, ob das betroffene Projekt zum aktuellen Chat gehört. Die bloße Erwähnung eines anderen Projekts oder ein Änderungsauftrag dafür hebt diese Grenze nicht automatisch auf.
- Liegt für eine Änderung in einem anderen Projekt noch keine ausdrückliche Zustimmung vor, vor der Bearbeitung auf die Projektgrenze hinweisen und nach einer Ausnahme für den konkreten Auftrag fragen. Erst nach ausdrücklicher Zustimmung Änderungen vornehmen, committen oder pushen. Ohne Zustimmung den Wechsel in den zuständigen Projektchat vorschlagen.
- Eine ausdrücklich erteilte Ausnahme gilt nur für die genannten Projekte und den konkreten Auftrag. Eine ausdrücklich genehmigte gemeinsame Regeländerung darf in allen benannten Repositories umgesetzt werden; daraus entsteht keine dauerhafte Freigabe für weitere projektfremde Änderungen.

## Versionierung

- Verwende `MAJOR.MINOR.PATCH`, bei separater Buildnummer `MAJOR.MINOR.PATCH (BUILD)`.
- In ChatGPT Work die Projektversion bei jeder abgeschlossenen Änderung erhöhen, sofern für den Auftrag keine Ausnahme vereinbart ist. In Codex richtet sich die Versionserhöhung nach dem ausdrücklichen Auftrag oder dem beauftragten Kurzbefehl im Abschnitt „Codex-spezifischer Entwicklungs- und Release-Prozess“. Bei einer Versionserhöhung gilt: Inkompatible Änderungen erhöhen Major, neue Funktionen mindestens Minor, Fehlerkorrekturen und kosmetische Änderungen Patch.
- Bei einer Nachbesserung bis zur Abnahme die vereinbarte Versionierung anwenden. Falls die Versionierung für die Nachbesserung noch offen ist, vorab klären, ob dieselbe Version beibehalten oder erhöht wird.
- Erhöhe die Buildnummer für einen neuen Upload, wenn der bisherige Build bereits erfolgreich hochgeladen wurde. Die Buildnummer ist unabhängig von der Projektversion.
- Nach einer App-Store-Veröffentlichung muss für den nächsten Upload (auch TestFlight) die externe App-Store-Version erhöht werden, da der bisherige Release-Train geschlossen ist. Die bereits für den nächsten Upload vorgesehene Buildnummer beibehalten, sofern sie noch nicht erfolgreich hochgeladen wurde; nicht allein wegen der Erhöhung der externen Version erneut erhöhen oder zurücksetzen. Vor dem Upload die Verfügbarkeit prüfen. Beispiel: ein abgelehnter Upload `1.0.1 (20)` nach Veröffentlichung von `1.0.1` wird mit `1.0.2 (20)` wiederholt. Interne Version nach Absprache unverändert lassen.
- Halte die Versionsangaben in den vorgesehenen Projektdateien und im Changelog konsistent. Git-Release-Tags heißen `vMAJOR.MINOR.PATCH`.

- Bei jeder abgeschlossenen Änderung die Versionsübersicht je Projekt als Aufzählung mit drei Stichpunkten ausgeben. Das gilt auch bei reinen Dokumentations-, Regel- und Website-Änderungen ohne Versionswechsel.
  - **Interne Entwicklungsversion** mit der aktuellen internen Version.
  - **TestFlight** mit externer Version, Buildnummer und zugehöriger interner Version, sofern bekannt. Einen geplanten Upload als geplant kennzeichnen. Nach erfolgreichem Upload im Normalfall von der Verteilung an die vorgesehene Testgruppe ausgehen. Eine separate Bestätigung der Verteilung ist nicht erforderlich. Einen älteren TestFlight-Stand oder einen abweichenden Status nur nennen, wenn eine konkrete gegenteilige Information vorliegt, etwa ein fehlgeschlagener Upload oder ein für die Testgruppe nicht verfügbarer Build. Vor einem neuen Upload die freie Buildnummer prüfen.
  - **Öffentlicher App Store** mit der zuletzt veröffentlichten Version, Buildnummer und zugehöriger interner Version, sofern bekannt. Vor der ersten Veröffentlichung „noch nicht veröffentlicht“ nennen und unbestätigte öffentliche Verfügbarkeit kennzeichnen.

- In der App-Hilfe müssen die interne Projektversion und die Buildnummer sichtbar sein. Beide Werte aus den Metadaten des installierten App-Bundles lesen (projektspezifischer Schlüssel für die interne Version und `CFBundleVersion`); keine unabhängig gepflegten oder hart codierten Versionswerte anzeigen. Bei Änderungen an Versionierung oder Hilfe die Anzeige gegen die Build-Konfiguration prüfen.

- Die zuletzt öffentlich veröffentlichte App-Store-Version getrennt vom Entwicklungs- und TestFlight-Stand in `AppStoreRelease.md` dokumentieren: externe Version, Buildnummer, interne Version, Git-Tag bzw. Commit, Veröffentlichungsdatum und bestätigten Status. Vor der ersten öffentlichen Veröffentlichung ausdrücklich „noch keine öffentliche Version“ festhalten. Bei unbestätigter Verfügbarkeit den Stand als solchen kennzeichnen.
- Für jede App-Store-Veröffentlichung die vollständigen Texte für „Neu in dieser Version“ auf Deutsch und Englisch erstellen. Maßgeblich ist die Differenz zur letzten öffentlich veröffentlichten Version (Git-Tag/Commit und Changelog), nicht zum letzten TestFlight-Build. Alle relevanten nutzersichtbaren Änderungen seitdem zusammenfassen, zuerst neue Funktionen, danach Fehlerbehebungen und kleine optische Änderungen aufführen (wichtigste Änderungen zuerst; dieselbe Reihenfolge bei WhatsApp-/TestFlight-Ankündigungen verwenden) und interne Zwischenstände weglassen. Den öffentlichen Referenzstand erst nach bestätigter Veröffentlichung aktualisieren.

## WhatsApp-Ankündigungen für iOS-Apps

- TestFlight und öffentliche App-Store-Updates optisch und inhaltlich klar unterscheiden. Verbindliche Überschrift für TestFlight: `🧪🧪🧪 NEUE TESTFLIGHT-VERSION 🧪🧪🧪`. Verbindliche Überschrift für App Store: `🚀🚀🚀 NEUE APP-STORE-VERSION 🚀🚀🚀`.
- TestFlight: sichtbare Version inkl. Buildnummer, Änderungen zum vorherigen TestFlight-Build und Hinweis auf das Update in TestFlight. Für die Verfügbarkeit gelten dieselbe Annahme und dieselben Ausnahmen wie in der Versionsübersicht. Vor dem Upload den Text als Entwurf für die Verteilung vorbereiten.
- App Store: sichtbare öffentliche Version inkl. Buildnummer, Änderungen zur letzten öffentlich veröffentlichten Version und Hinweis auf das Update im App Store. Erst nach bestätigter Verfügbarkeit als veröffentlicht ankündigen; davor nur Entwurf.
- In beiden Nachrichten zuerst **Neue Funktionen** und danach **Fehlerbehebungen und kleine optische Änderungen** aufführen. Innerhalb der Abschnitte die wichtigsten Änderungen zuerst nennen und leere Abschnitte weglassen.

## Arbeit mit Git-Repositories

- Prüfe vor Änderungen den vereinbarten Branch und den aktuellen Stand des Remotes. Prüfe bei Zugriff auf eine lokale Arbeitskopie auch deren Status und erhalte vorhandene Änderungen.
- Arbeite auf dem vereinbarten Branch. Weitere Branches und Pull Requests vorher abstimmen.
- Prüfe die Änderung vor dem Commit. Fasse zusammengehörige Änderungen in einem Commit mit aussagekräftiger Nachricht zusammen.
- Nenne bei der Übergabe Branch, Commit und die konkreten Testschritte in meiner Entwicklungsumgebung. Gib Pull-Schritte nur an, wenn die Arbeitskopie, in der ich testen werde, den Änderungscommit noch benötigt.
- Erinnere mich in ChatGPT Work vor einem Release daran, den vorgesehenen Commit zu taggen und das Tag zu pushen. Prüfe auf Wunsch, ob das Remote-Tag auf den richtigen Commit zeigt. Für Codex gilt der folgende Abschnitt.
- Nimm veröffentlichte Änderungen auf einem gemeinsamen Branch per Revert-Commit zurück. Force-Pushes und Änderungen an gepushten Tags vorher abstimmen. Veröffentlichungen nur auf ausdrücklichen Auftrag ausführen.

## Zusammenarbeit zwischen lokalem Codex und ChatGPT Work

- GitHub ist die gemeinsame verbindliche Informationsbasis für beide Arbeitsumgebungen. Der vereinbarte Branch (in diesen Projekten `main`), die aktuelle Projektdokumentation und `HandoverChat.md` verbinden die getrennten Chats und Arbeitskopien.
- Vor jeder Bearbeitung den aktuellen Remote-Stand und die relevanten Projektregeln prüfen. In lokalem Codex zusätzlich den Arbeitsbaum und lokale Commits prüfen, den Remote-Stand abrufen und bei einem sauberen Arbeitsbaum fehlende Remote-Änderungen übernehmen. Bei ungesicherten oder divergierenden Änderungen nicht automatisch überschreiben, zurücksetzen oder Konflikte auflösen; zunächst abstimmen.
- ChatGPT Work unterwegs bevorzugt für Ideen, Anforderungen, Analysen, Todo-Pflege und kleinere Code-/Dokumentationsänderungen verwenden. Größere Implementierungen, Xcode-Builds, Simulator-/Gerätetests, Archivierung und Upload bevorzugt in lokalem Codex durchführen. Die Wahl der Umgebung ändert weder den vereinbarten Auftragsumfang noch Freigabe- und Release-Regeln.
- Nicht gleichzeitig dieselben Dateien in beiden Umgebungen bearbeiten. Vor einem Wechsel möglichst ein abgeschlossenes Änderungspaket gemäß den Git-Regeln committen und pushen; noch nicht gesicherte lokale Arbeit ausdrücklich kennzeichnen. GitHub zeigt nur gepushte Änderungen, nicht den Zustand der anderen Arbeitskopie.
- Relevante Anforderungen, Entscheidungen, Prioritäten und offene Tests in den führenden Markdown-Dateien festhalten. `HandoverChat.md` bei abgeschlossenen Änderungspaketen und wichtigen Zwischenständen mitpflegen; insbesondere ausstehende lokale Builds, Tests und Freigaben sowie den nächsten Schritt angeben.
- In Work vorgenommene Codeänderungen ohne lokal nachgewiesenen Build/Test ausdrücklich als noch zu validieren kennzeichnen. Beim Wechsel zu Codex den aktuellen Stand übernehmen und die offenen Prüfungen durchführen, bevor ein Release angestoßen wird.
- Die bestehenden Codex-Release-Kurzbefehle, Versionsregeln und Zuständigkeiten für Tags und Veröffentlichungen bleiben unverändert.

## Codex-spezifischer Entwicklungs- und Release-Prozess

Dieser Abschnitt gilt ausschließlich in Codex. Für ChatGPT Work gelten die bisherigen Entwicklungs-, Git-, Versions- und Release-Regeln einschließlich der manuellen Tag-Erstellung durch Florian.

| Kurzbefehl | Auftrag an Codex |
| --- | --- |
| **Commit & Push** | Änderungen nach den bestehenden Git-Regeln prüfen, committen und auf den vereinbarten Branch pushen. Eine Versionserhöhung oder ein Tag erfordert einen entsprechenden Auftrag. |
| **Release vorbereiten** | Version nach den Projektregeln erhöhen, Dokumentation pflegen, Xcode-Build und relevante automatisierte Tests ausführen, anschließend committen und pushen. |
| **Archive** | Für den vorgesehenen Stand ein Xcode-Archiv mit der Release-Konfiguration erstellen. |
| **Distribute** | Das vorgesehene Archiv validieren und zu App Store Connect hochladen. |
| **Release** | Version erhöhen, Dokumentation pflegen, Xcode-Build und relevante automatisierte Tests ausführen, committen und pushen, den Versions-Tag erstellen und pushen, danach das Release-Archiv erstellen, validieren und zu App Store Connect hochladen. |

- In Codex erstellt und pusht Codex die Versions-Tags auf ausdrücklichen Auftrag. „Release“ erteilt diese Genehmigung. Vor der Archivierung im vollständigen Release prüfen, dass das Remote-Tag auf den vorgesehenen Commit zeigt. Ein bereits gepushtes Release-Tag bleibt auf seinem Commit.
- Bei einem Fehler den Release-Prozess anhalten und den erreichten Stand dokumentieren. Bei einer Fortsetzung Commit, Versionen, Buildnummer, Tag, Archiv und Uploadstatus mit dem tatsächlichen Stand abgleichen und am ersten offenen Schritt fortsetzen. Bereits abgeschlossene Schritte wiederverwenden, damit weder die Version erneut erhöht noch ein Build doppelt hochgeladen wird. Bei unklarem Uploadstatus vor einem weiteren Versuch App Store Connect prüfen.
- Vor dem Upload die projektspezifischen Freigaben, die Zuordnung von Commit und Archiv, externe Version und freie Buildnummer sowie gegebenenfalls das CloudKit-Production-Schema prüfen. Eine Änderung der externen App-Version weiterhin vorher abstimmen.
- Der technische Release endet mit dem Upload. Die Checkliste für die Verteilung umfasst bei Bedarf die Zuordnung zur vorgesehenen Testgruppe und die TestFlight-Prüfung. Bei konkreten Hinweisen auf einen Fehler oder eine ausstehende Verteilung den tatsächlichen Stand und den nächsten Schritt angeben. Die öffentliche App-Store-Veröffentlichung führt Florian weiterhin manuell und nach separater Abstimmung durch.

## Übersetzungskataloge in Xcode

- Pflege `Localizable.xcstrings` bei Textänderungen im vorhandenen Xcode-Format. Neue Schlüssel an der alphabetisch passenden Position einfügen, statt sie gesammelt am Dateianfang anzuhängen. Übersetzungen, Platzhalter und die Kennzeichnung manuell gepflegter Schlüssel erhalten.
- Bei entfernten oder ersetzten Texten prüfen, ob der alte Schlüssel noch verwendet wird; nur nachweislich nicht mehr verwendete automatisch extrahierte Schlüssel entsprechend Xcodes `extractionState: stale` kennzeichnen. Dynamisch verwendete oder manuelle Schlüssel nicht irrtümlich als unbenutzt markieren. Vor dem Commit die vorhandenen Lokalisierungstests ausführen und nach Möglichkeit den Katalog gegen die Xcode-Extraktion prüfen. Automatische Änderungen nach einem Build vor dem Taggen auf inhaltliche Unterschiede prüfen.

## Dokumentation und Übergabe

- Aktualisiere README und Changelog, wenn sich Bedienung, Einrichtung oder Verhalten ändern.
- Halte die technische Dokumentation in einer gemeinsamen, in den projektspezifischen Regeln benannten Datei zusammen. Sie umfasst Einrichtung, Architektur, Datenmodell, Geschäftsregeln, Build, Tests und Veröffentlichung und wird bei Änderungen an diesen Themen im selben Commit mitgepflegt.
- Verwende den vereinbarten Übergabeweg. Bei manuellem Dateiaustausch vollständige Dateien mit den vorgesehenen Standardnamen oder ein vollständiges Update-ZIP liefern.
- Pflege die Regeldateien im selben Arbeitsgang, wenn wir eine dauerhafte Regel neu vereinbaren oder ändern. Allgemeine Regeln gehören in `AGENTS_general.md`, projektspezifische Regeln in `AGENTS.md`.
- Weise bei Änderungen am allgemeinen Teil darauf hin, dass andere Projekte die aktualisierte Datei übernehmen können. Einzelne Aufgaben und Testergebnisse gehören in den Changelog oder die Aufgabenliste.

- Gemeinsam durchgeführte App-Store-Veröffentlichungsschritte in `AppStoreRelease.md` (falls vorhanden) dokumentieren und bei weiteren Schritten mitpflegen. Allgemeine Anleitung und projektspezifischen Fortschritt trennen. Für weitere Apps wiederverwenden; Datenschutz-, Compliance- und Händlerangaben je App prüfen. Aus der Entwicklerdokumentation auf die Anleitung verweisen.

## App-Store-Veröffentlichung / EU-Händlerstatus (DSA)

- Vor jeder öffentlichen App-Store-Veröffentlichung den DSA-Händlerstatus auf Konto- und App-Ebene prüfen und erforderliche Angaben/Verifizierung abschließen (App Store Connect: Geschäft/Business → Verträge → Compliance; zusätzlich App-Compliance der jeweiligen App). Die Freigabe „Bereit für Vertrieb“ allein bestätigt nicht die Länderverfügbarkeit. Unter Preise und Verfügbarkeit die tatsächliche Verfügbarkeit insbesondere in Deutschland und den vorgesehenen EU-Ländern prüfen.
- Bei tatsächlich privaten, nicht geschäftlichen Hobbyprojekten kann der Nicht-Händlerstatus zutreffen. Kostenlosigkeit allein reicht nicht als Begründung. Vor einer Monetarisierung (auch freiwillige Unterstützungszahlungen, Werbung oder In-App-Käufe) die tatsächliche Einordnung, Händlerstatus, Steuer-/Gewerbefragen und rechtlichen Anbieter erneut klären; bei Unsicherheit fachlichen Rat einholen.
- Bei einem Wechsel des Anbieters vorab die passende Apple-Kontostruktur, die Verträge und gegebenenfalls den App-Transfer einschließlich CloudKit-Datenerhalt prüfen. Händlerangaben und Nachweise müssen zum tatsächlichen Anbieter passen.
- Bei Händlerstatus die öffentlich angezeigten Kontaktdaten und deren Nachweis prüfen; alternative Impressumsadresse nur bei zulässiger Nutzung und belegbarer Zuordnung. Aktuelle Apple-Vorgaben vor Umsetzung prüfen: https://developer.apple.com/help/app-store-connect/manage-compliance-information/manage-european-union-digital-services-act-trader-requirements/

## iCloud / CloudKit bei iOS-Apps

- Bei jeder neuen iCloud-Anbindung die vollständige Einrichtung bis zur vorgesehenen Verteilung begleiten. Nach einem erfolgreichen Teilschritt den nächsten erforderlichen Schritt ausdrücklich nennen; nicht erst auf Nachfrage auf die Production-Freigabe hinweisen.
- Verbindliche Reihenfolge für eine erste Verteilung über TestFlight:
  1. iCloud-/CloudKit-Container, Signierung und Hintergrundbenachrichtigungen prüfen.
  2. Build, automatisierte Tests und Erhalt vorhandener Daten beim Update prüfen.
  3. Auf dem Testgerät/Simulator bei iCloud anmelden, Development-Schema initialisieren und den nur dafür benötigten Startparameter anschließend entfernen.
  4. Nach erfolgreicher Initialisierung ausdrücklich zur CloudKit Console führen: richtigen Container wählen, Development-Schema prüfen und über „Deploy Schema Changes…“ nach Production übertragen. Dieser Schritt findet in der CloudKit Console statt, nicht in App Store Connect. Er überträgt die Datenstruktur, keine Development-Nutzerdaten.
  5. Den vorgesehenen Commit taggen/pushen und den Release-Build für TestFlight hochladen. Zuständigkeit nach dem jeweiligen Codex- oder ChatGPT-Work-Ablauf, Version und freie Buildnummer nach den Projektregeln prüfen.
  6. Nach Verfügbarkeit denselben TestFlight-Build auf zwei Geräten desselben Apple-Accounts installieren und den Production-Abgleich einschließlich Änderungen, Offline-Nachholen und Löschungen prüfen.
- Zusätzliche Zwei-Geräte-Tests in Development sind vor der Übertragung sinnvoll, ersetzen aber weder die Production-Freigabe noch den Production-Test. Xcode-Debug und TestFlight nicht als ein gemeinsames Sync-Testpaar behandeln.
- „CloudKit aktiviert“, „Development schema initialized“ und erfolgreiche Unit-Tests bedeuten jeweils noch keine vollständige Production-/Sync-Abnahme. Den tatsächlichen Stand und noch offene Schritte eindeutig benennen.
- Bei späteren Modelländerungen vor jedem betroffenen Release auch erforderliche CloudKit-Schemaänderungen für Production prüfen. Diese allgemeinen Regeln bei neuen iOS-App-Repositories übernehmen.
