# Architecture — আমার দোকান (Flutter app)

UI-first Flutter app. Screens are grouped by feature (who uses them),
shared UI lives in `lib/widgets/`, and all data is still mock data under
`lib/data/mock/` until the API is wired in. This restructure moved files
only — behaviour, design, and copy are unchanged.

## Folder map

```text
lib/
  main.dart                        App entry + stage flow (welcome → splash →
                                   choose role → login → owner/customer/admin)
  features/
    entry/                         Before login
      welcome_screen.dart          "Welcome to আমার দোকান" letter-by-letter intro
      choose_role_screen.dart      দোকানদার (owner) or ক্রেতা (customer)
      login_screen.dart            Owner/staff/admin email+password,
                                   customer email → OTP
    owner/                         Owner + staff panel
      dashboard_screen.dart        হোম — today's summary, weekly sales
      products_screen.dart         পণ্য — product list, stock, low-stock warning
      pos_screen.dart              বিক্রি (POS) — tap products, cart, complete sale
      dues_screen.dart             বাকি — customer dues (বাকির খাতা)
      more_screen.dart             আরও — menu into the sub-screens below
      manage_screens.dart          Management sub-screens reached from আরও
      owner_screens.dart           Owner sub-screens (invoices, expenses,
                                   reports, staff, billing/Pro, settings)
    customer/                      Customer portal (own dues only)
      customer_flow.dart           হোম / দোকানসমূহ / লেনদেন / notifications shell
      customer_pay.dart            Pay flow — বিকাশ / নগদ / রকেট / card → invoice
      customer_more.dart           প্রোফাইল and remaining customer screens
    admin/
      admin_screens.dart           Platform admin — all shops, Pro vs Free,
                                   subscription payments
  screens/
    onboarding_screen.dart         Splash ×3 — FROZEN, see below
  widgets/
    navigation/
      smooth_nav_bar.dart          Bottom nav: owner/staff/admin slim pill,
                                   customer purple circle icon
      customer_nav_bar.dart        Customer nav built on SmoothNavBar
    illustrations/
      village_scene.dart           Village/shop scene artwork + day greeting
      store_illustration.dart      Store illustration, CustomerAvatar
      shopkeeper_avatar.dart       Shopkeeper avatar artwork
    brand/
      app_logo.dart                App logo mark
  data/
    mock/
      mock_data.dart               Products, dues, weekly sales (owner screens)
      mock_roles_data.dart         Expenses, staff, admin/customer mock shapes
  models/
    roles.dart                     AppRole (owner / staff / admin / customer)
    shop_models.dart               Product, CustomerDue
  theme/
    app_theme.dart                 Colours, fonts, shared theme builders
assets/
  splash/                          Splash artwork — FROZEN, see below
docs/
  ARCHITECTURE.md                  This file
```

`lib/models/` and `lib/theme/` were not moved. `lib/screens/` now holds
only the frozen splash screen; new screens do not go there.

## Where new code goes

| Adding… | Put it in | Notes |
|---|---|---|
| A screen for owner/staff | `lib/features/owner/` | Wire it from `more_screen.dart` (আরও menu) or the owner nav in `lib/main.dart` |
| A customer screen | `lib/features/customer/` | Customer sees only their own dues; keep it inside the customer flow/nav |
| An admin screen | `lib/features/admin/` | Platform-level only, never shop-level data entry |
| A pre-login screen | `lib/features/entry/` | Add its stage to the flow in `lib/main.dart` |
| A reusable widget | `lib/widgets/navigation/`, `illustrations/`, or `brand/` | Pick by kind; create a new subfolder only for a genuinely new kind. A widget used by one screen only stays in that screen's file |
| Mock data | `lib/data/mock/` | `mock_data.dart` for shop data, `mock_roles_data.dart` for role-screen shapes; a new domain can get its own `mock_*.dart` here. Mock data never lives in a screen or widget file |
| Shared / API-backed state (later) | `lib/features/<feature>/state/`, or `lib/state/` if truly app-wide | See "State management" below — not created yet, on purpose |
| A model / role type | `lib/models/` | Plain Dart classes/enums, no Flutter imports |
| Colours, fonts, shared styles | `lib/theme/app_theme.dart` | Screens should not hard-code brand colours |
| API code (later) | `lib/data/api/` (create when wiring the backend) | HTTP clients and response→model mapping live there. Screens keep importing the data layer, never HTTP directly, so swapping a mock import for an API call touches one place. Mock shapes already mirror the web app, so models should not need to change |

Imports are relative. From a feature screen that is two levels deep:

```dart
import '../../data/mock/mock_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/navigation/smooth_nav_bar.dart';
import 'customer_pay.dart'; // same feature folder: plain filename
```

## Mock data

All mock data lives in `lib/data/mock/` — nowhere else:

- `mock_data.dart` — `mockProducts`, `mockDues`, `mockWeeklySales`
  (owner dashboard / products / POS / dues).
- `mock_roles_data.dart` — expenses, staff, invoices, the customer's
  dues across shops, admin shops/payments, customer profile, payment
  history, notifications.

They are `const` lists/objects, imported directly by the screens that
render them. Screens never mutate the mock lists themselves; the one
place that needs mutable data (the customer app, below) copies them
first. When the API connects, these files are the checklist of shapes
the API has to return — the types already live in `lib/models/` or next
to the mock data and mirror the web app.

## State management

There is no state-management package today (nothing in `pubspec.yaml`
beyond Flutter, `google_fonts`, and `intl`), no global mutable state,
and no `InheritedWidget`/`ValueNotifier`/`ChangeNotifier` anywhere.
State is plain `setState`, owned by the nearest common ancestor, with
data passed down as constructor arguments and changes passed back up as
callbacks. Current inventory:

| State | Owner | How it is shared |
|---|---|---|
| App stage, owner/admin tab index, role | `_RootState` in `lib/main.dart` | Screens get `onDone` / `onLogin` / `onExit` / `onLogout` / `onRoleChange` callbacks |
| Customer email → OTP → app step | `CustomerFlow` (`features/customer/customer_flow.dart`) | Internal `_step`; only `onExit` leaves the flow |
| Customer dues, payment history, notifications, tab | `_CustomerAppState` in `customer_flow.dart` | Mutable copies seeded with `List.of(mockMyDues)` etc. Tabs receive the lists; the pay flow receives an `onPaid` callback, and `_onPaid` updates dues + history + notifications in one `setState`, so home, লেনদেন, and notifications always agree. `onNavTab` is passed down to pushed screens so their bottom nav can switch tabs |
| Pay-in-progress flag, amount/number fields | `PayConfirmScreen` (`customer_pay.dart`) | Local only; on success it builds a `PaymentRecord` and calls `onPaid` — it never touches the dues list itself |
| POS cart | `PosScreen` (`features/owner/pos_screen.dart`) | Local `Map<String, int>` of product id → quantity, seeded like the design mockup. Total and item count are derived getters folding over `mockProducts`. Nothing outside POS sees the cart, and it resets when the screen is recreated |
| Product search query | `ProductsScreen` | Local `_query`, filters `mockProducts` in build |
| Password visibility, welcome animation/timer, nav pressed/previous-tab, splash page | `LoginScreen`, `WelcomeScreen`, `SmoothNavBar`/`SmoothTabStack`, `OnboardingScreen` | Ephemeral UI state, local to each widget |

Everything else (dashboard, dues, আরও, manage/owner sub-screens, admin,
customer profile) is stateless and renders mock data directly.

### When the API connects

Do not add a state folder or package before then — the convention to
follow at that point:

- Feature-owned state goes in `lib/features/<feature>/state/`
  (e.g. `features/owner/state/` for the cart and product/stock state,
  `features/customer/state/` for dues/history/notifications). Only
  genuinely app-wide state — signed-in session/role, selected shop —
  goes in a top-level `lib/state/`.
- A state class owns loading / error / data for its feature and calls
  `lib/data/api/`; screens listen to it and render. The customer
  `_onPaid` update and the POS cart are the first two candidates to
  lift out of their screens, because both already behave like shared
  state with derived totals.
- Ephemeral UI state stays in the widget with `setState` even after
  the API lands: tab index, search query, password visibility, pressed
  states, animations. It does not belong in a state class.
- Pick the mechanism (plain `ValueNotifier`/`ChangeNotifier`, Provider,
  Riverpod, …) when the first API screen is built, based on what that
  screen actually needs — not in advance.

No state code was extracted during this restructure: the cart and the
customer pay update are woven into their screens' build/navigation
code, so moving them would have been a rewrite, not a verbatim move,
and behaviour had to stay identical.

## Splash is frozen

Do not move, recolour, or redesign the splash:

- `lib/screens/onboarding_screen.dart` stays exactly where it is, even
  though every other screen moved into `lib/features/`. It is the one
  intentional exception to the feature layout.
- `assets/splash/` artwork stays as-is.
- The design is the reference design: solid cream background (`#F7EFE3`),
  black headings, purple button/dots. The gradient background and purple
  nav belong to the inner screens only.
- `welcome_screen.dart` (in `features/entry/`) is the separate
  letter-by-letter welcome shown before the splash — it is not part of
  the frozen splash screens.

## Assets map

| Asset | Used by |
|---|---|
| `assets/splash/shop_splash_avatar_1.png` | Splash 1 — Shop, Manage · Track · Grow (`onboarding_screen.dart`) |
| `assets/splash/shop_splash_avatar_2.png` | Splash 2 — Your Shop, Now in Your Hand |
| `assets/splash/shop_splash_avatar_3.png` | Splash 3 — Smarter Shop, Better Business |
| `assets/splash/splash-1.png` … `splash-3.png` | In `assets/splash/` but not referenced from `lib/` right now — do not delete or move without checking first |
| `docs/cover.png` | README cover image path |

`pubspec.yaml` declares `assets/splash/` as the asset bundle directory,
so new splash files would be picked up automatically — but the splash is
frozen, so nothing should be added there. Any future non-splash asset
needs its own folder plus a `pubspec.yaml` entry.
