// Password Manager/Closures.swift
// Closures
//
// Created by Arjang Khademi on 14.01.2026 (Current Date)
/*
  ╔════════════════════════════════════════════════════════╗
  ║  █████╗ ██████╗      ██╗ ██╗  ██╗ ███╗   ██╗  ██████╗  ║
  ║ ██╔══██╗██╔══██╗     ██║ ██║  ██║ ████╗  ██║ ██╔════╝  ║
  ║ ███████║██████╔╝     ██║ ███████║ ██╔██╗ ██║ ██║  ███╗ ║
  ║ ██╔══██║██╔══██╗██   ██║ ╚════██║ ██║╚██╗██║ ██║   ██║ 
  ║ ██║  ██║██║  ██║╚█████╔╝      ██║ ██║ ╚████║ ╚██████╔╝ 
  ║ ╚═╝  ╚═╝╚═╝  ╚═╝ ╚════╝       ╚═╝ ╚═╝  ╚═══╝  ╚═════╝  ║
  ╚═════════════════════════════════════════ [ DEV TAG ] ══╝
*/

// MARK: ╔══ [ Password Manager ] ═══╗
// MARK: ║       Closures.swift      ║
// MARK: ╚═══════════════════════════╝

// MARK: ╔══ [ TASK #215 – Closures anlegen ] ══════════════╗
// MARK: ║ Datei zur Speicherung aller Closures im Projekt. ║
// MARK: ╚══════════════════════════════════════════════════╝

import Foundation

// MARK: ╔══ [ TASK #217 – Usernamen, die Emailadressen sind ] ══════════════╗
// MARK: ║ Eine Closure, die prüft, ob ein Username eine E-Mail-Adresse ist. ║
// MARK: ╚═══════════════════════════════════════════════════════════════════╝

/// Eine Closure, die überprüft, ob der Benutzername eines Eintrags ein "@"-Symbol enthält.
let istEmail: (Eintrag) -> Bool = { (eintrag: Eintrag) -> Bool in
    return eintrag.userName.contains("@")
}
