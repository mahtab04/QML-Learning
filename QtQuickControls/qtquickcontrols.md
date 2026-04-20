# Qt Quick Controls — Quick Notes

Source: https://doc.qt.io/qt-6/qtquickcontrols-index.html  
Last reviewed: 2026-04-20

## Start Here (30 minutes)
The practice app uses `Main.qml` as a thin shell with a `TabBar` + `StackLayout`, and each tab's content lives in its own QML file — one per category of controls.

**Project structure:**
```
Main.qml                  → ApplicationWindow + TabBar + StackLayout shell
TextInputSection.qml      → TextField, TextArea (password field)
SelectionSection.qml      → ComboBox, SpinBox, CheckBox, Switch, RadioButton, ButtonGroup
ValueSection.qml          → Slider, ProgressBar, Dial
FeedbackSection.qml       → BusyIndicator, Switch, Button, Label
DialogSection.qml         → Dialog (info + confirm)
```

**What you see on screen:**
- A styled `ApplicationWindow` with a `ToolBar` header (title + Reset button)
- 5 equal-width tabs switching between sections via `StackLayout`
- Tab 1 — **Text Input**: `TextField` (username + password), `TextArea`
- Tab 2 — **Selection**: `ComboBox`, `SpinBox`, `CheckBox`, `Switch`, `RadioButton` with `ButtonGroup`
- Tab 3 — **Values**: `Slider` + live `Label`, `ProgressBar`, `Dial`
- Tab 4 — **Feedback**: `BusyIndicator`, `Switch`, submit `Button` + status `Label`
- Tab 5 — **Dialogs**: `Dialog` (Ok), `Dialog` (Ok + Cancel)

**Try these (in order):**
1. Run the app — confirm five tabs are visible and switchable.
2. Tab 1: type in username, toggle password visibility, write in text area.
3. Tab 2: choose a role from ComboBox, change age SpinBox, toggle switches, select gender radio.
4. Tab 3: drag Volume slider — watch ProgressBar follow; turn the Dial.
5. Tab 4: toggle Loading switch — BusyIndicator spins; click Submit — status label updates.
6. Tab 5: open Info and Confirm dialogs — observe dialog result labels.
7. Click Reset — everything returns to default.
8. Try changing the style: run with `-style Material` or set `QT_QUICK_CONTROLS_STYLE=Fusion`.

### Controls currently used in this demo

| Control | File | Purpose |
|---|---|---|
| `ApplicationWindow` | Main.qml | Root window with header support |
| `ToolBar` | Main.qml | Hosts title label + Reset button |
| `TabBar` + `TabButton` | Main.qml | Equal-width tabs to switch sections |
| `StackLayout` | Main.qml | Shows one section at a time |
| `ScrollView` | Main.qml | Makes content scrollable |
| `GroupBox` | All sections | Groups related controls with a title |
| `TextField` | TextInputSection | Single-line text input (+ password) |
| `TextArea` | TextInputSection | Multi-line text input |
| `ComboBox` | SelectionSection | Dropdown role selection |
| `SpinBox` | SelectionSection | Numeric age picker |
| `CheckBox` | SelectionSection | Toggle "Remember me" |
| `Switch` | SelectionSection, Feedback | Toggle on/off controls |
| `RadioButton` | SelectionSection | Exclusive gender selection |
| `ButtonGroup` | SelectionSection | Explicit exclusive group for radios |
| `Slider` | ValueSection | Volume control |
| `ProgressBar` | ValueSection | Mirrors slider value |
| `Dial` | ValueSection | Rotary speed control |
| `BusyIndicator` | FeedbackSection | Spinning loading indicator |
| `Button` | FeedbackSection, Dialog | Action triggers |
| `Label` | Multiple | Status text display |
| `Dialog` | DialogSection | Modal info & confirm popups |

> **Not in this demo (covered in examples below):** `Page`, `Pane`, `StackView`, `SwipeView`, `ListView`, `Drawer`, `Menu`, `MenuBar`, `ToolTip`, `Popup`, `RangeSlider`, `Tumbler`, `PageIndicator`, `SplitView`, `DelayButton`

---

## 1) What Qt Quick Controls is
- Qt Quick Controls is a module that provides a **set of UI controls** to build complete interfaces in Qt Quick.
- Controls are built on top of `QtQuick.Templates` (non-visual logic) with styling on top.
- Originally focused on touch UIs, now also targeting native desktop look-and-feel.
- Comes with several built-in styles: Basic, Fusion, Material, Universal, Imagine, macOS, Windows, iOS, FluentWinUI3.

## 2) Import statements
To use Qt Quick Controls in QML:

```qml
import QtQuick.Controls
```

For a specific style (compile-time selection):
```qml
import QtQuick.Controls.Material
```

For layouts (often used alongside controls):
```qml
import QtQuick.Layouts
```

CMake setup (C++ side):
```cmake
find_package(Qt6 REQUIRED COMPONENTS QuickControls2)
target_link_libraries(mytarget PRIVATE Qt6::QuickControls2)
```

## 3) ApplicationWindow — the root control
`ApplicationWindow` replaces the basic `Window` when using controls. It adds support for `header`, `footer`, and `menuBar`.

```qml
import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 640
    height: 480
    title: "My App"

    header: ToolBar {
        Label {
            text: "Header"
            anchors.centerIn: parent
        }
    }

    Label {
        text: "Hello, Controls!"
        anchors.centerIn: parent
    }
}
```

Key properties:
- `header` — item displayed at the top (usually `ToolBar` or `TabBar`)
- `footer` — item displayed at the bottom
- `menuBar` — a `MenuBar` for desktop-style menus

## 4) Control categories at a glance

### Button controls
| Control | Purpose |
|---|---|
| `Button` | Push-button, triggers an action |
| `CheckBox` | Toggle on/off with a check indicator |
| `RadioButton` | Exclusive selection within a group |
| `Switch` | Toggle on/off with a sliding indicator |
| `DelayButton` | Triggers when held down long enough |
| `RoundButton` | Rounded push-button |
| `ToolButton` | Button styled for use in `ToolBar` |

### Container controls
| Control | Purpose |
|---|---|
| `ApplicationWindow` | Top-level window with header/footer |
| `Frame` | Visual border for grouping controls |
| `GroupBox` | Frame with a title |
| `Page` | Page with header/footer support |
| `Pane` | Background panel matching app style |
| `ScrollView` | Scrollable wrapper |
| `StackView` | Stack-based page navigation |
| `SwipeView` | Swipe between pages |
| `TabBar` | Tab-based switching |
| `ToolBar` | Toolbar container |
| `SplitView` | Draggable splitter between items |

### Input controls
| Control | Purpose |
|---|---|
| `TextField` | Single-line text input |
| `TextArea` | Multi-line text input |
| `ComboBox` | Drop-down selection |
| `Slider` | Select a value by sliding |
| `RangeSlider` | Select a range with two handles |
| `SpinBox` | Numeric value with up/down buttons |
| `Dial` | Circular rotary control |
| `Tumbler` | Spinnable wheel picker |

### Indicator controls
| Control | Purpose |
|---|---|
| `ProgressBar` | Shows progress of an operation |
| `BusyIndicator` | Spinning indicator for background activity |
| `ScrollBar` | Interactive scroll bar |
| `PageIndicator` | Dots indicating current page |

### Popup controls
| Control | Purpose |
|---|---|
| `Dialog` | Modal/non-modal dialog with buttons |
| `Popup` | Base popup type |
| `Drawer` | Side panel, swipe to open/close |
| `Menu` | Context or popup menu |
| `ToolTip` | Hover tip for any control |

### Navigation controls
| Control | Purpose |
|---|---|
| `StackView` | Push/pop page navigation |
| `SwipeView` | Swipe-based page navigation |
| `TabBar` + `TabButton` | Tab switching |
| `Drawer` | Hamburger-menu style navigation |

## 5) Common control examples

### Button
```qml
Button {
    text: "Click Me"
    onClicked: console.log("Button clicked")
}
```

### CheckBox
```qml
CheckBox {
    text: "Enable notifications"
    onCheckedChanged: console.log("checked:", checked)
}
```

### TextField + TextArea
```qml
TextField {
    placeholderText: "Enter name..."
    onTextChanged: console.log(text)
}

TextArea {
    placeholderText: "Enter description..."
    wrapMode: TextArea.Wrap
}
```

### Slider
```qml
Slider {
    from: 0
    to: 100
    value: 50
    stepSize: 1
    onValueChanged: console.log("Value:", value)
}
```

### ComboBox
```qml
ComboBox {
    model: ["Option A", "Option B", "Option C"]
    onCurrentTextChanged: console.log("Selected:", currentText)
}
```

### RadioButton + ButtonGroup (best practice)
```qml
// Always use ButtonGroup for explicit exclusive selection
ButtonGroup { id: sizeGroup }

RadioButton {
    text: "Small"
    ButtonGroup.group: sizeGroup
    checked: true
}
RadioButton {
    text: "Medium"
    ButtonGroup.group: sizeGroup
}
RadioButton {
    text: "Large"
    ButtonGroup.group: sizeGroup
}
```

### TabBar + SwipeView
```qml
TabBar {
    id: tabBar
    TabButton { text: "Page 1" }
    TabButton { text: "Page 2" }
}

SwipeView {
    currentIndex: tabBar.currentIndex
    onCurrentIndexChanged: tabBar.currentIndex = currentIndex

    Page { Label { text: "Content 1"; anchors.centerIn: parent } }
    Page { Label { text: "Content 2"; anchors.centerIn: parent } }
}
```

---

## 6) Container & Navigation Controls — Interview Favorites

These are the most commonly asked controls in Qt/QML interviews and widely used in real projects. They will be covered in a separate project for hands-on practice.

### Page
A styled container with optional `header` and `footer`. Used inside `StackView` or `SwipeView`.
```qml
Page {
    title: "Profile"

    header: Label {
        text: parent.title
        font.pixelSize: 20
        padding: 10
    }

    Label {
        text: "Page body content"
        anchors.centerIn: parent
    }

    footer: ToolBar {
        Label { text: "Footer"; anchors.centerIn: parent }
    }
}
```
Key points:
- `Page` inherits from `Pane` — it has built-in padding and background.
- `title` property is useful when pages are managed by `StackView`.
- Unlike raw `Item`, `Page` background matches the application style.

### Pane
A simple background panel that matches the app theme. Use it to visually group content.
```qml
Pane {
    width: 300
    padding: 16

    ColumnLayout {
        anchors.fill: parent
        Label { text: "Inside a Pane" }
        Button { text: "Action" }
    }
}
```
Key points:
- `Pane` provides a styled `background` — unlike `Item` which has no visual.
- Often used as a card-like container or content wrapper.
- `padding` controls internal spacing (default varies by style).

### StackView — Stack-based navigation (push/pop)
The most common navigation pattern in mobile and desktop apps.
```qml
ApplicationWindow {
    visible: true; width: 640; height: 480

    StackView {
        id: stackView
        anchors.fill: parent
        initialItem: homePage
    }

    Component {
        id: homePage
        Page {
            title: "Home"
            Column {
                anchors.centerIn: parent
                spacing: 10
                Label { text: "Home Page" }
                Button {
                    text: "Go to Settings"
                    onClicked: stackView.push(settingsPage)
                }
            }
        }
    }

    Component {
        id: settingsPage
        Page {
            title: "Settings"
            Column {
                anchors.centerIn: parent
                spacing: 10
                Label { text: "Settings Page" }
                Button {
                    text: "Back"
                    onClicked: stackView.pop()
                }
            }
        }
    }
}
```
Key properties & methods:
| API | Purpose |
|---|---|
| `initialItem` | First page shown on startup |
| `push(item)` | Navigate forward (adds to stack) |
| `pop()` | Navigate back (removes top page) |
| `replace(item)` | Replace current page |
| `clear()` | Remove all pages |
| `depth` | Number of pages in the stack |
| `currentItem` | Currently visible page |

Transition animations are built-in and customizable.

### SwipeView — Swipe between pages
Best for wizard-like flows or tab content with gesture support.
```qml
ApplicationWindow {
    visible: true; width: 640; height: 480

    SwipeView {
        id: swipeView
        anchors.fill: parent
        currentIndex: pageIndicator.currentIndex

        Page {
            Label { text: "Page 1"; anchors.centerIn: parent }
        }
        Page {
            Label { text: "Page 2"; anchors.centerIn: parent }
        }
        Page {
            Label { text: "Page 3"; anchors.centerIn: parent }
        }
    }

    footer: PageIndicator {
        id: pageIndicator
        count: swipeView.count
        currentIndex: swipeView.currentIndex
        anchors.horizontalCenter: parent.horizontalCenter
    }
}
```
Key points:
- Children are laid out side by side; user swipes horizontally.
- `PageIndicator` shows dots for the current page.
- Two-way bind `currentIndex` with `TabBar` or `PageIndicator`.
- `interactive: false` disables gesture (programmatic-only navigation).

### SwipeView vs StackView — Interview Question

| Aspect | StackView | SwipeView |
|---|---|---|
| Navigation model | Push/pop (hierarchical) | Flat (linear pages) |
| Gesture | None by default | Swipe left/right |
| Use case | Settings → Detail → Sub-detail | Onboarding wizard, tabs |
| Memory | Lazy (only current + cached) | All pages loaded |
| Back navigation | `pop()` returns to previous | Swipe or set index |

### ListView — Most used view control
```qml
ListView {
    width: 300; height: 400
    model: ["Apple", "Banana", "Cherry", "Date", "Elderberry"]

    delegate: ItemDelegate {
        width: ListView.view.width
        text: modelData
        highlighted: ListView.isCurrentItem
        onClicked: ListView.view.currentIndex = index
    }
}
```

ListView with a ListModel:
```qml
ListModel {
    id: contactModel
    ListElement { name: "Alice"; role: "Developer" }
    ListElement { name: "Bob"; role: "Designer" }
    ListElement { name: "Carol"; role: "Manager" }
}

ListView {
    width: 350; height: 400
    model: contactModel
    spacing: 4

    delegate: ItemDelegate {
        width: ListView.view.width
        text: name + " — " + role
    }
}
```
Key points:
- `delegate` defines how each item looks (use `ItemDelegate` for styled items).
- `model` can be a JS array, `ListModel`, or C++ model (`QAbstractListModel`).
- `currentIndex` tracks the selected item.
- `highlight` component draws behind the current item.
- `section.property` groups items with section headers.

### Drawer — Side panel navigation
```qml
ApplicationWindow {
    id: window
    visible: true; width: 640; height: 480

    Drawer {
        id: drawer
        width: 0.66 * window.width
        height: window.height

        ListView {
            anchors.fill: parent
            model: ["Home", "Settings", "About"]
            delegate: ItemDelegate {
                width: parent.width
                text: modelData
                onClicked: {
                    console.log("Navigate to:", modelData)
                    drawer.close()
                }
            }
        }
    }

    header: ToolBar {
        RowLayout {
            anchors.fill: parent
            ToolButton {
                text: "☰"
                onClicked: drawer.open()
            }
            Label {
                text: "My App"
                Layout.fillWidth: true
            }
        }
    }
}
```
Key points:
- `edge: Qt.LeftEdge` (default) or `Qt.RightEdge`.
- Can be opened by swiping from the edge or programmatically.
- `modal: true` (default) dims the background and closes on outside click.
- Commonly used with `StackView` for hamburger-menu navigation.

### Menu + MenuBar
```qml
ApplicationWindow {
    visible: true; width: 640; height: 480

    menuBar: MenuBar {
        Menu {
            title: "File"
            MenuItem {
                text: "Open"
                onTriggered: console.log("Open clicked")
            }
            MenuItem {
                text: "Save"
                shortcut: "Ctrl+S"
                onTriggered: console.log("Save clicked")
            }
            MenuSeparator {}
            MenuItem {
                text: "Exit"
                onTriggered: Qt.quit()
            }
        }
        Menu {
            title: "Help"
            MenuItem {
                text: "About"
                onTriggered: console.log("About clicked")
            }
        }
    }
}
```

Context menu (right-click):
```qml
TextArea {
    text: "Right-click me"

    MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.RightButton
        onClicked: contextMenu.popup()
    }

    Menu {
        id: contextMenu
        MenuItem { text: "Cut" }
        MenuItem { text: "Copy" }
        MenuItem { text: "Paste" }
    }
}
```

### ToolTip
```qml
Button {
    text: "Hover me"
    ToolTip.visible: hovered
    ToolTip.text: "This button does something important"
    ToolTip.delay: 500        // ms before showing
    ToolTip.timeout: 3000     // ms before auto-hiding
}
```

### Popup
Base type for all popups (Dialog, Drawer, Menu all inherit from Popup).
```qml
Popup {
    id: popup
    width: 250; height: 150
    modal: true
    anchors.centerIn: Overlay.overlay

    ColumnLayout {
        anchors.fill: parent
        Label { text: "Custom popup content" }
        Button {
            text: "Close"
            onClicked: popup.close()
        }
    }
}

Button {
    text: "Open Popup"
    onClicked: popup.open()
}
```

### Dialog (detailed)
```qml
Dialog {
    id: dialog
    title: "Delete Item?"
    modal: true
    anchors.centerIn: Overlay.overlay
    standardButtons: Dialog.Ok | Dialog.Cancel

    // Custom content
    ColumnLayout {
        Label { text: "This action cannot be undone." }
        CheckBox { text: "Don't ask again" }
    }

    onAccepted: console.log("Deleted")
    onRejected: console.log("Cancelled")
}
```

### RangeSlider
```qml
RangeSlider {
    from: 0; to: 100
    first.value: 20
    second.value: 80
    onFirst.valueChanged: console.log("Min:", first.value)
    onSecond.valueChanged: console.log("Max:", second.value)
}
```

### Tumbler (wheel picker)
```qml
Row {
    spacing: 8
    Tumbler {
        model: 24  // 0-23 hours
        wrap: true
    }
    Tumbler {
        model: 60  // 0-59 minutes
        wrap: true
    }
}
```

### DelayButton
```qml
DelayButton {
    text: "Hold to Confirm"
    delay: 2000  // 2 seconds
    onActivated: console.log("Confirmed!")
}
```

### SplitView
```qml
SplitView {
    anchors.fill: parent
    orientation: Qt.Horizontal

    Rectangle {
        SplitView.preferredWidth: 200
        SplitView.minimumWidth: 100
        color: "lightblue"
        Label { text: "Left panel"; anchors.centerIn: parent }
    }

    Rectangle {
        SplitView.fillWidth: true
        color: "lightyellow"
        Label { text: "Main content"; anchors.centerIn: parent }
    }
}
```

---

## 7) Interview Quick Reference — Common Patterns

### Pattern 1: StackView + Drawer (Mobile app skeleton)
```qml
ApplicationWindow {
    id: window
    visible: true; width: 360; height: 640

    Drawer {
        id: drawer
        width: 250; height: window.height
        ListView {
            anchors.fill: parent
            model: ListModel {
                ListElement { title: "Home"; page: "homePage" }
                ListElement { title: "Profile"; page: "profilePage" }
            }
            delegate: ItemDelegate {
                text: title
                width: parent.width
                onClicked: {
                    stackView.replace(page)
                    drawer.close()
                }
            }
        }
    }

    header: ToolBar {
        RowLayout {
            anchors.fill: parent
            ToolButton { text: "☰"; onClicked: drawer.open() }
            Label { text: stackView.currentItem?.title ?? "App"; Layout.fillWidth: true }
        }
    }

    StackView {
        id: stackView
        anchors.fill: parent
        initialItem: Page { title: "Home"; Label { text: "Home"; anchors.centerIn: parent } }
    }
}
```

### Pattern 2: TabBar + SwipeView (Tab navigation)
```qml
ApplicationWindow {
    visible: true; width: 640; height: 480

    header: TabBar {
        id: tabBar
        TabButton { text: "Chat" }
        TabButton { text: "Contacts" }
        TabButton { text: "Settings" }
    }

    SwipeView {
        anchors.fill: parent
        currentIndex: tabBar.currentIndex
        onCurrentIndexChanged: tabBar.currentIndex = currentIndex

        Page { title: "Chat";     Label { text: "Chat list"; anchors.centerIn: parent } }
        Page { title: "Contacts"; Label { text: "Contact list"; anchors.centerIn: parent } }
        Page { title: "Settings"; Label { text: "Settings page"; anchors.centerIn: parent } }
    }
}
```

### Pattern 3: Dialog with form input
```qml
Dialog {
    id: loginDialog
    title: "Log In"
    modal: true
    anchors.centerIn: Overlay.overlay
    standardButtons: Dialog.Ok | Dialog.Cancel

    ColumnLayout {
        spacing: 10
        TextField { id: emailField; placeholderText: "Email" }
        TextField { id: passField; placeholderText: "Password"; echoMode: TextInput.Password }
    }

    onAccepted: console.log("Login:", emailField.text)
}
```

## 8) Styling

### Available styles
| Style | Notes |
|---|---|
| **Basic** | Lightweight, maximum performance, cross-platform |
| **Fusion** | Desktop-oriented, cross-platform |
| **Material** | Google Material Design, higher resource usage |
| **Universal** | Microsoft Universal Design, higher resource usage |
| **Imagine** | Image-asset based, fully customizable |
| **macOS** | Native look, macOS only |
| **Windows** | Native look, Windows only |
| **iOS** | Native look, iOS only |
| **FluentWinUI3** | Modern Windows 11 look, cross-platform |

### Default style per platform
- **Android** → Material
- **iOS** → iOS
- **Linux** → Fusion
- **macOS** → macOS
- **Windows** → Windows
- All others → Basic

### Setting the style (4 methods, highest priority first)
1. **C++ API**: `QQuickStyle::setStyle("Material");`
2. **Command-line**: `./app -style Material`
3. **Environment variable**: `QT_QUICK_CONTROLS_STYLE=Material`
4. **Configuration file** (`qtquickcontrols2.conf`):
   ```ini
   [Controls]
   Style=Material
   ```

### Compile-time vs. run-time selection
- **Compile-time**: import the style directly (`import QtQuick.Controls.Material`). Better for QML compiler optimizations, but locks you into one style per binary.
- **Run-time**: import `QtQuick.Controls` and set the style via one of the 4 methods above. One binary can support multiple styles.

## 9) Minimal template

```qml
import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 640
    height: 480
    title: "Qt Quick Controls App"

    Button {
        text: "Push Me"
        anchors.centerIn: parent
        onClicked: console.log("Clicked!")
    }
}
```

## 10) Practice checklist
- [x] Create an `ApplicationWindow` with a title and size.
- [x] Add a `header` using `ToolBar` with a `Label` + Reset `Button`.
- [x] Place a `Button` and handle `onClicked`.
- [x] Add a `CheckBox` and a `Switch`, read their `checked` property.
- [x] Add a `TextField` and display its content.
- [x] Add a `Slider` and bind its `value` to a `ProgressBar`.
- [x] Use `TabBar` + `StackLayout` with content split into separate QML files.
- [x] Add `Dialog` controls (info + confirm) with `standardButtons`.
- [x] Use `ButtonGroup` for explicit `RadioButton` exclusivity.
- [ ] Use `StackView` with push/pop navigation (separate project).
- [ ] Use `SwipeView` + `PageIndicator` (separate project).
- [ ] Use `Drawer` for hamburger-menu navigation (separate project).
- [ ] Use `ListView` with `ItemDelegate` and a `ListModel` (separate project).
- [ ] Change the app style using the environment variable and observe differences.

## 11) Next docs to read
- Qt Quick Controls styles: https://doc.qt.io/qt-6/qtquickcontrols-styles.html
- Customizing controls: https://doc.qt.io/qt-6/qtquickcontrols-customize.html
- Qt Quick Layouts: https://doc.qt.io/qt-6/qtquicklayouts-index.html
- Icons in controls: https://doc.qt.io/qt-6/qtquickcontrols-icons.html
- Configuration file: https://doc.qt.io/qt-6/qtquickcontrols-configuration.html
- StackView: https://doc.qt.io/qt-6/qml-qtquick-controls-stackview.html
- SwipeView: https://doc.qt.io/qt-6/qml-qtquick-controls-swipeview.html
- Drawer: https://doc.qt.io/qt-6/qml-qtquick-controls-drawer.html
- ListView: https://doc.qt.io/qt-6/qml-qtquick-listview.html
- Gallery example (all controls): https://doc.qt.io/qt-6/qtquickcontrols-gallery-example.html

## 12) Homework Task — Build a Navigation App

Create a **new project** that combines `StackView`, `Drawer`, `Page`, and `ListView` — the controls not included in this demo.

1. **ApplicationWindow** with a `ToolBar` header containing a hamburger `ToolButton` (☰) and a title `Label`.
2. **Drawer** on the left with a `ListView` of at least 3 pages (Home, Profile, Settings).
3. **StackView** as the main content area with `initialItem` set to a Home `Page`.
4. Clicking a drawer item should `stackView.replace()` to the corresponding `Page`.
5. Each `Page` should have:
   - A `title` property
   - Unique content (e.g., Home has a welcome label, Profile has a `TextField`, Settings has a `Switch`)
6. At least one page should contain a `ListView` with a `ListModel` of 5+ items.
7. Add a `SwipeView` + `PageIndicator` on one of the pages (e.g., an onboarding carousel).

### Homework rules
- Split into multiple QML files (one `Page` per file).
- Register all QML files in `CMakeLists.txt` under `QML_FILES`.
- Use `ItemDelegate` in `ListView` (not raw `Rectangle`).
- Use `Overlay.overlay` for any popup centering.

### Self-check
- Does the hamburger button open the Drawer?
- Does selecting a drawer item navigate via StackView?
- Does the ListView display items with proper delegates?
- Does the SwipeView allow swiping with a PageIndicator?
- Is code split into separate QML files?

### Key concepts tested
- `StackView` push/pop/replace navigation
- `Drawer` + `ToolButton` pattern
- `Page` with header/footer
- `ListView` + `ListModel` + `ItemDelegate`
- `SwipeView` + `PageIndicator`
- Multi-file QML project structure
