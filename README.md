# LifeMatch

Find a home that fits your life. LifeMatch gives every home a match score from
your budget, commute, public transport, gym and shops.

One Flutter project with two designs:

- **Phone:** start, home, lifestyle form, matches, home details, photos, booking, bookings and compare
- **PC website** (screen 1100 or wider): Home, Homes, Services, About, Contact, details and saved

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
- `lib/app_colors.dart`: all colours
- `lib/pages/`: one file for each page (PC pages start with `web_`)
- `lib/widgets/`: parts used by more than one page

The homes, prices and scores are sample data. Nothing is saved after the app
closes, and no real payment or message is sent.

Fonts: Poppins, Syne and Marcellus (SIL Open Font License, see `assets/fonts/`).
