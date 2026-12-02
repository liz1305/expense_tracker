# Expense Tracker

A simple Flutter app to record income and spending, see your balance, and understand where your money goes.

## Features
- Add, edit and delete transactions (title, amount, category, date)
- Form validation (title required, amount above 0)
- Balance, total income and total expenses
- Data saved on the phone, so it stays after closing the app
- Dashboard with a donut chart and bars by category

## Screenshots
| Home | Add | Dashboard |
|---|---|---|
| ![Home](lib/screenshots/home.jpg) | ![Add](lib/screenshots/add.jpg) | ![Dashboard](lib/screenshots/dashboard.jpg) | ![About](lib/screenshots/about.jpg)

## Built with
- Flutter and Dart
- `setState` for screen updates
- `shared_preferences` for local storage
- `fl_chart` for the donut chart

## Project structure
```
lib/
  models/      Transaction
  screens/     Home, Add, Dashboard
  services/    StorageService (save and load)
  utils/       category icons, colors, dates
  main.dart
```

## How to run
1. Install [Flutter](https://docs.flutter.dev/get-started/install)
2. Clone this repo
3. Run `flutter pub get`
4. Connect an Android phone or start an emulator, then run `flutter run`

## What I'd add next
- Monthly filter and budget limit
- Dark mode

## Author
Morn Sokunlyza