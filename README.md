# Mehngai Tracker | مہنگائی ٹریکر

A Flutter app that shows what is getting cheaper or costlier in Pakistan, at a glance: flour (atta), sugar, milk, eggs, petrol and more, using weekly data from the Pakistan Bureau of Statistics (PBS).

> **Status: design demo and build in progress.** This is a learning project. It is not ready for real users yet. Known issues are tracked in [issue #1](https://github.com/farhanoor123/mehngai_tracker/issues/1).

![Mehngai Tracker UI/UX](docs/mehngai-tracker-uiux.png)

## Features

- Today's rates for everyday items, with the change since last week and last year
- Monthly rashan (grocery) basket total
- Item detail with a year-on-year comparison
- Search, categories and an "all items" list
- Weekly movers (biggest risers and fallers) and fuel prices
- Price alerts, a household budget and a community "add rate" flow (in progress)
- English and Urdu (right-to-left) support
- 18 screens designed

## Tech stack

| Area | Choice |
| --- | --- |
| Framework | Flutter |
| State management | GetX, MVVM |
| REST client | Dio |
| Data | PBS weekly price report, bundled as JSON, with cache and offline fallback |
| Backend (in progress) | Firebase (Auth, Firestore) |
| Fonts | Space Grotesk, Inter, Noto Naskh Arabic (Urdu) |

## About the data

PBS publishes its weekly Sensitive Price Indicator (SPI) report as a PDF, not as an API. The prices in this app are national averages across 17 cities, converted to JSON by hand. The bundled data is for the week ended **17 September 2026**. It is not a live feed and it is not specific to one mohalla.

## Project structure (MVVM)

```
lib/
  app/          routes, bindings, theme, translations
  core/         config, network (Dio), utils, services
  data/         models, repositories, services
  modules/      one folder per screen: view, view model, binding
  shared/       reusable widgets
assets/
  data/         bundled PBS price data
```

Each screen has three files: `*_view.dart` (UI), `*_view_model.dart` (GetX controller with the logic) and `*_binding.dart`.

## Run it

```bash
git clone https://github.com/farhanoor123/mehngai_tracker.git
cd mehngai_tracker
flutter pub get
flutter run
```

Firebase needs its own setup (`flutterfire configure`) before login features work on your machine.

## Roadmap

1. Login and data safety: separate sign-up and sign-in, email verification, Firestore security rules, restricted Firebase keys
2. A real price feed with an expiry and a clear "last updated" label
3. Release setup: signing, package ID, platform support
4. Tests and CI
5. Polish: Terms and Privacy pages, full Urdu translation

## Credits

- Price data: [Pakistan Bureau of Statistics](https://www.pbs.gov.pk)
- UI/UX design and code: Farha Noor, Karachi ([@farhanoor123](https://github.com/farhanoor123))
- Code review and report: Inam Ali Sher
