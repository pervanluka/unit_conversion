Unit Conversation Mini-App
Goal
Create a simple, two‑screen Flutter app from scratch that allows users to enter:
	•	Quantity (number)
	•	Unit of measure (e.g., cups, liters)
	•	Ingredient name (e.g., “Flour”)
Then, allow the user to convert the quantity between metric and US standard units, displaying the result. 
Required App Structure
Screen 1 – Input Screen
	•	Input fields:
	    •	Quantity (numeric)
	    •	Unit (dropdown or selectable)
	    •	Ingredient name (text)
	•	A Convert button to trigger conversion.
	•	On tap, navigate to the Result Screen.
Screen 2 – Result Screen
	•	Display:
	    •	Original quantity + unit + ingredient.
	    •	Converted quantity with unit (metric -> US).
Features to Implement
	•	At least one meaningful conversion, e.g.:
	    •	Cups -> Milliliters
	    •	Grams -> Ounces
	•	Basic state management (e.g., setState, simple provider, or plain Data Passing).
	•	Unit conversion logic:
	•	Can be custom-coded or via a package like unitates or units_converter
	•	Basic navigation between screens.
	•	Include a widget test for the conversion logic or screen.

