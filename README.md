<div align="center">

# 🛒 আমার দোকান — Flutter App

### দোকানের হিসাব এখন একদম সহজ

বাংলাদেশের ছোট দোকানের জন্য হিসাবের অ্যাপ — বিক্রি, বাকির খাতা, পণ্য ও স্টক, সব ফোনে।

[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![Web version](https://img.shields.io/badge/Web-আমার_দোকান-0B6350?style=for-the-badge)](https://amar-dokan-amber.vercel.app)

**Web version:** [amar-dokan-amber.vercel.app](https://amar-dokan-amber.vercel.app)

</div>

---

## 📱 Screens

UI-first development with mock data — the design is settled first, then the
API is connected to the live Amar Dokan backend.

| Screen | What it shows |
|---|---|
| 👋 Onboarding | 3 welcome pages — স্বাগতম, বাকির খাতা, dashboard ও report; page dots, next / skip |
| 👥 Choose role | After splash: two big cards — **দোকানদার** or **ক্রেতা** |
| 🔐 Owner login | দোকানদার: email + password → dashboard |
| 📱 Customer app | ক্রেতা: email → OTP → home with avatar header; tabs **হোম · বাকি · ইতিহাস · নোটিফিকেশন · প্রোফাইল** |
| 💳 Customer pay | Due detail → বিকাশ/নগদ/রকেট/কার্ড → number & confirm → success with generated invoice |
| 🧾 Customer history | Every payment with its invoice; notifications for new dues and payments; profile with logout |
| 🏠 Dashboard | আজকের বিক্রি, মোট বাকি, কম স্টক, সপ্তাহের বিক্রির chart, সাম্প্রতিক বাকি |
| 🧾 বিক্রি (POS) | Tap a product to add it to the cart, cart summary, complete sale |
| 📒 বাকির খাতা | Customer dues with phone, last purchase and total due |
| 📦 পণ্য ও স্টক | Product search, stock levels, low-stock warnings in red |
| ☰ আরও (Owner) | Invoices, expenses, reports, staff invite, billing/Pro, shop settings, logout |
| ☰ আরও (Staff) | Invoices and expenses only — no owner panel, billing or delete |
| 🛡️ Platform Admin | All shops, totals, Pro vs Free, subscription payments |

Flow: **Splash (3) → Choose role (দোকানদার / ক্রেতা) → separate paths.**
দোকানদার signs in with email + password and lands on the dashboard;
ক্রেতা enters email, gets an OTP code, and lands in their own app: avatar header, store cards with demo storefront images, dues per shop, pay flow with invoice, history, notifications and profile/logout. A demo role switch in আরও previews every role's UI.

Bottom navigation: **হোম · পণ্য · বিক্রি · বাকি · আরও**

## ✨ Design

- Emerald `#0B6350` on warm cream, pastel yellow / lavender / lime cards —
  the same palette as the website
- Hind Siliguri font, Bangla numerals (৳১২,৪৫০)
- Logo: shop awning over an open khata with a tick badge, drawn in code
  (`lib/widgets/app_logo.dart`)

## 🚀 Run it

**Requirements:** Flutter SDK, Android Studio (emulator) or a phone with
USB debugging on, VS Code with the Flutter extension.

First time only — this repo holds the Dart UI code, so generate the Android
platform folders once:

```bash
git clone https://github.com/pronoy656/amar-dokan-app.git
cd amar-dokan-app
flutter create --platforms=android --project-name amar_dokan_app .
git checkout -- lib pubspec.yaml README.md
flutter pub get
flutter run
```

> ⚠️ `flutter create` may overwrite `lib/main.dart`, `pubspec.yaml` and this
> README — the `git checkout` line restores the app code afterwards.

**Daily run:** connect the phone (or start an emulator), then `flutter run`.
Save a file for hot reload, or press `r` in the terminal; `R` for hot restart.

## 🗂️ Structure

```
lib/
├── main.dart                  # App root, onboarding → choose role → login / OTP → tabs
├── theme/
│   └── app_theme.dart         # Emerald theme, Bangla numerals, ScreenHeader
├── screens/
│   ├── onboarding_screen.dart # 3 welcome pages, dots, next/skip
│   ├── choose_role_screen.dart
│   ├── login_screen.dart
│   ├── dashboard_screen.dart
│   ├── pos_screen.dart
│   ├── dues_screen.dart       # বাকির খাতা
│   ├── products_screen.dart   # পণ্য ও স্টক
│   ├── customer_flow.dart     # Email → OTP → customer home + bottom nav
│   ├── customer_pay.dart      # Due detail → pay method → confirm → invoice
│   ├── customer_more.dart     # History, notifications, profile/logout
│   ├── owner_screens.dart     # Expenses, reports, invoices
│   ├── manage_screens.dart    # Staff, billing/Pro, settings
│   ├── admin_screens.dart     # Platform admin
│   └── more_screen.dart       # আরও, role-aware + demo role switch
├── widgets/
│   ├── app_logo.dart          # Logo drawn with CustomPaint
│   ├── shopkeeper_avatar.dart # Shopkeeper mascot poses
│   └── store_illustration.dart # Demo storefront + customer avatar
├── models/
│   ├── shop_models.dart       # Product, CustomerDue
│   └── roles.dart             # Owner / staff / admin / customer
└── data/
    ├── mock_data.dart         # Mock data until the API is connected
    └── mock_roles_data.dart   # Expenses, staff, admin, customer dues
```

## 🛣️ Roadmap

- [x] UI screens with mock data — all role flows (owner, staff, admin, customer)
- [ ] API layer on the web backend — token login, dashboard, products, sales, dues
- [ ] Connect the app to the API (replace mock data)
- [ ] Barcode scanning in POS
- [ ] Invoice print / PDF, due reminders, push notifications
- [ ] Play Store release

---

<div align="center">

Made for the shopkeepers of Bangladesh 🇧🇩

</div>
