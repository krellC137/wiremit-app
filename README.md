# Wiremit app

A Flutter app with three parts: a dashboard, a flow to add a Wiremit card to Apple Wallet or Google Wallet, and a flow to verify identity with a document and a liveness check. Everything is mocked inside the app. There is no backend.

This README grows as the project does. The reasoning behind each choice is in DECISIONS.md, and every command we ran is in COMMANDS.md.

## Run it

You need Flutter 3.50 or newer and an Android emulator or device.

```powershell
flutter pub get
flutter run
```

## Structure

```
lib/             the app (screens, notifiers, domain, data)
packages/wm_ui/  design tokens and reusable components, as its own package
assets/data/     bundled mock JSON
```
