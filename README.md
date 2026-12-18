# আমার দোকান — Flutter App

Amar Dokan Flutter app: small-shop management for Bangladesh (inventory, POS sales, customer dues, dashboard). UI-first development with mock data; API connection comes after the UI is settled. Web version: https://amar-dokan-amber.vercel.app

## Screens (mock data)

- Login
- Dashboard — today's sales, total due, low-stock alert, weekly chart
- POS — tap products into cart, complete sale
- বাকির খাতা (customer dues)
- পণ্য ও স্টক (products and stock, low-stock flags)

## Run it

First time only, generate the Android platform folders (this repo currently
holds the Dart UI code):

```bash
git clone https://github.com/pronoy656/amar-dokan-app.git
cd amar-dokan-app
flutter create --platforms=android --project-name amar_dokan_app .
git checkout -- lib pubspec.yaml README.md
flutter pub get
flutter run
```

`flutter create` may overwrite `lib/main.dart`, `pubspec.yaml` and this
README, so the `git checkout` line restores the app code afterwards.

Daily run: connect the phone with USB debugging on (or start an emulator),
then `flutter run`. Save a file for hot reload, or press `r` in the
terminal; `R` for hot restart.

## Structure

- `lib/screens/` — one file per screen
- `lib/widgets/` — shared widgets (logo)
- `lib/theme/` — emerald `#0B6350` theme, Hind Siliguri
- `lib/models/`, `lib/data/` — data shapes and mock data
- `lib/services/` — API client (later)
