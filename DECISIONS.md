Decisions
=========

This is a running record of what I will build for the Wiremit app and why. It will grow as the project does, and I will update it in the same commit as the code it describes.


Scope and platform
------------------

I will build for Android and iOS only. This is a phone app, and the wallet and camera features only make sense there.

I will use null safety and strict analysis. Null safety is on by default in current Dart, strict settings catch mistakes early, and CI will run flutter analyze on every push.

I will keep the code simple and efficient, and I will document every command from project creation onward so the README can be followed step by step.


State management: Provider
--------------------------

I will use Provider with ChangeNotifier. It is the simplest option that fits the size of this app. Each notifier will expose a state of loading, data, empty or error, so every screen has all its states designed. Screens will hold no business logic. Notifiers will call repositories.


Architecture
------------

The code will have three layers. Presentation will hold screens and notifiers. Domain will hold models and repository interfaces. Data will hold the mock repositories, the DTOs and the JSON.

The component library will be its own package at packages/wm_ui, linked with a path dependency. The brief asks for this, and it also forces components to depend only on design tokens, never on app code. Features will live in their own folders under lib/features.


Packages
--------

I will use provider, shared_preferences, camera, permission_handler, image_picker, file_picker, local_auth, flutter_secure_storage, cryptography and path_provider.

These are low level primitives only, as the brief allows. There will be no UI kits and no identity or liveness SDKs. I will skip intl and write the money formatter by hand. I will skip google_fonts because Poppins will be bundled with the app. Golden tests will use plain flutter_test.


Fonts
-----

Poppins Regular, Medium and SemiBold will be bundled inside wm_ui. The brief forbids fetching fonts at runtime. Keeping them in the package lets the design tokens own the typography.


Delivery approach
-----------------

I will build the foundation first: scaffold, tokens and theme, then components with a gallery screen. Everything later will read from the tokens, so a wrong value is cheap to fix early and costly later. After that will come the data layer, the dashboard, the wallet flow, the identity flow, polish, tests and the README.

Each significant step will be one commit, and the docs will be updated in the same commit.
