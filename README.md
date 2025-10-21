# Shopsy - Flutter Mini E-Commerce App

Shopsy is a minimalistic Flutter-based shopping app prototype that demonstrates product listing, cart management, and simple purchase simulation. The app uses local JSON data and Hive for state persistence, making it ideal for testing offline-first shopping flows.


<div style="display: flex; gap:40px; justify-content: center;">

<img src="https://drive.google.com/uc?export=view&id=1myK2pdHE2sNluN4yOlkhJUN2rfKWaef_"  width="200"/>

<img src="https://drive.google.com/uc?export=view&id=1Dq0_l2qLUh2hzvuNZ2XjytfJY7_RjEau"  width="200"/>

<img src="https://drive.google.com/uc?export=view&id=1dg3gAXN3ZGlaSK1wvcvCffqI52p11M3B"  width="200"/>

</div>

---

## Features

- **Product Listing**  
  - Displays a list of shoes fetched from a local JSON file.
  - Shows product name, image, price, and brand.
  - Minimalistic card design with gradient backgrounds and rounded corners.

- **Add to Cart**  
  - Users can add products to the cart using a floating action button (FAB) style icon.
  - Already added products show a check icon.
  - Loading indicators are shown when adding products.

- **Cart Management**  
  - View all products added to the cart.
  - Remove individual products from the cart with swipe gestures.
  - Clear entire cart during checkout simulation.

- **Offline Persistence**  
  - Cart state is persisted locally using Hive.
  - Products added to the cart remain saved even after app restart.

- **Checkout Simulation**  
  - Simulates a purchase by clearing the cart.
  - Shows a success alert dialog with a checkmark and confirmation message.

---

## Screens

1. **Home Screen**
   - Lists all available products.
   - Allows users to add products to the cart.
   - Uses `BlocConsumer` for cart state updates.

2. **Cart Screen**
   - Lists all products in the cart.
   - Allows removal of individual items or clearing the cart entirely.
   - Displays total price of products in the cart.
   - Checkout simulation clears the cart and shows a success dialog.

---

## Technologies & Packages

- **Flutter**: UI development  
- **Hive**: Local data storage for cart persistence  
- **Flutter Bloc**: State management (Product and Cart Cubits)  
- **Dart JSON**: Local product data parsing  
- **Material Design**: Minimalistic UI components

---

## Project Structure

```
lib/
├── constants/
│   └── paths.dart  
│   └── shoe_products.json  # Mock JSON data for products  
├── modules/
│   └── home/
│       ├── cubits/
│       │   ├── cart_cubit/
│       │   │   ├── cart_cubit.dart
│       │   │   └── cart_states.dart
│       │   └── product_cubit/
│       │       ├── product_cubit.dart
│       │       └── product_states.dart
│       ├── data/
│       │   ├── models/
│       │   │   └── shoe_product_model.dart
│       │   └── repository/
│       │       └── home_repository.dart
│       └── presentation/
│           ├── home_screen.dart
│           └── cart_screen.dart
├── services/
│   └── hive_local_service.dart
└── main.dart
```

---

## Setup & Installation

1. **Clone the repository**

```bash
git clone <repository_url>
cd <project_directory>
```

2. **Install dependencies**
```
flutter pub get
```

3. **Run the app**
```
flutter run

```


## Usage

- Launch the app to view the list of products.

- Tap the Add to Cart button to add a product.

- Navigate to the cart screen to see all added items.

- Swipe a product card to remove an item or tap Checkout to clear the cart.

- Cart state persists across app restarts.


## Notes

- All data is loaded from shoe_products.json (no external API required).

- Cart state is persisted locally using Hive.

- Checkout is only a simulation and does not involve actual payment integration.

### .APK File
To install the app on an Android device, you can download the .apk file:

[Download APK](https://drive.google.com/file/d/1LPQ6W6-hP7zRGBusSBf2PtmOEJCYIyRC/view?usp=sharing)


## Licence
This project is for assignment purpose only and is a assignment for Pocket FM.