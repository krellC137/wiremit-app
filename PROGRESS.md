Progress
========

This file records what I have built so far and why. Each commit adds its own entry.


Step 1: Scaffold
----------------

I create the app for Android and iOS only, and a second package called wm_ui for the component library. The brief asks for the library to be its own Dart package, and it keeps components depending only on tokens, never on app code.

I add ten low level dependencies, bundle Poppins inside wm_ui, register the mock data folder, create the folder skeleton, switch on strict analysis and add a GitHub Actions workflow that will analyze and test on every push.

I hit an Android build error because the NDK was missing. Gradle tried to install it and failed, because the old sdkmanager route is deprecated. Installing the NDK by hand fixes it.


Step 2: Tokens and theme
------------------------

All of this lives in packages/wm_ui.

colors.dart holds the light and dark semantic colours. layout.dart holds spacing, radius, sizes and motion. typography.dart holds the six Poppins styles, with tabular figures for amounts. theme.dart gives the app WmTheme.light() and WmTheme.dark().

tool/contrast.dart checks every text and background pair against WCAG AA. All 24 pairs pass in light and dark, and I will rerun it whenever a colour changes.

I change a few things from the supplied palette to pass contrast. The reasons are in DECISIONS.md.

One thing I learn here: in Flutter 3.50 the import package:flutter/material.dart is deprecated, and the Material widgets move to material_ui. I use that package in wm_ui.


Next
----

I will connect the theme to the app with a temporary gallery screen, so I can see the palette and Poppins on the emulator. After that I will build the components one at a time, starting with the buttons.
