# QML Syntax Basics — Quick Notes

Source: https://doc.qt.io/qt-6/qtqml-syntax-basics.html  
Last reviewed: 2026-04-19

## Start Here (20 minutes)
All 4 steps are visible at once in `QMLBasics/Main.qml` (700x700 window, 2x2 grid).

**What you see on screen:**
- Top-left: Step 1 — basic `Rectangle` + `Text`
- Top-right: Step 2 — property binding (`width: parent.width * 0.6`)
- Bottom-left: Step 3 — `MouseArea` click interaction (click to toggle)
- Bottom-right: Step 4 — `anchors.margins` spacing demo

**Try these (in order):**
1. Run the app and confirm all 4 cards are visible.
2. Step 1: change the text value and color, rebuild.
3. Step 2: resize the window — observe binding update on the inner rectangle.
4. Step 3: click the rectangle — observe color/text toggle.
5. Step 4: change the margin value in code, rebuild — observe spacing change.

Practice file: `QMLBasics/Main.qml`

## 1) What QML is
- QML is a **declarative** language: you describe objects, their properties, and relationships.
- It supports imperative JavaScript snippets when needed (for logic/event handling).
- QML files define object trees loaded by the QML engine.

## 2) Import statements
At the top of a `.qml` file, you can import:
- A QML module
- A local directory with QML types
- A JavaScript file (usually qualified with `as`)

General forms:
- `import <ModuleIdentifier> [<Version>] [as <Qualifier>]`
- `import "<Directory>"`
- `import "<JavaScriptFile>" [as <ScriptIdentifier>]`

Examples:
- `import QtQuick 2.0`
- `import QtQuick.LocalStorage 2.0 as Database`
- `import "../privateComponents"`
- `import "helpers.js" as Script`

## 3) Object declarations
Basic pattern:

```qml
import QtQuick 2.0

Rectangle {
    width: 100
    height: 100
    color: "red"
}
```

Notes:
- Type names start with uppercase (e.g., `Rectangle`, `Text`).
- Inside `{ }`, you set properties and can declare child objects.
- Short one-line form is possible for very small declarations.

## 4) Child objects and object tree
Nested objects create a tree:

```qml
Rectangle {
    width: 200
    height: 200

    Text {
        anchors.centerIn: parent
        text: "Hello, QML!"
    }
}
```

Important distinction:
- **Object tree parent**: structural parent in QML object hierarchy.
- **Visual parent** (`Item.parent`): parent in visual scene/layout.
- Often same in simple examples, but conceptually different.

## 5) Comments
QML comments follow JavaScript style:
- Single-line: `// ...`
- Multi-line: `/* ... */`

```qml
Text {
    text: "Hello world" // inline comment
    /* Multi-line
       comment */
}
```

## 6) Minimal template for first files

```qml
import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 480
    height: 320
    title: "QML Basics"

    Text {
        anchors.centerIn: parent
        text: "Hello QML"
    }
}
```

## 7) Practice checklist
- Create one `Rectangle` and set size/color.
- Add a centered `Text` child.
- Add at least one property binding (e.g., `width: parent.width * 0.5`).
- Add a comment block describing what each object does.
- Use a `bool` property to toggle state instead of comparing strings.

## 8) Next docs to read
- QML imports: https://doc.qt.io/qt-6/qtqml-syntax-imports.html
- QML object attributes: https://doc.qt.io/qt-6/qtqml-syntax-objectattributes.html
- QML language overview: https://doc.qt.io/qt-6/qtqml-language-topic.html

## 9) Homework Task — Mix All Basic Steps
Build one small `Basic QML` screen that combines all 4 steps in a single result:

1. **Step 1 (UI base):**
    - Create one centered `Rectangle` with one centered `Text`.
2. **Step 2 (binding):**
    - Add one property binding, for example:
      - `Rectangle.width: parent.width * 0.4`
3. **Step 3 (interaction):**
    - Add one `MouseArea` inside the rectangle.
    - On click, toggle:
      - Rectangle color (`steelblue` ↔ `tomato`)
      - Text (`"Hello QML"` ↔ `"Clicked"`)
4. **Step 4 (margins):**
    - Add one inner rectangle.
    - Use `anchors.fill: parent` and `anchors.margins: 24`.

### Homework rules
- Use only these concepts: `Rectangle`, `Text`, `anchors.centerIn`, one binding, one `MouseArea`, `anchors.margins`.
- A `bool` property for toggling is fine.
- Do not add sliders/buttons yet.
- Keep all code inside `QMLBasics/Main.qml`.

### Self-check
- Does the rectangle stay centered?
- Does width update when window size changes?
- Does click toggle both color and text?
- Does inner spacing update when `anchors.margins` changes?

### Expected output checklist (text-only)
- Window title shows: `Basic QML`.
- All 4 step cards are visible in a 2×2 grid.
- Step 1: a blue rectangle with white text in the center.
- Step 2: resizing the window changes the inner rectangle width (binding works).
- Step 3: clicking the rectangle toggles:
    - color: `steelblue` ↔ `tomato`
    - text: `Click Me` ↔ `Clicked`
- Step 4: inner rectangle has visible spacing from outer edges (margin effect).
