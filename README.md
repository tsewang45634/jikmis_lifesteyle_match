# LifeMatch

Find a home that fits your life. LifeMatch gives every home a match score from
your budget, commute, public transport, gym and shops.

One Flutter project with two designs:

- **Phone:** start, home, lifestyle form, matches, home details, photos, booking, bookings, compare and manage
- **PC website** (screen 1100 or wider): Home, Homes, Services, About, Contact, details, saved and manage

## What it does

- **Match score:** budget, commute, bus stop, shops, gym, parking and trust. The user chooses how important each one is.
- **Limits first:** homes over the maximum budget, booked, closed or being repaired are not in the matches, and the app says why.
- **Honest data:** every fact is verified, estimated or unknown. Unknown gets the middle score, 50.
- **Compare:** any two homes, money and travel hours, and the score if the user changes from college to a job.
- **Visit and book:** ask for a visit, book, see the receipt, cancel and write a review.
- **Manage:** the owner changes rent and answers visits, staff check guests in and out, admin verifies homes and sees a report.

A home's status goes: Available, Booked, Staying, Cleaning, then Available again.

## Run it

```bash
flutter pub get
flutter run              # phone
flutter run -d chrome    # PC website
```

## Where things are

- `lib/main.dart`, `lib/app.dart`: start of the app
- `lib/property.dart`: the Property class
- `lib/my_data.dart`: sample homes and the user's choices
- `lib/match_score.dart`: how the match % is calculated
- `lib/booking_actions.dart`: booking, payment, check-in and check-out
- `lib/app_colors.dart`: all colours
- `lib/pages/`: one file for each page (PC pages start with `web_`)
- `lib/widgets/`: parts used by more than one page

The homes, prices and scores are sample data. Nothing is saved after the app
closes, and no real payment or message is sent. There is no login: the owner,
staff and admin buttons are open to everyone in this demo.

Fonts: Poppins, Syne and Marcellus (SIL Open Font License, see `assets/fonts/`).
