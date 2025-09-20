# Flutter Shopping App

## Project Overview
This is a fully functional shopping app built with Flutter and Dart.  
It simulates a real shopping experience with user authentication, product display, cart interactions, and supports Arabic localization.  
The app guides users through Welcome Screen, Sign Up / Sign In, Home Screen with products grid, Hot Offers, and Add to Cart functionality.

---

## Features

### Welcome Screen
- AppBar with title
- Two images (1 local + 1 online)
- Sign Up and Sign In buttons
- Custom font: Suwannaphum-Regular
- Centered layout with spacing

### Sign Up / Sign In
- Full Name: First letter uppercase
- Email: Must include "@"
- Password: At least 6 characters
- Confirm Password: Must match password
- Dialogs on successful submission:
  - "Account created successfully"
  - "Account sign-in successfully"
- Navigation to Home Screen after successful action

### Shopping Home Screen
- AppBar titled “Our Products” with language toggle button
- PageView showing featured product images
- Responsive GridView showing products (2 per row)
  - Each product has image, title, and Add to Cart button
  - SnackBar: "Item added to the cart"
- Hot Offers section: ListView.builder with 5 items
  - Each offer has an image and description
- Supports English and Arabic languages

---

## Setup Instructions

1. Clone the repository:
```bash
git clone https://github.com/BosyMedhat/Shopping_App_Flutter.git

2.Navigate to the project folder:
cd flutter_shopping_app

3.Get dependencies:
flutter pub get

4.Run the app:
flutter run

----

## Code Structure :

lib/
├─ main.dart
├─ app.dart
├─ screens/
│   ├─ welcome_screen.dart
│   ├─ sign_up_screen.dart
│   ├─ sign_in_screen.dart
│   └─ home_screen.dart
├─ widgets/
│   ├─ product_card.dart
│   └─ offer_item.dart
├─ models/
│   └─ product.dart
assets/
├─ images/
├─ translations/
├─ screenshots/
├─ fonts/
pubspec.yaml


Each widget/class is in a separate file
No unused or duplicated code
Clear variable/function/class names
Formatted and clean codebase

-----
## Dependencies :
flutter
easy_localization for Arabic/English support

----
## Screenshots
![Welcome Screen](assets/screenshots/welcome_screen.png)
![Welcome Screen - Arabic](assets/screenshots/welcome_screen.png(ar).png)
![Sign In Screen 1](assets/screenshots/signin_screen(1).png)
![Sign In Screen 2](assets/screenshots/signin_screen(2).png)
![Sign Up Screen 1](assets/screenshots/signup_screen(1).png)
![Sign Up Screen 2](assets/screenshots/signup_screen(2).png)
![Home Screen 1 - English](assets/screenshots/home_screen(1-en).png)
![Home Screen 2 - English](assets/screenshots/home_screen(2-en).png)
![Home Screen 3 - English](assets/screenshots/home_screen(3-en).png)
![Home Screen 4 - Arabic](assets/screenshots/home_screen(4-ar).png)
![Home Screen 5 - Arabic](assets/screenshots/home_screen(5-ar).png)
![Add To Cart](assets/screenshots/addToCart.png)
