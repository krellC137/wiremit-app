# Commands log

Every command we run, in order, with what it does. Run them from the project root unless told otherwise. The project root is the folder that contains pubspec.yaml.

We started with Flutter 3.50.2 on the stable channel, using PowerShell on Windows 11.

## Step 1: Scaffold

1.1 Create the app for Android and iOS only. The dot at the end means create it in the current folder.

```powershell
flutter create --platforms=android,ios --org com.wiremit --project-name wiremit_app .
```

1.2 Create the component package. It will hold tokens, theme and components.

```powershell
flutter create --template=package packages/wm_ui
```

1.3 Link the package to the app.

```powershell
flutter pub add wm_ui --path packages/wm_ui
```

1.4 Add the app dependencies. The reasons are in DECISIONS.md.

```powershell
flutter pub add provider shared_preferences camera permission_handler image_picker file_picker local_auth flutter_secure_storage cryptography path_provider
```

1.5 Download the Poppins font into the package. Each file should be around 150 KB. A size of a few KB means an error page was saved, so run it again.

```powershell
New-Item -ItemType Directory -Force packages/wm_ui/assets/fonts
$base = "https://github.com/google/fonts/raw/main/ofl/poppins"
foreach ($f in "Poppins-Regular.ttf","Poppins-Medium.ttf","Poppins-SemiBold.ttf") {
  Invoke-WebRequest "$base/$f" -OutFile "packages/wm_ui/assets/fonts/$f"
}
Get-ChildItem packages/wm_ui/assets/fonts | Select-Object Name, Length
```

Then register the fonts in packages/wm_ui/pubspec.yaml under the flutter section.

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

1.6 Create the mock data folder.

```powershell
New-Item -ItemType Directory -Force assets/data
New-Item -ItemType File assets/data/dashboard.json
```

Then register it in the app pubspec.yaml under the flutter section.

```yaml
  assets:
    - assets/data/
```

1.7 Create the folder skeleton.

```powershell
$dirs = "lib/core","lib/domain","lib/data","lib/settings","lib/features/dashboard","lib/features/card","lib/features/wallet","lib/features/identity","lib/features/activity","lib/features/gallery","test",".github/workflows"
$dirs | ForEach-Object { New-Item -ItemType Directory -Force $_ }
```

1.8 Replace analysis_options.yaml with strict settings.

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

1.9 Create .github/workflows/ci.yml.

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

1.10 Check that everything resolves and analyzes cleanly.

```powershell
flutter pub get
flutter analyze
```

### Troubleshooting: NDK not found on the first run

The error says Android sdkmanager did not install NDK 28.2.13676358. Gradle tried to install it automatically and the deprecated sdkmanager route failed. Install it by hand, either in Android Studio (SDK Tools, then NDK Side by side, version 28.2.13676358) or with this command.

```powershell
& "C:\Android\sdk\cmdline-tools\latest\bin\sdkmanager.bat" --sdk_root="C:\Android\sdk" "ndk;28.2.13676358"
```

Then run flutter run again.
