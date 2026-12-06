// Password Manager/Tresor.swift
// Tresor
//
// Created by Arjang Khademi on 12.01.2026
/*
  ╔════════════════════════════════════════════════════════╗
  ║  █████╗ ██████╗      ██╗ ██╗  ██╗ ███╗   ██╗  ██████╗  ║
  ║ ██╔══██╗██╔══██╗     ██║ ██║  ██║ ████╗  ██║ ██╔════╝  ║
  ║ ███████║██████╔╝     ██║ ███████║ ██╔██╗ ██║ ██║  ███╗ ║
  ║ ██╔══██║██╔══██╗██   ██║ ╚════██║ ██║╚██╗██║ ██║   ██║ ║
  ║ ██║  ██║██║  ██║╚█████╔╝      ██║ ██║ ╚████║ ╚██████╔╝ ║
  ║ ╚═╝  ╚═╝╚═╝  ╚═╝ ╚════╝       ╚═╝ ╚═╝  ╚═══╝  ╚═════╝  ║
  ╚═════════════════════════════════════════ [ DEV TAG ] ══╝
*/

// MARK: ╔══ [ Password Manager ] ═══╗
// MARK: ║       Tresor.swift        ║
// MARK: ╚═══════════════════════════╝

// MARK: ╔══ [ TASK #199 – Klasse Tresor anlegen ] ══════════════════════╗
// MARK: ║ Eine Klasse, um Einträge sicher zu speichern und zu verwalten ║
// MARK: ╚═══════════════════════════════════════════════════════════════╝

import Foundation

/// Verwaltet eine Sammlung von Passwort-Einträgen und schützt sie mit einem Masterpasswort.
class Tresor {
    private var masterPw: String            // Das Masterpasswort für den Tresor.
    private var itemCounter: Int = 1        // Ein Zähler für die automatische Generierung von IDs.
    var eintraege: [Eintrag] = []           // Ein Array zur Speicherung aller Passwort-Einträge.

    /// Initialisiert einen neuen Tresor mit einem Masterpasswort.
    init(masterPw: String) {
        self.masterPw = masterPw
        // Testeintrag für die Demonstration von `durchsucheNamen`
        addEintrag(Eintrag(id: 101, website: "music.com", userName: "musicLover2001", pw: "password123"))
        // Testeintrag für die Demonstration von Passwortlänge
        addEintrag(Eintrag(id: 102, website: "securebank.com", userName: "bankUser", pw: "verySecurePassword123"))
        // Weiterer Testeintrag
        addEintrag(Eintrag(id: 103, website: "social.com", userName: "socialButterfly", pw: "short"))
    }

    /// Fügt einen oder mehrere neue Einträge zum Tresor hinzu.
    func addEintrag(_ neueEintraege: Eintrag...) {
        eintraege.append(contentsOf: neueEintraege)
    }

    /// Fügt ein Array von neuen Einträgen zum Tresor hinzu.
    func addEintrag(neueEintraege: [Eintrag]) {
        eintraege.append(contentsOf: neueEintraege)
    }

    // MARK: ╔══ [ TASK #200 & #202 – Passwort doppelt eingeben ] ══════════════╗
    // MARK: ║ Sicherstellen, dass der Benutzer das korrekte Passwort speichert ║
    // MARK: ╚══════════════════════════════════════════════════════════════════╝
    
    /// Führt den Benutzer durch die Erstellung eines neuen Eintrags und gibt diesen zurück.
    func createNewEintrag() -> Eintrag {
        print("Neuen Eintrag erstellen:")

        // Automatische ID-Vergabe:
        let id = itemCounter        // Weise die aktuelle Zählernummer als ID zu.
        itemCounter += 1            // Erhöhe den Zähler um 1 für den nächsten Eintrag.

        print("Webseite eingeben:")
        let website = readLine()!           // Lese die Benutzereingabe für die Webseite.

        print("Benutzername eingeben:")
        let userName = readLine()!          // Lese die Benutzereingabe für den Benutzernamen.

        let pw: String
        // Eine Schleife, die so lange läuft, bis die beiden Passworteingaben übereinstimmen.
        while true {
            print("Passwort eingeben:")
            let pw1 = readLine()!           // Lese die erste Passworteingabe.

            print("Passwort bestätigen:")
            let pw2 = readLine()!           // Lese die zweite Passworteingabe zur Bestätigung.

            // Überprüfe, ob die beiden Passwörter übereinstimmen.
            if pw1 == pw2 {
                pw = pw1 // Wenn sie übereinstimmen, speichere das Passwort und beende die Schleife.
                break
            } else {
                // Wenn sie nicht übereinstimmen, gib eine Fehlermeldung aus und die Schleife beginnt von vorne.
                print("Passwörter stimmen nicht überein. Bitte erneut versuchen.")
            }
        }

        // Erstelle eine neue Instanz von Eintrag mit den gesammelten Daten.
        let neuerEintrag = Eintrag(id: id, website: website, userName: userName, pw: pw)
        return neuerEintrag // Gib den vollständig erstellten Eintrag zurück.
    }

    /// Gibt alle Einträge im Tresor aus, wenn das korrekte Masterpasswort angegeben wird.
    func printAllEintraege(password pw: String) {
        // Überprüfe, ob das eingegebene Passwort mit dem Masterpasswort des Tresors übereinstimmt.
        if pw == masterPw {
            print("Alle Einträge im Tresor:")
            // Gehe jeden Eintrag im 'eintraege'-Array durch.
            for eintrag in eintraege {
                // Drucke den Eintrag. Da 'Eintrag' CustomStringConvertible ist, wird die formatierte 'description' verwendet.
                print(eintrag)
            }
        } else {
            // Wenn das Passwort falsch ist, gib eine Warnung aus.
            print("Warnung: Falsches Masterpasswort!")
        }
    }

    // MARK: ╔══ [ TASK #206 – Einträge nach Username filtern ] ════════════════════════╗
    // MARK: ║ Eine Methode, um Einträge nach einem bestimmten Benutzernamen zu filtern ║
    // MARK: ╚══════════════════════════════════════════════════════════════════════════╝
    
    /// Filtert und druckt alle Einträge, die den angegebenen Benutzernamen enthalten.
    /// - Parameter userName: Der Benutzername, nach dem gefiltert werden soll.
    func filterEintraegeNachUser(userName: String) {
        // Filtere alle Einträge, bei denen der userName die übergebene Zeichenfolge enthält.
        let gefilterteEintraege = eintraege.filter { $0.userName.contains(userName) }

        if gefilterteEintraege.isEmpty {
            print("Keine Einträge für den Benutzernamen '\(userName)' gefunden.")
            return
        }

        // Gruppiere die gefilterten Einträge nach Benutzernamen
        let gruppierteEintraege = Dictionary(grouping: gefilterteEintraege) { $0.userName }
        
        // Gehe durch jede Gruppe (Benutzername und zugehörige Einträge)
        for (user, entries) in gruppierteEintraege {
            print("Username: \(user)")
            print("Genutzt auf den folgenden Websites:")
            // Gehe durch jeden Eintrag in der aktuellen Benutzergruppe und drucke die Webseite
            for entry in entries {
                print(entry.website)
            }
            print() // Leere Zeile für bessere Lesbarkeit zwischen den Benutzernamen
        }
    }

    // MARK: ╔══ [ TASK #207 – Einträge nach Website sortieren ] ═══════════════════╗
    // MARK: ║ Eine Methode, um die Einträge alphabetisch nach Website zu sortieren ║
    // MARK: ╚══════════════════════════════════════════════════════════════════════╝

    /// Sortiert die Einträge im Tresor alphabetisch nach der Website.
    func sortiereEintraegeNachWebsite() {
        eintraege.sort { $0.website < $1.website }
        print("Einträge wurden alphabetisch nach Website sortiert.")
    }

    // MARK: ╔══ [ TASK #208 & #209 – Alte Einträge löschen ] ═════════════╗
    // MARK: ║ Eine Methode, um Einträge mit einer ID unter 100 zu löschen ║
    // MARK: ╚═════════════════════════════════════════════════════════════╝

    /// Zeigt Einträge mit einer ID unter 100 an, bittet um Bestätigung und löscht sie dann.
    func loescheAlteEintraege() {
        // Filtere die Einträge, die gelöscht werden sollen (id < 100).
        let zuLoeschendeEintraege = eintraege.filter { $0.id < 100 }

        // Überprüfen, ob überhaupt Einträge zum Löschen vorhanden sind.
        guard !zuLoeschendeEintraege.isEmpty else {
            print("Keine alten Einträge (ID < 100) zum Löschen gefunden.")
            return
        }

        // Zeige die zu löschenden Einträge an.
        print("Zu löschende Einträge:")
        zuLoeschendeEintraege.forEach { eintrag in
            print("\(eintrag.id) - \(eintrag.userName), \(eintrag.website)")
        }
        
        // Bestätigung vom Benutzer einholen.
        print("\nDiese \(zuLoeschendeEintraege.count) Einträge wirklich unwiderrufbar löschen? (ja/nein)")
        
        if let bestaetigung = readLine()?.lowercased(), bestaetigung == "ja" {
            print("\nAlte Anzahl der Einträge vor dem Löschen: \(eintraege.count)")
            print("Alte Einträge werden gelöscht...")

            // Führe die Löschoperation durch.
            eintraege.removeAll { $0.id < 100 }

            print("Neue Anzahl der Einträge: \(eintraege.count)")
        } else {
            print("Vorgang abgebrochen.")
        }
    }

    // MARK: ╔══ [ TASK #211 – Zensierte Einträge drucken ] ═══════════════════╗
    // MARK: ║ Eine Methode, um Einträge mit zensierten Passwörtern anzuzeigen ║
    // MARK: ╚═════════════════════════════════════════════════════════════════╝

    /// Druckt alle Einträge alphabetisch nach Website sortiert mit zensierten Passwörtern.
    func sichereAnzeigeEintraege() {
        // Sortiere die Einträge zuerst nach Website.
        sortiereEintraegeNachWebsite()
        
        print("\n-- Nach Website alphabetisch sortierte, zensierte Einträge --\n")
        
        // Erstelle eine neue Liste von Einträgen, bei denen das Passwort zensiert ist.
        let zensierteEintraege = eintraege.map { eintrag -> Eintrag in
            // Erstelle eine Kopie des Eintrags mit einem zensierten Passwort.
            return Eintrag(id: eintrag.id, website: eintrag.website, userName: eintrag.userName, pw: "****")
        }

        // Drucke die zensierten Einträge.
        zensierteEintraege.forEach { eintrag in
            print("Username: \(eintrag.userName)")
            print("Website: \(eintrag.website)")
            print("Passwort: \(eintrag.pw)\n")
        }
    }

    // MARK: ╔══ [ TASK #218 – Nicht-.com-Websites entfernen ] ═══════════════════════════╗
    // MARK: ║ Eine Methode, um Einträge zu entfernen, deren Website nicht auf .com endet ║
    // MARK: ╚════════════════════════════════════════════════════════════════════════════╝

    /// Entfernt alle Einträge, deren Website nicht auf ".com" endet.
    func removeNotCom() {
        let anzahlVorher = eintraege.count
        print("Anzahl der Einträge vor dem Entfernen: \(anzahlVorher)")
        
        eintraege.removeAll(where: istNichtComDomain)
        
        let anzahlDanach = eintraege.count
        let anzahlGeloescht = anzahlVorher - anzahlDanach
        
        print("\(anzahlGeloescht) Eintrag/Einträge, die nicht auf '.com' enden, wurden entfernt.")
        print("Neue Anzahl der Einträge: \(anzahlDanach)")
    }
    
    // MARK: ╔══ [ TASK #217 – Usernamen, die Emailadressen sind ] ══════════╗
    // MARK: ║ Eine Methode, um Einträge mit E-Mail-Benutzernamen zu drucken ║
    // MARK: ╚═══════════════════════════════════════════════════════════════╝

    /// Druckt alle Einträge, deren Benutzername eine E-Mail-Adresse ist.
    func printEmailUsernames() {
        print("Einträge mit E-Mail-Benutzernamen:")
        let emailUsernames = eintraege.filter(istEmail)
        emailUsernames.forEach { print($0) }
    }

    // MARK: ╔══ [ TASK #219 – Higher Order Functions verketten ] ═══════════╗
    // MARK: ║ Eine Methode zum Sortieren, Filtern und Drucken von Einträgen ║
    // MARK: ╚═══════════════════════════════════════════════════════════════╝
    
    /// Sortiert Einträge nach Benutzername absteigend, filtert nach ungeraden IDs und druckt das Ergebnis.
    func sortFilterPrint() {
        print("Einträge nach Benutzername absteigend sortiert, mit ungerader ID:")
        eintraege.sorted(by: userNameAbsteigend).filter(ungeradeIds).forEach { print($0) }
    }

    // MARK: ╔══ [ TASK #221 – Eigene Higher Order Function ] ══════════════╗
    // MARK: ║ Eine flexible Methode zum Filtern von Einträgen mit Closures ║
    // MARK: ╚══════════════════════════════════════════════════════════════╝

    /// Filtert die Einträge basierend auf einer übergebenen Bedingung (Closure).
    /// - Parameter bedingung: Eine Closure, die einen Eintrag entgegennimmt und `true` zurückgibt, wenn er beibehalten werden soll.
    /// - Returns: Ein Array von Einträgen, die die Bedingung erfüllen.
    func filterEintraege(bedingung: (Eintrag) -> Bool) -> [Eintrag] {
        return eintraege.filter(bedingung)
    }

    // MARK: ╔══ [ TASK #224 – Tresor durchsuchen ] ════════════════════════════════════════╗
    // MARK: ║ Eine Methode, um das Tresor-Array nach einem bestimmten Namen zu durchsuchen ║
    // MARK: ╚══════════════════════════════════════════════════════════════════════════════╝

    /// Durchsucht alle Einträge und prüft, ob der `userName` mit dem übergebenen Namen übereinstimmt.
    /// - Parameter name: Der Name, nach dem gesucht werden soll.
    func durchsucheNamen(name: String) {
        for item in eintraege {
            if nameGleich(item, name) {
                print("Nutzername \(name) in Item Nr \(item.id) gefunden!")
            } else {
                print("Nicht \(name), sondern \(item.userName) gefunden.")
            }
        }
    }

    // MARK: ╔══ [ TASK #226 – Mächtige Higher Order Function zum Sortieren ] ════════════╗
    // MARK: ║ Eine flexible Methode zum Sortieren von Einträgen mit Closures          ║
    // MARK: ╚═══════════════════════════════════════════════════════════════════════════╝

    /// Sortiert die Einträge basierend auf einer übergebenen Bedingung (Closure) und druckt sie.
    /// - Parameter sortierung: Eine Closure, die zwei Einträge entgegennimmt und `true` zurückgibt, wenn der erste Eintrag vor dem zweiten sortiert werden soll.
    func sortiereEintraege(sortierung: (Eintrag, Eintrag) -> Bool) {
        let sortierteEintraege = eintraege.sorted(by: sortierung)
        print("\n--- Sortierte Einträge ---")
        sortierteEintraege.forEach { print($0) }
        print("--------------------------\n")
    }

    // MARK: ╔══ [ TASK #203 – Website Suche mit Rekursion ] ═══════╗
    // MARK: ║ Implementierung einer rekursiven Suche nach Webseite ║
    // MARK: ╚══════════════════════════════════════════════════════╝
    
    /// Startet die Suche nach einem Eintrag anhand des Webseitennamens.
    func suche(nachWebsite website: String) {
        let ergebnis = sucheEintrag(index: 0, website: website)
        print(ergebnis ?? "Eintrag für die Webseite '\(website)' nicht gefunden.")
    }

    /// Private, rekursive Hilfsmethode zur Suche eines Eintrags.
    private func sucheEintrag(index: Int, website: String) -> Eintrag? {
        // Basisfall: Wenn der Index außerhalb der Array-Grenzen liegt, wurde nichts gefunden.
        if index >= eintraege.count {
            return nil
        }
        // Wenn der Eintrag an der aktuellen Position der gesuchten Webseite entspricht, gib ihn zurück.
        if eintraege[index].website == website {
            return eintraege[index]
        } else {
            // Rekursiver Aufruf: Suche im Rest des Arrays weiter.
            return sucheEintrag(index: index + 1, website: website)
        }
    }

    // MARK: ╔══ [ TASK #201 – Menü im Tresor aufsetzen ] ══════════════╗
    // MARK: ║ Ein interaktives Menü zur Steuerung des Passwort-Tresors ║
    // MARK: ╚══════════════════════════════════════════════════════════╝
    
    /// Zeigt ein interaktives Menü an und verarbeitet die Benutzereingaben.
    func menu() {
        print("\n--- Menü ---")
        print("1. Neuen Eintrag erstellen")
        print("2. Alle Einträge ausgeben")
        print("3. Eintrag nach Webseite suchen")
        print("4. Einträge nach Username filtern")
        print("5. Einträge nach Website sortieren")
        print("6. Alte Einträge löschen")
        print("7. Zensierte Einträge anzeigen")
        print("8. Nicht-.com-Websites entfernen")
        print("9. Einträge mit E-Mail-Usernamen drucken")
        print("10. Sortieren, filtern und drucken")
        print("11. Test: Filtere Einträge, bei denen der Username mit 'A' beginnt")
        print("12. Test: `fuehreAus` demonstrieren")
        print("13. Test: `durchsucheNamen` demonstrieren")
        print("14. Test: Filtere Einträge, bei denen das Passwort länger als 5 Zeichen ist")
        print("15. Test: Filtere Einträge, bei denen der Username 'musicLover2001' ist")
        print("16. Test: Sortiere Einträge nach Username (aufsteigend)")
        print("17. Test: Sortiere Einträge nach Passwortlänge (aufsteigend)")
        print("18. Programm beenden")
        print("Wähle eine Option:")

        if let choice = readLine() {
            switch choice {
            case "1":
                // Bonus: Mehrere Einträge gleichzeitig erstellen
                print("Wie viele Einträge möchtest du erstellen?")
                if let anzahlString = readLine(), let anzahl = Int(anzahlString), anzahl > 0 {
                    var neueEintraege: [Eintrag] = []
                    for _ in 1...anzahl {
                        neueEintraege.append(createNewEintrag())
                    }
                    addEintrag(neueEintraege: neueEintraege)
                    print("\(anzahl) Eintrag/Einträge erfolgreich hinzugefügt.")
                } else {
                    print("Ungültige Anzahl. Es wird ein Eintrag erstellt.")
                    let neuerEintrag = createNewEintrag()
                    addEintrag(neuerEintrag)
                    print("Eintrag erfolgreich hinzugefügt.")
                }
                menu()      // Rekursiver Aufruf, um zum Menü zurückzukehren
            case "2":
                print("Bitte Masterpasswort eingeben:")
                let pw = readLine()!
                printAllEintraege(password: pw)
                menu()      // Rekursiver Aufruf, um zum Menü zurückzukehren
            case "3":
                print("Webseite zum Suchen eingeben:")
                if let website = readLine() {
                    suche(nachWebsite: website)
                }
                menu()      // Rekursiver Aufruf, um zum Menü zurückzukehren
            case "4":
                print("Benutzername zum Filtern eingeben:")
                if let userName = readLine() {
                    filterEintraegeNachUser(userName: userName)
                }
                menu()      // Rekursiver Aufruf, um zum Menü zurückzukehren
            case "5":
                sortiereEintraegeNachWebsite()
                menu()      // Rekursiver Aufruf, um zum Menü zurückzukehren
            case "6":
                loescheAlteEintraege()
                menu()      // Rekursiver Aufruf, um zum Menü zurückzukehren
            case "7":
                sichereAnzeigeEintraege()
                menu()      // Rekursiver Aufruf, um zum Menü zurückzukehren
            case "8":
                removeNotCom()
                menu()      // Rekursiver Aufruf, um zum Menü zurückzukehren
            case "9":
                printEmailUsernames()
                menu()      // Rekursiver Aufruf, um zum Menü zurückzukehren
            case "10":
                sortFilterPrint()
                menu()      // Rekursiver Aufruf, um zum Menü zurückzukehren
            case "11":
                let gefilterte = filterEintraege(bedingung: { $0.userName.hasPrefix("A") })
                print("Einträge, bei denen der Username mit 'A' beginnt:")
                gefilterte.forEach { print($0) }
                menu()
            case "12":
                let beispielEintrag = Eintrag(id: 999, website: "beispiel.com", userName: "demoUser", pw: "demoPassword")
                beispielEintrag.fuehreAus(aktion: druckeBeschreibung)
                beispielEintrag.fuehreAus(aktion: druckeSpeicherInfo)
                menu()
            case "13":
                print("Suche nach 'musicLover2001':")
                durchsucheNamen(name: "musicLover2001")
                menu()
            case "14":
                let gefilterte = filterEintraege(bedingung: { $0.pw.count > 5 })
                print("Einträge, bei denen das Passwort länger als 5 Zeichen ist:")
                gefilterte.forEach { print($0) }
                menu()
            case "15":
                let gefilterte = filterEintraege(bedingung: { $0.userName == "musicLover2001" })
                print("Einträge, bei denen der Username 'musicLover2001' ist:")
                gefilterte.forEach { print($0) }
                menu()
            case "16":
                sortiereEintraege(sortierung: { $0.userName < $1.userName })
                menu()
            case "17":
                sortiereEintraege(sortierung: { $0.pw.count < $1.pw.count })
                menu()
            case "18":
                print("Programm wird beendet.")
                exit(0)
            default:
                print("Ungültige Eingabe, bitte versuche es erneut.")
                menu()          // Rekursiver Aufruf bei Lesefehler
            }
        } else {
            print("Fehler beim Lesen der Eingabe.")
            menu()          // Rekursiver Aufruf bei Lesefehler
        }
    }
}
