<div align="center">

# 🔐 Password Manager

### Interactive Credential Management & Functional Programming in Swift

A native macOS command-line application exploring credential management, recursive algorithms, higher-order functions and closure-based data processing.

<br>

![Swift](https://img.shields.io/badge/Swift-5.0-F05138?style=for-the-badge&logo=swift&logoColor=white)
![macOS](https://img.shields.io/badge/macOS-14.5+-18181B?style=for-the-badge&logo=apple&logoColor=white)
![Xcode](https://img.shields.io/badge/Xcode-Development-147EFB?style=for-the-badge&logo=xcode&logoColor=white)

![Platform](https://img.shields.io/badge/Platform-Command_Line-27272A?style=flat-square)
![Framework](https://img.shields.io/badge/Framework-Foundation-6366F1?style=flat-square)
![Dependencies](https://img.shields.io/badge/Dependencies-None-22C55E?style=flat-square)
![Project](https://img.shields.io/badge/Project-Educational-8B5CF6?style=flat-square)

<br>

[Overview](#overview) ·
[Features](#features) ·
[Architecture](#architecture) ·
[Functional Programming](#functional-programming) ·
[Getting Started](#getting-started)

</div>

---

## Overview

Password Manager is an interactive command-line application developed during my mobile application development training at Syntax Institut.

The project simulates a credential vault containing website addresses, usernames and passwords. Users can create, search, organize, filter and remove entries through an interactive console interface.

Its primary technical focus is the transition from conventional procedural and object-oriented programming toward functional programming techniques in Swift.

> [!WARNING]
> This is an educational prototype, not a production-ready password manager. Credentials are stored in memory as plaintext, and the demonstration master password is hardcoded. Do not enter real credentials.

---

## Features

<table>
<tr>
<td width="50%" valign="top">

### 🗄️ Credential Management

- Individual and batch entry creation
- Automatic ID assignment for interactive entries
- Website and username management
- Password confirmation
- In-memory credential collection

</td>
<td width="50%" valign="top">

### 🔍 Search & Discovery

- Recursive website search
- Partial username matching
- Exact username matching
- Grouping entries by username
- Custom filtering conditions

</td>
</tr>
<tr>
<td width="50%" valign="top">

### 🧩 Functional Programming

- Reusable typed closures
- Custom higher-order functions
- Function chaining
- Closure-based sorting
- Collection transformations

</td>
<td width="50%" valign="top">

### 🔑 Access & Presentation

- Demonstration master password check
- Masked password presentation
- Custom string representations
- Password length filtering
- Email-like username detection

</td>
</tr>
<tr>
<td width="50%" valign="top">

### 🧹 Collection Management

- Alphabetical website sorting
- Username-based sorting
- Password length sorting
- Conditional bulk deletion
- Domain suffix filtering

</td>
<td width="50%" valign="top">

### 💻 Interactive Console

- 18 menu options
- Recursive menu navigation
- User input processing
- Confirmation prompts
- Structured console feedback

</td>
</tr>
</table>

---

## Architecture

The application separates credential data, vault management, reusable closures and program initialization into dedicated Swift files.

```mermaid
flowchart TD
    A["main.swift<br/>Application Entry Point"] --> B["Tresor<br/>Credential Vault"]
    B --> C["Interactive Menu"]
    B --> D["Credential Collection"]
    D --> E["Eintrag<br/>Data Model"]
    B --> F["Closures.swift"]
    F --> G["Filtering"]
    F --> H["Sorting"]
    F --> I["Custom Actions"]
    C --> J["Console Input / Output"]

    style A fill:#27272a,color:#ffffff,stroke:#52525b
    style B fill:#312e81,color:#ffffff,stroke:#6366f1
    style E fill:#1e3a8a,color:#ffffff,stroke:#60a5fa
    style F fill:#4c1d95,color:#ffffff,stroke:#a78bfa
```

### Component Responsibilities

| Component | Type | Responsibility |
|---|---|---|
| `Eintrag` | Struct | Immutable credential data and custom string representation |
| `Tresor` | Class | Mutable collection, menu handling and credential operations |
| `Closures.swift` | Functions and closures | Reusable predicates, comparators and actions |
| `main.swift` | Entry point | Vault initialization and application startup |

### Data Model

```mermaid
classDiagram
    class Eintrag {
        +Int id
        +String website
        +String userName
        +String pw
        +String description
        +fuehreAus(aktion)
    }

    class Tresor {
        -String masterPw
        -Int itemCounter
        +Eintrag[] eintraege
        +addEintrag()
        +createNewEintrag()
        +filterEintraege()
        +sortiereEintraege()
        +suche()
        +menu()
    }

    class CustomStringConvertible {
        <<interface>>
        +description
    }

    Tresor "1" --> "0..*" Eintrag : contains
    Eintrag ..|> CustomStringConvertible
```

---

## Interactive Application

The console interface exposes 18 operations through a numbered menu.

| Option | Operation |
|:---:|---|
| 01 | Create one or multiple credential entries |
| 02 | Display all entries with master password verification |
| 03 | Search recursively by website |
| 04 | Filter and group entries by username |
| 05 | Sort entries alphabetically by website |
| 06 | Delete entries with IDs below 100 after confirmation |
| 07 | Display entries with masked passwords |
| 08 | Remove websites without a `.com` suffix |
| 09 | Display entries with email-like usernames |
| 10 | Chain sorting, filtering and printing |
| 11 | Filter usernames beginning with A |
| 12 | Execute custom closure actions |
| 13 | Demonstrate exact username matching |
| 14 | Filter passwords longer than five characters |
| 15 | Filter by a specific demonstration username |
| 16 | Sort entries by username |
| 17 | Sort entries by password length |
| 18 | Exit the application |

### Entry Creation Workflow

```mermaid
flowchart TD
    A["Create Entry"] --> B["Assign ID"]
    B --> C["Enter Website"]
    C --> D["Enter Username"]
    D --> E["Enter Password"]
    E --> F["Confirm Password"]
    F --> G{"Passwords Match?"}
    G -->|No| E
    G -->|Yes| H["Create Eintrag"]
    H --> I["Append to Vault"]
    I --> J["Return to Menu"]

    style A fill:#27272a,color:#ffffff
    style G fill:#4c1d95,color:#ffffff
    style H fill:#1e3a8a,color:#ffffff
    style I fill:#14532d,color:#ffffff
```

The application supports both variadic parameters and arrays when adding entries.

```swift
func addEintrag(_ neueEintraege: Eintrag...) {
    eintraege.append(contentsOf: neueEintraege)
}

func addEintrag(neueEintraege: [Eintrag]) {
    eintraege.append(contentsOf: neueEintraege)
}
```

This demonstrates method overloading and flexible collection interfaces.

---

## Functional Programming

Functional programming is the central technical learning objective of this project.

### Custom Higher-Order Functions

Instead of implementing a separate filtering method for every possible condition, the vault accepts a closure as a parameter.

```swift
func filterEintraege(
    bedingung: (Eintrag) -> Bool
) -> [Eintrag] {
    return eintraege.filter(bedingung)
}
```

The same method can be reused with different conditions:

```swift
let filtered = filterEintraege {
    $0.pw.count > 5
}
```

```swift
let filtered = filterEintraege {
    $0.userName.hasPrefix("A")
}
```

### Closure-Based Sorting

Sorting behavior can also be supplied dynamically.

```swift
func sortiereEintraege(
    sortierung: (Eintrag, Eintrag) -> Bool
) {
    let sortierteEintraege = eintraege.sorted(by: sortierung)
    sortierteEintraege.forEach { print($0) }
}
```

This supports sorting by different properties without changing the underlying implementation.

### Function Chaining

Multiple collection operations are combined into a single processing pipeline.

```swift
eintraege
    .sorted(by: userNameAbsteigend)
    .filter(ungeradeIds)
    .forEach { print($0) }
```

```mermaid
flowchart LR
    A["Credential Array"] --> B["sorted"]
    B --> C["filter"]
    C --> D["forEach"]
    D --> E["Console Output"]

    style A fill:#27272a,color:#ffffff
    style B fill:#1e3a8a,color:#ffffff
    style C fill:#312e81,color:#ffffff
    style D fill:#4c1d95,color:#ffffff
    style E fill:#14532d,color:#ffffff
```

### Reusable Closures

| Closure | Signature | Purpose |
|---|---|---|
| `istEmail` | `(Eintrag) -> Bool` | Checks whether a username contains `@` |
| `istNichtComDomain` | `(Eintrag) -> Bool` | Checks for websites without a `.com` suffix |
| `userNameAbsteigend` | `(Eintrag, Eintrag) -> Bool` | Compares usernames in descending order |
| `ungeradeIds` | `(Eintrag) -> Bool` | Identifies entries with odd IDs |
| `nameGleich` | `(Eintrag, String) -> Bool` | Performs exact username matching |
| `druckeBeschreibung` | `() -> Void` | Executes a demonstration description action |
| `druckeSpeicherInfo` | `() -> Void` | Prints a demonstration confirmation message |

The email and domain predicates are simple string checks rather than full address or URL validation.

---

## Recursive Algorithms

### Website Search

The vault implements a recursive linear search instead of relying exclusively on built-in collection search methods.

```swift
private func sucheEintrag(
    index: Int,
    website: String
) -> Eintrag? {
    if index >= eintraege.count {
        return nil
    }

    if eintraege[index].website == website {
        return eintraege[index]
    }

    return sucheEintrag(
        index: index + 1,
        website: website
    )
}
```

```mermaid
flowchart TD
    A["Search Website"] --> B["Start at Index 0"]
    B --> C{"Index Outside Array?"}
    C -->|Yes| D["Return nil"]
    C -->|No| E{"Website Matches?"}
    E -->|Yes| F["Return Entry"]
    E -->|No| G["Increment Index"]
    G --> C

    style D fill:#7f1d1d,color:#ffffff
    style F fill:#14532d,color:#ffffff
    style G fill:#312e81,color:#ffffff
```

| Property | Behavior |
|---|---|
| Algorithm | Recursive linear search |
| Matching | Exact website string |
| Worst-case time complexity | O(n) |
| Worst-case recursion space | O(n), without tail-call optimization |
| Return type | Optional credential entry |

The interactive menu also demonstrates recursion by calling itself after each operation.

---

## Collection Transformations

The application makes extensive use of Swift collection APIs.

| Operation | Application |
|---|---|
| `filter` | Select entries matching a condition |
| `map` | Create masked copies of credential entries |
| `sort` | Modify the original collection order |
| `sorted` | Create a separately sorted collection |
| `forEach` | Execute actions for each entry |
| `removeAll(where:)` | Remove entries matching a predicate |
| `Dictionary(grouping:)` | Group credentials by username |
| `append(contentsOf:)` | Insert multiple entries |

### Password Masking

The masked display creates new credential values without modifying the original passwords.

```swift
let zensierteEintraege = eintraege.map { eintrag -> Eintrag in
    return Eintrag(
        id: eintrag.id,
        website: eintrag.website,
        userName: eintrag.userName,
        pw: "****"
    )
}
```

Illustrative output:

```text
Username: demoUser
Website: example.com
Passwort: ****
```

This is a presentation-level transformation, not encryption or secure storage.

### Grouping by Username

```swift
let gruppierteEintraege = Dictionary(
    grouping: gefilterteEintraege
) {
    $0.userName
}
```

This allows multiple website entries to be organized under a shared username.

---

## Swift Concepts Demonstrated

<table>
<tr>
<td width="50%" valign="top">

### Object-Oriented Programming

- Classes and reference semantics
- Structs and value semantics
- Encapsulation
- Initializers
- Private properties
- Method overloading

</td>
<td width="50%" valign="top">

### Functional Programming

- First-class functions
- Higher-order functions
- Typed closures
- Trailing closure syntax
- Collection transformations
- Function composition through chaining

</td>
</tr>
<tr>
<td width="50%" valign="top">

### Algorithms & Data Structures

- Recursive linear search
- Arrays
- Dictionaries
- Conditional filtering
- Sorting comparators
- Automatic counter-based IDs

</td>
<td width="50%" valign="top">

### Swift Language Features

- Protocol conformance
- `CustomStringConvertible`
- Computed properties
- Optional binding
- Guard statements
- Variadic parameters

</td>
</tr>
</table>

---

## Security Scope

This project explores credential-management workflows rather than production cybersecurity.

| Mechanism | Implementation |
|---|---|
| Password confirmation | Implemented |
| Masked console display | Implemented |
| Demonstration master password check | Implemented for the full-list display |
| Private master password property | Implemented |
| Encryption | Not implemented |
| Secure password hashing | Not implemented |
| Keychain integration | Not implemented |
| Persistent credential storage | Not implemented |
| Secure terminal password input | Not implemented |
| Comprehensive authentication | Not implemented |

Some search, filtering and sorting operations display plaintext passwords without checking the master password.

The master password check therefore demonstrates conditional access logic rather than a complete security boundary.

---

## Tech Stack

| Technology | Purpose |
|---|---|
| Swift | Primary programming language |
| Foundation | Standard application utilities |
| Xcode | Development and build environment |
| Swift Standard Library | Collections, closures and algorithms |
| macOS | Target platform |
| Terminal | Interactive user interface |

### Build Configuration

| Setting | Value |
|---|---|
| Platform | macOS |
| Minimum deployment target | macOS 14.5 |
| Swift language mode | 5.0 |
| Application type | Command-line executable |
| External dependencies | None |

---

## Project Structure

```text
PasswordManager/
│
├── Password Manager/
│   ├── main.swift
│   ├── Eintrag.swift
│   ├── Tresor.swift
│   └── Closures.swift
│
├── Password Manager.xcodeproj/
├── Prject Progress Notes.txt
├── arj4ng - dev tag and code style refrence.txt
├── .gitignore
└── README.md
```

The original German source identifiers and console interface are preserved as part of the training project.

---

## Development Progression

The implementation was developed incrementally through structured programming exercises.

| Stage | Technical Focus |
|---|---|
| 01 | Credential data model and vault initialization |
| 02 | Interactive menu and password confirmation |
| 03 | Recursive website search |
| 04 | Username filtering and website sorting |
| 05 | Conditional deletion and collection management |
| 06 | Masked password transformations |
| 07 | Reusable predicates and comparators |
| 08 | Higher-order functions and function chaining |
| 09 | Custom closure execution and dynamic sorting |

The original Git history documents the incremental implementation of these exercises.

---

## Getting Started

### Requirements

- macOS 14.5 or later
- Xcode or Xcode Command Line Tools
- Swift compiler

### Clone the Repository

```bash
git clone https://github.com/arj4ng/PasswordManager.git
cd PasswordManager
```

### Option 1: Run with Xcode

```bash
open "Password Manager.xcodeproj"
```

Select the macOS command-line target and run the project using `Cmd + R`.

### Option 2: Run from Terminal

```bash
swiftc "Password Manager/"*.swift -o PasswordManager
./PasswordManager
```

The application initializes three demonstration entries and opens its interactive menu.

Use fictional credentials only.

---

## Potential Improvements

- Integrate macOS Keychain for credential storage
- Replace the hardcoded master password
- Introduce comprehensive access control
- Prevent accidental plaintext credential output
- Implement hidden password input
- Replace recursive menu navigation with an iterative loop
- Handle end-of-input and invalid input safely
- Replace counter-based IDs with UUIDs
- Add credential editing and individual deletion
- Separate business logic from console presentation
- Introduce automated unit tests
- Develop a native SwiftUI interface

---

## Project Context

This application was developed in January 2026 during my mobile application development training at Syntax Institut.

It represents a progression from foundational Swift programming and object-oriented data modeling toward reusable functional programming techniques, recursive algorithms and interactive application architecture.

The repository preserves the educational implementation and its original development history.

---

<div align="center">

## Author

**Arjang Khademi**

Software Developer · UI/UX Design · Creative Technology

[![GitHub](https://img.shields.io/badge/GitHub-arj4ng-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/arj4ng)

<br>

*Built with Swift. Developed through continuous learning.*

</div>
