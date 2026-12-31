<div align="center">

<img src="docs/cover.png" alt="আমার দোকান — Smart Shop, Smarter Business" width="100%" />

# 🛒 আমার দোকান — Flutter App

### দোকানের হিসাব এখন একদম সহজ

বাংলাদেশের ছোট দোকানের জন্য হিসাবের অ্যাপ — বিক্রি, বাকির খাতা, পণ্য ও স্টক, সব ফোনে।

[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![Web version](https://img.shields.io/badge/Web-আমার_দোকান-0B6350?style=for-the-badge)](https://amar-dokan-amber.vercel.app)

**Web version:** [amar-dokan-amber.vercel.app](https://amar-dokan-amber.vercel.app) ·
**Web repo:** [pronoy656/Amar-Dokan](https://github.com/pronoy656/Amar-Dokan)

</div>

---

## ✨ Features

- 🧾 **বিক্রি (POS)** — পণ্যে tap করে cart, মোট হিসাব, বিক্রি সম্পন্ন
- 📒 **বাকির খাতা** — ক্রেতা অনুযায়ী বাকি, শেষ কেনাকাটা, মোট পাওনা
- 📦 **পণ্য ও স্টক** — search, স্টক level, কম স্টকের লাল সতর্কতা
- 💳 **ক্রেতার পরিশোধ** — বিকাশ / নগদ / রকেট / ব্যাংক কার্ড, generated invoice
- 📊 **রিপোর্ট** — সপ্তাহের বিক্রির chart, লাভ, top পণ্য, CSV export
- 👥 **কর্মচারী ও Pro** — staff invite, বিলিং ও Pro (৳৪৯৯/মাস), দোকানের সেটিংস
- 🛡️ **Platform Admin** — সব দোকান, Pro বনাম Free, subscription পরিশোধ
- 🔔 **নোটিফিকেশন** — নতুন বাকি, পরিশোধ সফল, reminder

## 👥 Roles & flow

**Splash (3) → আপনি কে? → যার যার পথ**

| Role | Entry | Screens |
|---|---|---|
| 🏪 **দোকানদার (Owner)** | Email + password | Dashboard, পণ্য, বিক্রি (POS), বাকি, আরও — ইনভয়েস, খরচ, রিপোর্ট, কর্মচারী, বিলিং/Pro, সেটিংস |
| 🧑‍🤝‍🧑 **কর্মচারী (Staff)** | Email + password | Dashboard, পণ্য, বিক্রি, বাকি, ইনভয়েস ও খরচ — owner panel / বিলিং / delete নেই |
| 🛡️ **Platform Admin** | Email + password | সারসংক্ষেপ, সব দোকান, পরিশোধ, Pro বনাম Free |
| 🙋 **ক্রেতা (Customer)** | Email → OTP | হোম, দোকানসমূহ, লেনদেন, প্রোফাইল — বাকি দেখা ও পরিশোধ, invoice history, notification |

ক্রেতার bottom navigation: **হোম · দোকানসমূহ · লেনদেন · প্রোফাইল**
(নোটিফিকেশন ওপরের bell থেকে)। দোকানদারের: **হোম · পণ্য · বিক্রি · বাকি · আরও**।

## 📱 Screens

| Screen | What it shows |
|---|---|
| 👋 Splash ×3 | Shop — Manage • Track • Grow · Your Shop — Now in Your Hand · Smarter Shop — Better Business, avatar artworkসহ |
| 👥 Choose role | দুটো বড় card — **দোকানদার** অথবা **ক্রেতা** |
| 🔐 Owner login | Email + password → dashboard |
| 📧 Customer login | Email → ৬ সংখ্যার OTP → নিজের বাকির app |
| 🏠 Customer home | Clean minimal — মোট বাকি, দোকানের simple list, সাম্প্রতিক লেনদেন |
| 🏪 দোকানসমূহ | Avatar card — দোকানের নাম, stall/জায়গা, কী কী কিনেছেন, মোট বাকি |
| 💳 Pay flow | বাকির detail → বিকাশ/নগদ/রকেট/কার্ড → নম্বর ও confirm → success + invoice |
| 🧾 লেনদেন | সব পরিশোধ ও invoice, মোট পরিশোধ |
| 🔔 নোটিফিকেশন | নতুন বাকি, পরিশোধ সফল, reminder |
| 👤 প্রোফাইল | Avatar, তথ্য, লগ আউট |
| 📊 Owner dashboard | আজকের বিক্রি, মোট বাকি, কম স্টক, সপ্তাহের chart |
| ☰ আরও | ইনভয়েস, খরচ, রিপোর্ট, কর্মচারী, বিলিং/Pro, সেটিংস (role অনুযায়ী) |

> UI-first development with mock data — design first, then the API connects
> to the live Amar Dokan backend (PostgreSQL + Prisma, SSLCommerz payments).

## 🎨 Design

- Warm cream background, emerald `#0B6350`, splash-এ purple accent `#6C3CE9`
  — website-এর একই palette
- Hind Siliguri font, Bangla numerals (৳১২,৪৫০)
- Clean minimal customer home — whitespace, simple rows, slim navigation
- Smooth page transitions, animated tab indicator

## 🚀 Run it

**Requirements:** Flutter SDK, Android Studio (emulator) অথবা USB debugging
চালু করা ফোন, VS Code + Flutter extension।

```bash
git clone https://github.com/pronoy656/amar-dokan-app.git
cd amar-dokan-app

# First time only: generate the Android platform folders
flutter create --platforms=android --project-name amar_dokan_app .
git checkout -- lib pubspec.yaml README.md assets

flutter pub get
flutter run
```

Code বদলালে **hot reload** (`r`) — সাথে সাথে screen-এ দেখা যাবে।

## 📦 APK

Debug APK বানাতে:

```bash
flutter build apk --debug
# build/app/outputs/flutter-apk/app-debug.apk
```

ফোনে install করে UI experience দেখা যাবে (mock data)। GitHub Actions
workflow (`build-apk.yml`) push-এ debug APK build করে release-এ publish করে।

## 🗂️ Project structure

```
lib/
  main.dart                  # app root, role tabs, floating nav
  theme/app_theme.dart       # colours, glass cards, Bangla numerals
  data/                      # mock data (API পরে)
  models/                    # shop + role models
  screens/
    onboarding_screen.dart   # splash ×3 (reference design)
    choose_role_screen.dart  # দোকানদার / ক্রেতা
    login_screen.dart        # owner email + password
    customer_flow.dart       # customer email → OTP → home/shops
    customer_pay.dart        # due detail → pay → invoice
    customer_more.dart       # লেনদেন, নোটিফিকেশন, প্রোফাইল
    dashboard_screen.dart    # owner dashboard
    pos_screen.dart          # বিক্রি (POS)
    dues_screen.dart         # বাকির খাতা
    products_screen.dart     # পণ্য ও স্টক
    owner_screens.dart       # খরচ, রিপোর্ট, ইনভয়েস
    manage_screens.dart      # কর্মচারী, বিলিং/Pro, সেটিংস
    admin_screens.dart       # platform admin
  widgets/                   # logo, avatar, customer nav bar
assets/splash/               # splash avatar artwork
docs/cover.png               # README cover banner
```


## 📌 Project Status (December 2026)

- UI for owner, staff, platform admin and customer roles is complete with mock data
- Release APKs are built through GitHub Actions; the app is **not** published on the Play Store yet
- Next step: connect the mobile API to the live [Amar Dokan web backend](https://github.com/pronoy656/Amar-Dokan), then real OTP and session persistence

## 🛣️ Roadmap

- [x] UI সব role-এর — splash, owner, staff, admin, customer
- [x] Customer pay flow with invoice (mock)
- [ ] Mobile API — login token, পণ্য, বিক্রি, বাকি, dashboard
- [ ] আসল OTP (SMS/email), session persistence
- [ ] SSLCommerz live payment
- [ ] Barcode scan, push notification
- [x] Release APK build through GitHub Actions (arm64)
- [ ] Play Store release

---

<div align="center">

**আমার দোকান** — খাতা ছাড়াই দোকান চলছে! 🇧🇩

</div>
