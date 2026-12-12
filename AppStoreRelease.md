# Trainuvo – App-Store-Veröffentlichung

Der technische Ablauf in Codex steht in [Codex-spezifischer Entwicklungs- und Release-Prozess](AGENTS_general.md#codex-spezifischer-entwicklungs--und-release-prozess). Für ChatGPT Work gilt der bisherige manuelle Tag- und Upload-Ablauf. Für die Statusausgabe nach dem Upload gilt die TestFlight-Regel im Abschnitt [Versionierung](AGENTS_general.md#versionierung). Die öffentliche App-Store-Veröffentlichung führt Florian manuell durch.

## Referenzstand für öffentliche Versionshinweise

- Noch keine öffentliche App-Store-Version bestätigt; bisher TestFlight-Vorabversionen. Bei der ersten öffentlichen Veröffentlichung externe Version, Build, interne Version, Git-Tag/Commit und Datum dokumentieren.
- Für spätere Updates die Änderungen seit der letzten öffentlichen Version auf Deutsch und Englisch für „Neu in dieser Version“ zusammenstellen, unabhängig von TestFlight-Zwischenständen.

## Aktuelle TestFlight-Versionszuordnung

- Aktueller Upload: extern 1.0.0 (22), intern 0.27.2, mit t65. Xcode meldet am 12.12.2026 erfolgreichen Upload und begonnene Verarbeitung in App Store Connect. Tag v0.27.2 / Commit a95d3ef52be22acc550fab782fa0a2faf02d0b6d vor der Archivierung auf GitHub geprüft. Signiertes Release-Archiv mit geprüften Versionswerten und CloudKit-Entitlements. Automatische Buildnummernverwaltung beim Upload deaktiviert. Vorgesehen für den eigenen Test. SwiftData-/CloudKit-Schema V4 unverändert.

- Vorheriger Upload: extern 1.0.0 (21), intern 0.27.1, mit t64. Xcode meldet am 11.12.2026 erfolgreichen Upload und begonnene Verarbeitung in App Store Connect. Tag v0.27.1 / Commit 826f8335432a8b27b638b17d808bdcedee9a0d9e vor der Archivierung auf GitHub geprüft. Signiertes Release-Archiv mit geprüften Versionswerten und CloudKit-Entitlements. Automatische Buildnummernverwaltung beim Upload deaktiviert. Vorgesehen für den eigenen Test. SwiftData-/CloudKit-Schema V4 unverändert.

- Vorheriger Upload: extern 1.0.0 (20), intern 0.27.0, mit t62, t63 und dem Farbverlauf der Zielanzeige. Xcode meldet am 07.12.2026 erfolgreichen Upload und begonnene Verarbeitung in App Store Connect. Tag v0.27.0 / Commit 8192b499cdb97ef230195b06a5f74a8a6d656cad vor der Archivierung auf GitHub geprüft. Signiertes Release-Archiv mit geprüften Versionswerten und CloudKit-Entitlements. Automatische Buildnummernverwaltung beim Upload deaktiviert. Vorgesehen für den eigenen Test. SwiftData-/CloudKit-Schema V4 unverändert.

- Vorheriger Upload: extern 1.0.0 (19), intern 0.26.2, mit der Korrektur t61. Xcode meldet am 04.12.2026 erfolgreichen Upload und begonnene Verarbeitung in App Store Connect. Tag v0.26.2 / Commit f2ec38b5ed60253273b8d29be77815fd73d3a11d vor der Archivierung auf GitHub geprüft. Vorgesehen für den eigenen Test. SwiftData-/CloudKit-Schema V4 unverändert.

- Vorheriger Build im eigenen Test: extern 1.0.0 (18), intern 0.26.1. Erfolgreicher Upload am 01.12.2026. Tag v0.26.1 / Commit b42633adad04dbd4d84a75f52ce255d5a94ed3cc auf GitHub geprüft. Der Crashbericht vom 04.12.2026 bestätigt den Einsatz auf dem iPad im eigenen Test. Siehe t61 in [Todo.md](Todo.md).

- Vorheriger bestätigter TestFlight-Stand: extern 1.0.0 (17), intern 0.25.1 (CSV-Tagesnotizen und Notiz-Plus). Florian bestätigt die Veröffentlichung in TestFlight. Tag v0.25.1 / Commit 663cbcca695b95b4ecadb691508d74dead406c21. Keine Freigabe weiterer Testgruppen oder öffentliche Veröffentlichung. Vor dem nächsten Upload die nächste freie Buildnummer prüfen.

- Vorheriger bestätigter Upload: extern 1.0.0 (16), intern 0.23.0. Tag v0.23.0 / Commit 52e705dda3ad632a2ec097322c676b6346976516. Zunächst weiterhin nur eigener Test.

- Vorheriger bestätigter Upload: extern 1.0.0 (15), intern 0.22.0. Florian bestätigt den erfolgreichen Upload am 29.11.2026, zunächst nur eigener iPhone-Test. Remote-Tag v0.22.0 zeigt auf Commit 3d34f894495b65d3df7302f56c3bfdf261afc854 (vor dem Upload geprüft).

- Vorheriger bestätigter Upload: extern 1.0.0 (14), intern 0.20.0; von Florian am 28.11.2026 bestätigt.

- Vorheriger Stand: extern 1.0.0 (13), intern 0.17.0. Florian bestätigt am 28.11.2026 den Abschluss der Tag-/Uploadrunde. Remote-Tag v0.17.0-build13 / Commit 26780ada897bc29c3cd0f452ca02fe573281e7d0 geprüft. Wieder dreiteilige externe Versionierung. Testgruppen-Verfügbarkeit nicht separat bestätigt.

- Extern 1.0 (12), intern 0.17.0: erfolgreicher Upload am 28.11.2026 durch Florian bestätigt; Testgruppen-Verfügbarkeit nicht separat bestätigt. Tag v0.17.0-build12 / Commit ed96d47397ecd985ced9c3fd7143897df9605d16. Vorgänger 1.0.0 (11) bleibt erhalten.
- Erste öffentliche Version als 1.0.0 vorgesehen, separat abzustimmen. Auswahl des Builds für eine öffentliche Veröffentlichung separat abstimmen; noch keine öffentliche Veröffentlichung.
