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

import Foundation

// MARK: ╔═ [ TASK #198 – Struct namens Eintrag modellieren ] ═════════╗
// MARK: ║ Ein Datenmodell für gesicherte Einträge im Passwort-Manager ║
// MARK: ╚═════════════════════════════════════════════════════════════╝

struct Eintrag: CustomStringConvertible {
    let id: Int
    let website: String
    let userName: String
    let pw: String

    var description: String {
        return "\(id). Website: \(website) - Username: \(userName) - Passwort: \(pw)"
    }
}
