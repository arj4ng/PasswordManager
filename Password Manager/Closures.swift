// Password Manager/Closures.swift
// Closures
//
// Created by Arjang Khademi on 14.01.2026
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
// MARK: ║       Closures.swift      ║
// MARK: ╚═══════════════════════════╝

import Foundation

// MARK: ╔══ [ TASK #217 – Usernamen, die Emailadressen sind ] ═════════════╗
// MARK: ║ Eine Closure, die prüft, ob ein Username eine E-Mail-Adresse ist ║
// MARK: ╚══════════════════════════════════════════════════════════════════╝

/// Eine Closure, die überprüft, ob der Benutzername eines Eintrags ein "@"-Symbol enthält.
let istEmail: (Eintrag) -> Bool = { (eintrag: Eintrag) -> Bool in
    return eintrag.userName.contains("@")
}

// MARK: ╔══ [ TASK #218 – Websites, die nicht auf .com enden ] ═══════════╗
// MARK: ║ Eine Closure, die prüft, ob eine Website nicht auf ".com" endet ║
// MARK: ╚═════════════════════════════════════════════════════════════════╝

/// Eine Closure, die überprüft, ob die Website eines Eintrags nicht das Suffix ".com" hat.
let istNichtComDomain: (Eintrag) -> Bool = { (eintrag: Eintrag) -> Bool in
    return !eintrag.website.hasSuffix(".com")
}

// MARK: ╔══ [ TASK #219 – Higher Order Functions verketten ] ═══════════╗
// MARK: ║ Closures für das Sortieren, Filtern und Drucken von Einträgen ║
// MARK: ╚═══════════════════════════════════════════════════════════════╝

/// Eine Closure, die zwei Einträge nach ihrem Benutzernamen absteigend sortiert.
let userNameAbsteigend: (Eintrag, Eintrag) -> Bool = { (eintrag1, eintrag2) in
    return eintrag1.userName > eintrag2.userName
}

/// Eine Closure, die überprüft, ob die ID eines Eintrags ungerade ist.
let ungeradeIds: (Eintrag) -> Bool = { (eintrag) in
    return eintrag.id % 2 != 0
}

// MARK: ╔══ [ TASK #223 – Aktion definieren ] ══════════════════════╗
// MARK: ║ Closures für die `fuehreAus`-Funktion im `Eintrag` Struct ║
// MARK: ╚═══════════════════════════════════════════════════════════╝

/// Eine Closure, die "Das hier ist ein Tresor Eintrag" auf der Konsole ausgibt.
let druckeBeschreibung: () -> () = {
    print("Das hier ist ein Tresor Eintrag")
}

/// Eine Closure, die "Änderungen gespeichert!" auf der Konsole ausgibt.
let druckeSpeicherInfo: () -> () = {
    print("Änderungen gespeichert!")
}

// MARK: ╔══ [ TASK #224 – Filter Closure ] ═════════════════════════════════════════╗
// MARK: ║ Eine Closure, die prüft, ob ein Nutzername mit einem String übereinstimmt ║
// MARK: ╚═══════════════════════════════════════════════════════════════════════════╝

/// Überprüft, ob der `userName` eines Eintrags mit einem gegebenen String übereinstimmt.
/// - Parameters:
///   - eintrag: Der zu überprüfende `Eintrag`.
///   - name: Der `String`, mit dem der `userName` verglichen werden soll.
/// - Returns: `true`, wenn die Namen übereinstimmen, andernfalls `false`.
let nameGleich: (Eintrag, String) -> Bool = { eintrag, name in
    return eintrag.userName == name
}

