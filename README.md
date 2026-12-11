Wiremit app
===========

This is a Flutter app with three parts: a dashboard, a flow to add a Wiremit card to Apple Wallet or Google Wallet, and a flow to verify identity with a document and a liveness check. Everything will be mocked inside the app, and there will be no backend.

This README will grow as the project does. The reasoning behind each choice is in DECISIONS.md, and every command I ran is in COMMANDS.md.


Running it
----------

I will need Flutter 3.50 or newer and an Android emulator or device.

```powershell
flutter pub get
flutter run
```


Structure
---------

The app code will live in lib. The design tokens and reusable components will live in their own package, packages/wm_ui. The bundled mock JSON will live in assets/data.

```
lib/             the app (screens, notifiers, domain, data)
packages/wm_ui/  design tokens and reusable components, as its own package
assets/data/     bundled mock JSON
```
