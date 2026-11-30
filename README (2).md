<div align="center">

<img src="docs/logo.png" width="110" alt="Mehngai Tracker logo">

# Mehngai Tracker
### مہنگائی ٹریکر

**Pakistan ke rozmarra ke rate, ek nazar mein.**
See what is getting cheaper or costlier in Pakistan: atta, chini, doodh, anda, petrol and more.

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![GetX](https://img.shields.io/badge/GetX-MVVM-8A2BE2?style=for-the-badge)
![Firebase](https://img.shields.io/badge/Firebase-in_progress-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)
![Status](https://img.shields.io/badge/status-design_demo_%2F_in_progress-F4A62A?style=for-the-badge)

<img src="docs/banner.png" alt="Mehngai Tracker UI/UX" width="100%">

</div>

---

## Why this app?

Every month the grocery bill goes up and nobody knows by how much. Mehngai Tracker turns the official weekly price report from the **Pakistan Bureau of Statistics (PBS)** into something you can read in five seconds: today's rate, the change since last week, and the change since last year.

> **Status:** a learning project. The design is complete (18 screens) and the app is being built screen by screen. It is **not ready for real users yet**. Known issues are tracked in [issue #1](https://github.com/farhanoor123/mehngai_tracker/issues/1).

## Screens

<div align="center">
<table>
<tr>
<td align="center"><img src="docs/screens/01-welcome.png" width="180"><br><b>Welcome</b></td>
<td align="center"><img src="docs/screens/02-home.png" width="180"><br><b>Home</b></td>
<td align="center"><img src="docs/screens/03-search.png" width="180"><br><b>Search</b></td>
<td align="center"><img src="docs/screens/04-detail.png" width="180"><br><b>Detail</b></td>
</tr>
<tr>
<td align="center"><img src="docs/screens/05-compare.png" width="180"><br><b>Compare</b></td>
<td align="center"><img src="docs/screens/06-alerts.png" width="180"><br><b>Alerts</b></td>
<td align="center"><img src="docs/screens/07-rashan.png" width="180"><br><b>Rashan budget</b></td>
<td align="center"><img src="docs/screens/08-fuel.png" width="180"><br><b>Fuel</b></td>
</tr>
</table>
</div>

<sub>These are the UI/UX designs. The running app follows them screen by screen.</sub>

## Features

| | Feature | What it does |
|---|---|---|
| 🛒 | **Today's rates** | Atta, chini, doodh, anda, pyaz and more, with weekly and yearly change |
| 🧺 | **Rashan basket** | Your monthly grocery total and how it moved |
| 📈 | **Item detail** | Price history and a year-on-year comparison |
| 🔎 | **Search and categories** | Find any item fast |
| 🏆 | **Weekly movers** | The biggest risers and fallers |
| ⛽ | **Fuel** | Petrol, diesel and LPG |
| 🔔 | **Alerts** | Get told when a price crosses your target |
| 🌐 | **English + اردو** | Full right-to-left support |

## Tech stack

| Area | Choice |
|---|---|
| Framework | Flutter and Dart |
| Architecture | MVVM with GetX (views, view models, bindings, named routes) |
| Networking | Dio, with cache and offline fallback |
| Data | PBS weekly price report, bundled as JSON |
| Backend (in progress) | Firebase Auth and Firestore |
| Fonts | Space Grotesk, Inter, Noto Naskh Arabic |

## About the data

PBS publishes its weekly Sensitive Price Indicator (SPI) report as a **PDF, not an API**. The prices here are national averages across 17 cities, turned into JSON. The bundled data is for the week ended **17 September 2026**. It is not a live feed, and it is not specific to one mohalla.

## Project structure

```text
lib/
├── app/          routes, bindings, theme, translations
├── core/         config, network (Dio), utils, services
├── data/         models, repositories, services
├── modules/      one folder per screen: view, view model, binding
└── shared/       reusable widgets
assets/
└── data/         bundled PBS price data
```

## Getting started

```bash
git clone https://github.com/farhanoor123/mehngai_tracker.git
cd mehngai_tracker
flutter pub get
flutter run
```

Login features need your own Firebase project (`flutterfire configure`).

## Roadmap

- [x] UI/UX design, 18 screens
- [x] REST data layer with cache and bundled fallback
- [x] English and Urdu (RTL) support
- [ ] Login and data safety: email verification, Firestore rules, restricted keys
- [ ] Real price feed with a "last updated" label
- [ ] Add Rate saved through a checked write
- [ ] Release setup: signing and package ID
- [ ] Tests and CI

## Credits

- Price data: [Pakistan Bureau of Statistics](https://www.pbs.gov.pk)
- Design and code: **Farha Noor**, Karachi ([@farhanoor123](https://github.com/farhanoor123))
- Code review: Inam Ali Sher

<div align="center"><sub>Made with Flutter in Karachi 🇵🇰</sub></div>
