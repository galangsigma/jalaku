# JalaKU

A Flutter app that connects fishers directly with buyers of fresh fish,
cutting out the middlemen between the harbour and the kitchen. The app has two
roles that share one login screen: **Nelayan** (fisher) and **Konsumen**
(buyer).

<p>
  <img src="docs/screenshots/auth.png" alt="Login screen with role selection" width="24%">
  <img src="docs/screenshots/fisher.png" alt="Fisher dashboard" width="24%">
  <img src="docs/screenshots/consumer.png" alt="Buyer marketplace" width="24%">
  <img src="docs/screenshots/detail.png" alt="Product detail" width="24%">
</p>

## Features

### Fisher

- **Dashboard** with monthly income, today's orders, recent activity and a
  weather warning card.
- **Sea status toggle** (*Di Darat* / *Sedang Melaut*) so buyers know when
  the fisher is out at sea.
- **Upload catch** form: photo, fish name, type, price per kg and stock.
- **Safety screen** with a weather alert and a press-and-hold **SOS** button
  that shows the emergency contact and last known location.
- Profile page.

### Buyer

- **Marketplace** feed of today's catch with sort, category and location
  filters.
- **Product detail** with description, the fisher's profile, sea status and
  estimated arrival time.
- **Orders** screen with active and past orders.
- Profile page.

<p>
  <img src="docs/screenshots/safety.png" alt="Safety screen with SOS button" width="24%">
  <img src="docs/screenshots/upload.png" alt="Upload catch form" width="24%">
  <img src="docs/screenshots/cprofile.png" alt="Buyer profile" width="24%">
</p>

## Project status

This is a **front-end prototype**. All screens and flows are built, but the
data is hard-coded sample data and there is no backend yet:

- Login does not check credentials; it opens the dashboard for the selected
  role.
- Products, orders, income and weather warnings are sample values.
- The SOS button is a simulation and does not send anything.
- Product photos are loaded from remote URLs, so the app needs an internet
  connection to show them.

## Tech stack

- Flutter (Dart 3.9+), Material
- `google_fonts` (Work Sans), `intl`, `provider`

## Running

```bash
flutter pub get
flutter run
```

Run the tests with `flutter test`.

## Project structure

```
lib/
  main.dart                 App entry point and routes
  screens/auth/             Login and sign-up with role selection
  screens/fisher/           Dashboard, upload catch, safety/SOS
  screens/consumer/         Marketplace, product detail, orders, profile
test/widget_test.dart       Smoke test: app starts on the auth screen
```
