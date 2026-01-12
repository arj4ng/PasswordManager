// Password Manager/main.swift
// main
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
// MARK: ║         main.swift        ║
// MARK: ╚═══════════════════════════╝

// MARK: ╔══ [ TASK #201 – Menü im Tresor aufsetzen ] ═══════════════╗
// MARK: ║ Starten des interaktiven Menüs für den Passwort-Tresor.   ║
// MARK: ╚═══════════════════════════════════════════════════════════╝

import Foundation

// Erstelle ein Tresor-Objekt mit einem Masterpasswort. Dies ist die Hauptinstanz unseres Passwort-Managers.
let meinTresor = Tresor(masterPw: "SicheresPasswort123")

// Starte das interaktive Menü des Tresors. Dies beginnt die Programmschleife.
meinTresor.menu()
