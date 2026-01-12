// Password Manager/Eintrag.swift
// Eintrag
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
// MARK: ║        Eintrag.swift      ║
// MARK: ╚═══════════════════════════╝

import Foundation

// MARK: ╔══ [ TASK #198 – Struct namens Eintrag modellieren ] ═════════╗
// MARK: ║ Ein Datenmodell für gesicherte Einträge im Passwort-Manager  ║
// MARK: ╚══════════════════════════════════════════════════════════════╝

/// Ein Datenmodell, das einen einzelnen Passwort-Eintrag repräsentiert.
struct Eintrag: CustomStringConvertible {
    let id: Int                                 // Die eindeutige ID des Eintrags.
    let website: String                         // Die Webseite, für die der Eintrag gilt.
    let userName: String                        // Der Benutzername für die Webseite.
    let pw: String                              // Das Passwort für die Webseite.

    /// Eine textuelle Darstellung des Eintrags, die für die Ausgabe auf der Konsole formatiert ist.
    var description: String {
        return "\(id). Website: \(website) - Username: \(userName) - Passwort: \(pw)"
    }
}
