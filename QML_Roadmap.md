# QML Learning Roadmap — Basics to Advanced

A structured, step-by-step guide to mastering QML and Qt Quick.

## Quick Reference

- QML syntax notes: [basicqml.md](QMLBasics/basicqml.md)
- Practice app: `QMLBasics/Main.qml` (all steps visible, uses only Phase 1 concepts)

---

## Phase 1: Foundations

### 1. QML Syntax & Structure
- QML document structure (imports, root element)
- Properties, property bindings, and expressions
- `id`, `parent`, `anchors` basics
- Comments and naming conventions

### 2. Basic Types & Elements
- `Item`, `Rectangle`, `Text`, `Image`
- Visual sizing and positioning basics
- Colors, gradients, opacity
- `width`, `height`, `x`, `y` positioning

### 3. Property Bindings & Signals
- One-way property bindings
- Basic signal handlers (`onClicked`) through `MouseArea`
- Binding updates when parent/window size changes
- Keep advanced signals for later phases

### 4. Positioning & Layouts
- Manual positioning (`x`, `y`)
- Anchors basics (`anchors.fill`, `anchors.centerIn`, margins)
- Keep advanced layouts for a separate topic after Controls

---

## Phase 2: Core Controls & Interaction

### 5. Qt Quick Controls
- Importing `QtQuick.Controls`
- `Button`, `Label`, `TextField`, `TextArea`
- `CheckBox`, `RadioButton`, `Switch`
- `ComboBox`, `SpinBox`, `Slider`
- `ToolBar`, `TabBar`, `SwipeView`
- `Dialog`, `Popup`, `Drawer`

### 5a. Layouts & Positioners (Separate Deep Topic)
- `Row`, `Column`, `Grid`, `Flow` positioners
- `RowLayout`, `ColumnLayout`, `GridLayout` (Qt Quick Layouts)
- `Layout.fillWidth`, `Layout.fillHeight`, `Layout.alignment`
- Spacing, margins, and padding
- Practice: convert one manually positioned screen into layout-based UI

### 6. Input Handling
- `MouseArea` — clicked, pressed, doubleClicked, position tracking
- `TapHandler`, `DragHandler`, `PinchHandler` (pointer handlers)
- `Keys` attached property and keyboard focus
- `FocusScope` and `activeFocus` vs `focus`
- `TextInput` vs `TextField`

### 7. ListView & Data Models
- `ListModel` and `ListElement` (beginner)
- `ListView` with inline model
- `delegate`, `model`, `currentIndex`
- Simple `Repeater` usage
- Keep advanced model/view patterns for the next separate topic

### 7a. Advanced Models (Separate Deep-Dive Topic)

Take this topic only after you are comfortable with basic `ListView` + `ListModel`.
This is intentionally large and should be studied as a separate module.

#### Pure QML Models
- `ListModel` — dynamic, JS-friendly model for prototyping
- `ListElement` — defining static data inline
- `ObjectModel` — holds actual QML `Item` instances as delegates
- `DelegateModel` (a.k.a `VisualDataModel`) — advanced delegate management, groups
- `XmlListModel` — parsing XML/RSS feeds into a model
- Integer model — `model: 10` to repeat a delegate N times
- JS array as model — `model: ["a", "b", "c"]`

#### C++ Abstract Models
- **`QAbstractItemModel`** — base class for all models (tree, table, list)
  - Virtual methods: `index()`, `parent()`, `rowCount()`, `columnCount()`, `data()`
  - Used when you need a full tree/hierarchical model
- **`QAbstractListModel`** — simplified for flat lists (most common)
  - Override: `rowCount()`, `data()`, `roleNames()`
  - Editable: `setData()`, `flags()` with `Qt::ItemIsEditable`
  - Insertion: `beginInsertRows()` / `endInsertRows()`
  - Removal: `beginRemoveRows()` / `endRemoveRows()`
  - Move: `beginMoveRows()` / `endMoveRows()`
  - Reset: `beginResetModel()` / `endResetModel()`
  - Signal: `dataChanged()` for in-place updates
- **`QAbstractTableModel`** — for 2D table data
  - Override: `rowCount()`, `columnCount()`, `data()`, `headerData()`
  - Used with `TableView` in QML
- **`QStringListModel`** — ready-made model for a simple list of strings
- **`QStandardItemModel`** — generic tree/table model without subclassing
  - `QStandardItem` — individual item with roles
  - Quick prototyping but less performant than custom models

#### Proxy Models
- **`QSortFilterProxyModel`** — filtering and sorting on top of any source model
  - `setSourceModel()` to wrap an existing model
  - Override `filterAcceptsRow()` for custom filtering
  - Override `lessThan()` for custom sorting
  - `setFilterRegularExpression()`, `setFilterCaseSensitivity()`
  - `setSortRole()`, `setFilterRole()`
  - `sort()` call and dynamic sort order
  - Exposing filter/sort controls to QML via `Q_PROPERTY`
- **`QIdentityProxyModel`** — passes data through, useful for overriding `data()` without changing structure
- **`QTransposeProxyModel`** — swaps rows and columns
- **`QConcatenateTablesProxyModel`** — merges multiple models into one flat list
- **Custom proxy models** — subclass `QAbstractProxyModel` for full control over mapping

#### Roles System
- Default roles: `Qt::DisplayRole`, `Qt::EditRole`, `Qt::DecorationRole`
- Custom roles: `Qt::UserRole + N`
- `roleNames()` — mapping role integers to QML property names
- Accessing roles in QML delegates as named properties
- `model.roleName` vs `roleName` (with `required property`)

#### Model-View Signals & Updates
- `dataChanged(topLeft, bottomRight, roles)` — notify partial update
- `beginInsertRows()` / `endInsertRows()` — safe row insertion
- `beginRemoveRows()` / `endRemoveRows()` — safe row removal
- `beginMoveRows()` / `endMoveRows()` — reordering
- `beginResetModel()` / `endResetModel()` — full model reload
- `layoutChanged()` — for sort/reorder without structural changes

#### Using Models in QML Views
- `ListView` — vertical scrolling list
- `GridView` — grid of items
- `TableView` — 2D table (Qt 6)
- `TreeView` — hierarchical tree (Qt 6.4+)
- `PathView` — items along a custom path
- `Repeater` — stamp out items, no scrolling
- `DelegateChooser` — pick different delegates per role value
- `Instantiator` — create non-visual objects from a model

---

## Phase 3: Styling & Theming

### 8. Material & Universal Styles
- `QtQuick.Controls.Material` import
- `Material.theme` (Light / Dark)
- `Material.accent`, `Material.primary`, `Material.background`
- `Material.foreground`, `Material.elevation`
- Universal style basics

### 9. Custom Styling
- Customizing `background`, `contentItem` of controls
- `palette` property for color overrides
- Custom `Button`, `TextField`, `CheckBox` look and feel
- Creating reusable styled components

### 10. Fonts & Icons
- `font.pixelSize`, `font.family`, `font.bold`, `font.italic`
- Loading custom fonts with `FontLoader`
- Using icon fonts (Material Icons, FontAwesome)
- `Image` and `icon.source` on buttons

---

## Phase 4: Animation & Transitions

### 11. Basic Animations
- `NumberAnimation`, `ColorAnimation`, `RotationAnimation`
- `PropertyAnimation` and `property` target
- `Behavior` on properties
- Animation `duration`, `easing.type`

### 12. Advanced Animations
- `SequentialAnimation`, `ParallelAnimation`
- `PauseAnimation`
- `SpringAnimation`, `SmoothedAnimation`
- `Animator` types (for render-thread animations)

### 13. States & Transitions
- `states` array and `State` element
- `PropertyChanges` in states
- `when` conditions for auto state switching
- `transitions` array and `Transition` element
- Animating between states

---

## Phase 5: Navigation & Architecture

### 14. Navigation Patterns
- `StackView` — push, pop, replace
- `SwipeView` + `TabBar` combination
- `Drawer` for side navigation
- `PageIndicator`
- Dynamic page loading with `Loader`

### 15. Component & File Organization
- Defining inline components (`component`)
- Extracting QML files as reusable components
- Importing local QML modules
- `qmldir` file and module structure
- Singleton types in QML

### 16. Loader & Dynamic Objects
- `Loader` element — `source` and `sourceComponent`
- `active` property for lazy loading
- `Qt.createComponent()` and `createObject()`
- Dynamic object destruction

---

## Phase 6: C++ Integration

### 17. Exposing C++ to QML
- Registering types with `qmlRegisterType` / `QML_ELEMENT`
- Context properties via `setContextProperty`
- `setInitialProperties` (modern approach)
- Required properties in QML root element

### 18. QAbstractListModel (Deep Dive)
- Designing the internal data structure (`QList<struct>`, `QVector`)
- Thread safety considerations
- Persistent model indexes
- Drag-and-drop with `mimeData()`, `dropMimeData()`
- Undo/redo integration with models
- Unit testing models with `QAbstractItemModelTester`
- Performance: batch inserts, avoiding excessive `dataChanged` calls

### 19. QAbstractTableModel & Proxy Models (Deep Dive)
- Building editable table models for `TableView`
- `headerData()` for column/row headers
- Chaining multiple proxy models (filter → sort → display)
- `QSortFilterProxyModel` advanced: multi-column filter, fuzzy matching
- Mapping between proxy and source indexes (`mapToSource`, `mapFromSource`)
- Writing a custom `QAbstractProxyModel`
- `QConcatenateTablesProxyModel` for merging heterogeneous sources

### 20. Signals & Slots Across QML/C++
- Calling C++ slots from QML
- Connecting QML signals to C++ slots
- Emitting C++ signals and handling in QML
- `Q_INVOKABLE` methods
- `Q_PROPERTY` with `NOTIFY` signal

---

## Phase 7: Advanced QML

### 21. Graphics & Canvas
- `Canvas` element and JavaScript 2D drawing
- `Shape`, `ShapePath`, `PathLine`, `PathArc`, `PathCurve`
- Custom painting and clipping
- `layer.enabled` for offscreen rendering

### 22. Shaders & Effects
- `ShaderEffect` and fragment shaders
- `MultiEffect` (Qt 6)
- Built-in graphical effects (blur, shadow, colorize)
- `OpacityMask`, `DropShadow` (Qt5 Compat)

### 23. Particles
- `ParticleSystem`
- `Emitter`, `ImageParticle`, `ItemParticle`
- `Affector`, `Age`, `Gravity`, `Turbulence`
- `TrailEmitter`

### 24. JavaScript Integration
- Inline JS expressions
- JS functions in QML
- Importing `.js` files (`.pragma library`)
- Stateful vs stateless JS modules
- `WorkerScript` for background processing

---

## Phase 8: Real-World Application Topics

### 25. Networking
- `XMLHttpRequest` in QML
- `REST` API calls from QML/JS
- C++ `QNetworkAccessManager` exposed to QML
- Image loading from URLs

### 26. Local Storage & Settings
- `Settings` element (persistent app settings)
- `LocalStorage` (SQLite from QML)
- File I/O via C++ helpers

### 27. Internationalization
- `qsTr()` for translatable strings
- `qsTranslate()`, `QT_TR_NOOP()`
- Right-to-left layout support (`LayoutMirroring`)
- Plurals and string arguments

### 28. Performance Optimization
- Shader-based vs property-based animations
- `visible` vs `opacity: 0`
- Using `Loader` for lazy instantiation
- Reducing binding evaluations
- `%.qmlc` compiled cache files
- Profiling with Qt Quick Profiler

### 29. Testing
- `TestCase` element from `QtTest`
- `SignalSpy`
- `mouseClick()`, `keyClick()` simulation
- Unit testing QML components

---

## Phase 9: Deployment & Tooling

### 30. Build System
- CMake with `qt_add_qml_module`
- `qmldir` and module URI
- Resource system (`.qrc`)
- QML type compilation (ahead-of-time)

### 31. Debugging & Profiling
- QML Debugger in Qt Creator
- `console.log()`, `console.warn()`, `console.error()`
- Qt Quick Inspector
- QML Profiler for frame timing
- Environment variables (`QML_IMPORT_TRACE`, etc.)

### 32. Packaging & Distribution
- Static vs shared builds
- `windeployqt` / `macdeployqt` / `linuxdeployqt`
- App icon, version info, metadata
- Cross-platform deployment considerations

---

## Recommended Practice Order

| Step | Build This | Topics Practiced |
|------|-----------|-----------------|
| 1 | Basic screen | Rectangle, Text, `anchors.centerIn` |
| 2 | Resizable rectangle | One property binding |
| 3 | Clickable rectangle | `MouseArea`, `onClicked` |
| 4 | Margin demo card | `anchors.fill`, `anchors.margins` |
| 5 | Simple calculator | Layouts, Button, TextField |
| 6 | Todo list app | ListView, ListModel, delegates |
| 7 | Styled todo app | Material theme, custom styling |
| 8 | C++ backed todo | QAbstractListModel, C++ integration |
| 9 | REST API client | Networking, async, JSON parsing |
| 10 | Polished production app | Performance, i18n, testing, deploy |

---

## Key Resources

- **Qt Documentation**: https://doc.qt.io/qt-6/qmlapplications.html
- **Qt QML Book**: https://www.qt.io/product/qt6/qml-book
- **Qt Examples**: https://doc.qt.io/qt-6/qtquick-codesamples.html
- **Qt Academy**: https://academy.qt.io

---

> **Tip:** Work through each phase by building small projects. Don't move to the next phase until you're comfortable with the current one. The practice table above gives you a concrete project for each milestone.
