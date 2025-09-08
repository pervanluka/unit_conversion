# Unit Conversion Mini-App

A simple two-screen Flutter app that allows users to enter a **quantity**, **unit of measure**, and **ingredient name**, then converts the quantity between **metric** and **US standard units**, displaying the result demonstrating Clean code.

---

## 🎯 Goal
Build a Flutter app from scratch with:
- An **Input Screen** where the user provides details.
- A **Result Screen** that displays the converted value.
- Simple yet meaningful unit conversions.

---

## 📱 App Structure

### Screen 1 – Input Screen
- Input fields:
  - **Quantity** (numeric)
  - **Unit** (dropdown or selectable)
  - **Ingredient name** (text)
- **Convert button** to trigger conversion.
- Navigates to the Result Screen on tap.

### Screen 2 – Result Screen
- Displays:
  - Original **quantity + unit + ingredient**.
  - **Converted quantity with unit** (metric → US).

---

## ⚙️ Features to Implement
- At least one meaningful conversion, such as:
  - **Cups → Milliliters**
  - **Grams → Ounces**
- Basic state management:
  - `setState`, simple provider, or plain data passing.
- Unit conversion logic:
  - Can be **custom-coded** or use a package like [`unitates`](https://pub.dev/packages/unitates) or [`units_converter`](https://pub.dev/packages/units_converter).
- Basic navigation between screens.
- Include a **widget test** for the conversion logic or screen.
