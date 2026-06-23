# Clinical Research Flutter Components

A reusable Flutter component library developed for Clinical Research Forms (CRFs), supporting dynamic form rendering, validation, barcode scanning, and offline data collection.

---

## 📌 Project Overview

This project contains reusable Flutter components developed for a Clinical Research Application (CRF System).

The component library is designed to simplify development of data collection forms by providing configurable widgets, validation mechanisms, conditional visibility, barcode scanning, and offline data capture support.

The architecture promotes code reusability, consistency, maintainability, and rapid development across multiple CRFs.

---

## 🚀 Features

- Reusable UI Components
- Dynamic Form Rendering
- Form Validation Framework
- Conditional Visibility & Skip Logic
- Barcode Scanner Integration
- Masked Input Support
- Date & Time Pickers
- Dynamic Medicine Entry Forms
- Error Handling & Validation Dialogs
- Offline Data Collection Support
- Modular and Scalable Architecture

---

## 🏗 Architecture

- Component-Based Design
- Dynamic CRF Form Rendering
- Validation Framework
- Skip Logic Handling
- Offline-First Data Collection
- SQLite Local Storage
- Reusable Widget Library
- Modular Development Structure

---

## 🛠 Technologies Used

### Framework
- Flutter
- Dart

### Local Storage
- SQLite (Sqflite)

### API Integration
- REST APIs

### Packages
- flutter_barcode_scanner
- mask_text_input_formatter
- intl
- motion_tab_bar
- sqflite
- path_provider

---

## 📂 Project Structure

```text
lib/
├── widgets/
│   ├── custom_textfield.dart
│   ├── custom_dropdown.dart
│   ├── custom_datepicker.dart
│   ├── validation.dart
│   └── other_reusable_widgets.dart
```

---

## 📋 Components Summary

### MedicineInfo & MedicineBox

- Manage multiple medicine entries
- Capture medicine name, route, and dosage
- Dynamic add/remove functionality

### FormSection & QuestionContainer

- Standardized section headers
- Consistent question layout and styling

### TextQuestion

- Custom text input widget
- Built-in validation support
- Prefix and suffix icons
- Read-only mode support
- Obscure text option

### RadioQuestion

- Single-select options
- Validation support
- "Other" option with specify field
- Error handling support

### CheckboxGroup

- Multi-select options
- Dynamic "Other" field support
- Validation handling

### MultiReadingInputSection

- Multiple related readings
- "Don't Know" handling
- Dynamic visibility
- Validation support

### IdInput

- Barcode scanner integration
- Mask formatter support
- Validation support
- Custom input filtering

### DateQuestion & TimeQuestion

- Date picker
- Time picker
- Custom formatting
- Validation support

### ErrorText & DialogHelper

- Validation error display
- User-friendly validation dialogs

### FormNavigation

- Save action
- Cancel action
- Home navigation
- Standardized bottom navigation

---

## 📖 Usage

Import the required widget and configure it according to your study requirements.

Available reusable components include:

- TextQuestion
- RadioQuestion
- CheckboxGroup
- DateQuestion
- TimeQuestion
- IdInput
- MedicineInfo
- MedicineBox
- FormSection
- QuestionContainer
- FormNavigation

---

## 🎯 Key Benefits

- Faster CRF Development
- Consistent User Experience
- Reduced Code Duplication
- Improved Maintainability
- Reusable Validation Logic
- Offline Data Collection Support
- Scalable Architecture

---

## 👨‍💻 My Contribution

### Flutter Developer

Responsibilities:

- Designed and developed reusable Flutter components for Clinical Research Forms (CRFs).
- Implemented dynamic validation, conditional visibility, and skip logic.
- Developed barcode-enabled data capture controls.
- Created reusable architecture to accelerate CRF development.
- Supported offline data collection using SQLite.
- Improved maintainability through modular component design.
- Collaborated with API integration and synchronization workflows.

---

## 📸 Screenshots

Add screenshots of:

- Dynamic CRF Form
- Date Picker Component
- Radio Question Component
- Barcode Scanner Input
- Medicine Entry Section
- Validation Messages

Example:

```text
screenshots/
├── crf_form.png
├── barcode_scanner.png
├── date_picker.png
├── medicine_form.png
```

---

## 📌 Purpose

This project accelerates development of Clinical Research data entry forms, ensures UI consistency, reduces development effort, and supports offline-first data collection workflows used in healthcare and research studies.

---

## 📄 License

This repository is intended for portfolio and demonstration purposes.

---

## 👤 Author

**Subiha Masood Khan**

Flutter Developer | Web Developer | Android Developer

Experience:
- Flutter Development
- Clinical Research Applications
- Dynamic CRF Systems
- SQLite & Offline Storage
- REST API Integration
