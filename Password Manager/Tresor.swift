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
// MARK: ║        Tresor.swift       ║
// MARK: ╚═══════════════════════════╝

// MARK: ╔══ [ TASK #199 – Klasse Tresor anlegen ] ═══════════════════════╗
// MARK: ║ Eine Klasse, um Einträge sicher zu speichern und zu verwalten. ║
// MARK: ╚════════════════════════════════════════════════════════════════╝

import Foundation

class Tresor {
    private var masterPw: String
    private var itemCounter: Int = 1 // For automatic ID generation
    var eintraege: [Eintrag] = []

    init(masterPw: String) {
        self.masterPw = masterPw
    }

    func addEintrag(_ neueEintraege: Eintrag...) {
        eintraege.append(contentsOf: neueEintraege)
    }

    func addEintrag(neueEintraege: [Eintrag]) {
        eintraege.append(contentsOf: neueEintraege)
    }

    // MARK: ╔══ [ TASK #200 – Methode, um neue Einträge zu erstellen ] ══════════╗
    // MARK: ║ Interaktive Erstellung eines neuen Eintrags durch Benutzereingaben.║
    // MARK: ╚════════════════════════════════════════════════════════════════════╝
    
    func createNewEintrag() -> Eintrag {
        print("Neuen Eintrag erstellen:")

        let id = itemCounter
        itemCounter += 1

        print("Webseite eingeben:")
        let website = readLine()!

        print("Benutzername eingeben:")
        let userName = readLine()!

        print("Passwort eingeben:")
        let pw = readLine()!

        let neuerEintrag = Eintrag(id: id, website: website, userName: userName, pw: pw)
        return neuerEintrag
    }

    func printAllEintraege(password pw: String) {
        if pw == masterPw {
            print("Alle Einträge im Tresor:")
            for eintrag in eintraege {
                print(eintrag)
            }
        } else {
            print("Warnung: Falsches Masterpasswort!")
        }
    }

    // MARK: ╔══ [ TASK #201 – Menü im Tresor aufsetzen ] ══════════════╗
    // MARK: ║ Ein interaktives Menü zur Steuerung des Passwort-Tresors.║
    // MARK: ╚══════════════════════════════════════════════════════════╝
    
    func menu() {
        print("\n--- Menü ---")
        print("1. Neuen Eintrag erstellen")
        print("2. Alle Einträge ausgeben")
        print("3. Programm beenden")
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
                menu() // Rekursiver Aufruf, um zum Menü zurückzukehren
            case "2":
                print("Bitte Masterpasswort eingeben:")
                let pw = readLine()!
                printAllEintraege(password: pw)
                menu() // Rekursiver Aufruf, um zum Menü zurückzukehren
            case "3":
                print("Programm wird beendet.")
                exit(0)
            default:
                print("Ungültige Eingabe, bitte versuche es erneut.")
                menu() // Rekursiver Aufruf bei ungültiger Eingabe
            }
        } else {
            print("Fehler beim Lesen der Eingabe.")
            menu() // Rekursiver Aufruf bei Lesefehler
        }
    }
}
