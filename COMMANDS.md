Commands log
============

This is every command I run, in order, with what it does. I run them from the project root unless I say otherwise. The project root is the folder that contains pubspec.yaml.

I started with Flutter 3.50.2 on the stable channel, using PowerShell on Windows 11.


Step 1: Scaffold
----------------

1.1 I create the app for Android and iOS only. The dot at the end means create it in the current folder.

```powershell
flutter create --platforms=android,ios --org com.wiremit --project-name wiremit_app .
```

1.2 I create the component package. It will hold tokens, theme and components.

```powershell
flutter create --template=package packages/wm_ui
```

1.3 I link the package to the app.

```powershell
flutter pub add wm_ui --path packages/wm_ui
```

1.4 I add the app dependencies. The reasons are in DECISIONS.md.

```powershell
flutter pub add provider shared_preferences camera permission_handler image_picker file_picker local_auth flutter_secure_storage cryptography path_provider
```

1.5 I download the Poppins font into the package. Each file should be around 150 KB. A size of a few KB means an error page was saved, so I run it again.

```powershell
New-Item -ItemType Directory -Force packages/wm_ui/assets/fonts
$base = "https://github.com/google/fonts/raw/main/ofl/poppins"
foreach ($f in "Poppins-Regular.ttf","Poppins-Medium.ttf","Poppins-SemiBold.ttf") {
  Invoke-WebRequest "$base/$f" -OutFile "packages/wm_ui/assets/fonts/$f"
}
Get-ChildItem packages/wm_ui/assets/fonts | Select-Object Name, Length
```

Then I register the fonts in packages/wm_ui/pubspec.yaml under the flutter section.

```yaml
flutter:
  fonts:
    - family: Poppins
      fonts:
        - asset: assets/fonts/Poppins-Regular.ttf
          weight: 400
        - asset: assets/fonts/Poppins-Medium.ttf
          weight: 500
        - asset: assets/fonts/Poppins-SemiBold.ttf
          weight: 600
```

1.6 I create the mock data folder.

```powershell
New-Item -ItemType Directory -Force assets/data
New-Item -ItemType File assets/data/dashboard.json
```

Then I register it in the app pubspec.yaml under the flutter section.

```yaml
  assets:
    - assets/data/
```

1.7 I create the folder skeleton.

```powershell
$dirs = "lib/core","lib/domain","lib/data","lib/settings","lib/features/dashboard","lib/features/card","lib/features/wallet","lib/features/identity","lib/features/activity","lib/features/gallery","test",".github/workflows"
$dirs | ForEach-Object { New-Item -ItemType Directory -Force $_ }
```

1.8 I replace analysis_options.yaml with strict settings.

```yaml
include: package:flutter_lints/flutter.yaml

analyzer:
  exclude:
    - build/**
    - android/**
    - ios/**
  language:
    strict-casts: true
    strict-inference: true
    strict-raw-types: true

linter:
  rules:
    avoid_print: true
    prefer_const_constructors: true
```

1.9 I create .github/workflows/ci.yml.

```yaml
name: ci
on: [push, pull_request]
jobs:
  check:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
        with:
          channel: stable
      - run: flutter pub get
      - run: flutter analyze
      - run: flutter test
      - run: cd packages/wm_ui && flutter pub get && flutter analyze && flutter test
```

1.10 I check that everything resolves and analyzes cleanly.

```powershell
flutter pub get
flutter analyze
```


Troubleshooting: NDK not found on the first run
-----------------------------------------------

The error says Android sdkmanager did not install NDK 28.2.13676358. Gradle tried to install it automatically and the deprecated sdkmanager route failed. I install it by hand, either in Android Studio (SDK Tools, then NDK Side by side, version 28.2.13676358) or with this command.

```powershell
& "C:\Android\sdk\cmdline-tools\latest\bin\sdkmanager.bat" --sdk_root="C:\Android\sdk" "ndk;28.2.13676358"
```

Then I run flutter run again.


Git and GitHub
--------------

I set up git once on the machine, then start the repo and make each commit by hand.

```powershell
git config --global user.name "Your Name"
git config --global user.email "your-email@example.com"
git config --global init.defaultBranch main
git init -b main
```

Each step ends with a commit. I read the list from git status before committing.

```powershell
git add .
git status
git commit -m "type: short message"
git push
```

The first time, after creating an empty public repo on GitHub, I connect it and push.

```powershell
git remote add origin https://github.com/krellC137/wiremit-app.git
git push -u origin main
```


Step 2: Tokens and theme
------------------------

2.1 I add material_ui to the package. In Flutter 3.50 the old material import is deprecated, so wm_ui needs this.

```powershell
cd packages/wm_ui
flutter pub add material_ui
```

2.2 I create the token files inside packages/wm_ui.

```
lib/src/tokens/colors.dart
lib/src/tokens/layout.dart
lib/src/tokens/typography.dart
lib/src/tokens/theme.dart
lib/wm_ui.dart
tool/contrast.dart
```

2.3 I delete the template test, because it refers to a Calculator that does not exist.

```powershell
Remove-Item test/wm_ui_test.dart
```

2.4 I run the contrast check. It prints PASS or FAIL for every text and background pair in both themes.

```powershell
dart run tool/contrast.dart
```

2.5 I analyze the package.

```powershell
flutter analyze
```


Step 3: Connect the theme
-------------------------

3.1 I replace main.dart so it only starts the app, and I add app.dart and a temporary gallery screen.

```
lib/main.dart
lib/app.dart
lib/features/gallery/gallery_screen.dart
```

3.2 I check that the test folder is empty. The default counter test refers to MyApp, which no longer exists, so I delete it if it is there.

```powershell
Get-ChildItem test
```

3.3 I analyze and run the app. I check that Poppins renders, that the button is a 52 pixel pill, and that the colours flip when the emulator switches to dark mode.

```powershell
flutter analyze
flutter run
```


Step 3, piece 2: Buttons
------------------------

3.4 I create the button component in the package, export it from wm_ui.dart, and add every kind and state to the gallery.

```
packages/wm_ui/lib/src/components/wm_button.dart
```

3.5 I analyze and run, then check each state in light and dark. I press and hold the primary button to see it darken, and I force dark mode with adb.

```powershell
flutter analyze
flutter run
```


Step 3, piece 3: Status chip and amount display
-----------------------------------------------

3.6 I create the two components in the package, export them from wm_ui.dart, and add them to the gallery.

```
packages/wm_ui/lib/src/components/wm_status_chip.dart
packages/wm_ui/lib/src/components/wm_amount_display.dart
```

3.7 I analyze and run, then check all five chips and both amount states in light and dark.

```powershell
flutter analyze
flutter run
```


Step 3, piece 4: List row and card tile
---------------------------------------

3.8 I add two colour tokens for the card thumbnail, and add them to the contrast script.

```
packages/wm_ui/lib/src/tokens/colors.dart
packages/wm_ui/tool/contrast.dart
```

3.9 I create the list row with its avatar, and the card tile. I export both from wm_ui.dart and add them to the gallery.

```
packages/wm_ui/lib/src/components/wm_list_row.dart
packages/wm_ui/lib/src/components/wm_card_tile.dart
```

3.10 I run the contrast check, which now prints 26 passes, then analyze and run the app.

```powershell
cd packages/wm_ui
dart run tool/contrast.dart
cd ../..
flutter analyze
flutter run
```


Step 3, piece 5: Segmented control and step indicator
-----------------------------------------------------

3.11 I create the segmented control and the step indicator. I export both from wm_ui.dart and add a section for each to the gallery, with a small stateful demo so the segments can be tapped.

```
packages/wm_ui/lib/src/components/wm_segmented_control.dart
packages/wm_ui/lib/src/components/wm_step_indicator.dart
```

3.12 I run analyze and the app, then check both components in light and dark.

```powershell
flutter analyze
flutter run
```


Step 3, piece 6: Code input
---------------------------

3.13 I create the code input, export it from wm_ui.dart, and add a section to the gallery with a small demo that treats 000000 as a wrong code.

```
packages/wm_ui/lib/src/components/wm_code_input.dart
```

3.14 I run analyze and the app, type digits, enter 000000, and check light and dark.

```powershell
flutter analyze
flutter run
```


Step 3, piece 7: Camera frame
-----------------------------

3.15 I create the camera frame, export it from wm_ui.dart, and add a document frame and a face frame to the gallery.

```
packages/wm_ui/lib/src/components/wm_camera_frame.dart
```

3.16 I run analyze and the app, and check both frames in light and dark.

```powershell
flutter analyze
flutter run
```


Step 3, piece 8: Wallet button
------------------------------

3.17 I create the wallet button, export it from wm_ui.dart, and add an Apple, a Google and a disabled button to the gallery.

```
packages/wm_ui/lib/src/components/wm_wallet_button.dart
```

3.18 I run analyze and the app, and check light and dark. The adb command is called by its full path.

```powershell
flutter analyze
flutter run
& "C:\Android\sdk\platform-tools\adb.exe" shell cmd uimode night yes
& "C:\Android\sdk\platform-tools\adb.exe" shell cmd uimode night no
```


Step 3, piece 9: Neutral dark theme
-----------------------------------

3.19 I change the dark neutrals in colors.dart and the matching values in the contrast script, then rerun the check and restart the app with the phone in dark mode.

```
packages/wm_ui/lib/src/tokens/colors.dart
packages/wm_ui/tool/contrast.dart
```

```powershell
cd packages/wm_ui
dart run tool/contrast.dart
cd ../..
flutter run
```


Troubleshooting: compile against SDK 37
---------------------------------------

The build failed with permission_handler_android requiring Android SDK 37 while the app compiled against 36. I set compileSdk to 37 in android/app/build.gradle.kts. This only changes which APIs the code can use, not which phones can run the app.

```
compileSdk = 37
```

The Android 37 platform was already installed. If it is missing, I install it with the command below.

```powershell
& "C:\Android\sdk\cmdline-tools\latest\bin\sdkmanager.bat" --sdk_root="C:\Android\sdk" "platforms;android-37"
```


Testing dark mode on the emulator
---------------------------------

The Settings switch did not change the emulator, which kept reporting Night mode: no. I force it from the command line, and the running app flips without a restart.

```powershell
& "C:\Android\sdk\platform-tools\adb.exe" shell cmd uimode night yes
& "C:\Android\sdk\platform-tools\adb.exe" shell cmd uimode night no
```
