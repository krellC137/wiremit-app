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


A note on material_ui. In Flutter 3.50 the Material widgets moved out of the flutter package into material_ui, and the old import is deprecated. It is the SDK's own library and not a component kit, so I use it in both the app and wm_ui.


Design tokens
-------------

All colours, type styles, spacing, radii, sizes and motion live in one place, packages/wm_ui/lib/src/tokens. Screens and components will read these tokens and never use raw values, so changing a value there changes the whole app.

Colours are semantic roles such as primary, surface and error, read with context.wm. Spacing follows the 4 point grid. Motion is 200 ms ease out, and it drops to zero when the system reduce motion setting is on. Every text style names the wm_ui package, because otherwise Flutter cannot find the bundled font.


Palette and contrast
--------------------

The base is the sage and teal palette supplied with the brief. Some of its mid tones fail WCAG AA when text sits on them, so I use darker steps for fills and text.

In the light theme the primary fill is primary 700 with white text. White on primary 500 is about 3.2 to 1 and fails, while primary 700 reaches 7.37 to 1. Secondary text is text 700, because text 600 gave only 4.26 to 1 on the background.

In the dark theme the primary fill is primary 600 with primary 950 text, and secondary text is a pale green.

After seeing the dark theme on the emulator I changed its neutrals. The page, cards, borders and the card thumbnail were all tinted green, so nothing stood out and the screen felt like green on green. I moved the dark background to a neutral charcoal, 141716, with a slightly lighter surface, 1D2120, and a muted surface and soft border of 2A2F2D. The strong border is 6B7672 and the text is F1F4F3, with B2BCB8 for secondary text. Green is now only the accent: buttons, the selected segment, chips and the card thumbnail. The contrast script still passes all 26 pairs. The light theme keeps the sage tint.

I added a borderStrong colour for input borders and outlined buttons. WCAG asks for 3 to 1 on the edges of controls, and the soft border was too faint. Success, warning and error colours are not in the supplied palette, so I added my own, each with a tinted background for status chips.

A script at packages/wm_ui/tool/contrast.dart checks every text and background pair in both themes. All 24 pairs pass, and I will rerun the script whenever a colour changes. The lowest is 3.26 to 1 for the input border, which needs 3 to 1.


Theme wiring
------------

The app builds one MaterialApp in app.dart, with WmTheme.light() and WmTheme.dark(). For now the theme mode follows the system setting. I will add the in-app override, remembered between launches, when I build the settings.

main.dart only starts the app, so providers and other setup have one obvious place to go later, which is app.dart.

The gallery screen is temporary. It shows the type scale and a stand-in button built from tokens only, with no hex values and no magic numbers. It will grow into the full component gallery as I build each component.


Buttons
-------

There is one button widget, WmButton, with three kinds: primary, secondary and text. Primary is a filled pill 52 high, secondary is an outline pill, and text has no fill and is 48 high for the touch target. One widget keeps the three looking related and means a change to the pill shape or press feel happens in one place.

A button is disabled when onPressed is null, as in Flutter's own buttons, so there is one clear rule and no extra flag. A loading button keeps its normal colours and shows a spinner, so it reads as busy and not as switched off, and it ignores taps while it loads.

The height is a minimum and not a fixed value, so at large text sizes the label can wrap and the button grows instead of clipping. Press and disabled colours come from tokens, and the colour change uses the 200 ms motion token, which drops to zero when reduce motion is on.

I use a spinner here because a button loads for a moment on one action. Screens will use skeletons for loading content.


Status chip and amount display
------------------------------

The status chip is a small pill with five statuses. Pending uses the warning colours, Paid and Active use success, Failed uses error, and Cancelled uses secondary text on a muted surface. The label is always written out, so the meaning never depends on colour alone. Screen readers hear the status as a sentence, for example Status: Pending. Each colour pair is already covered by the contrast script.

The amount display uses the Display style with tabular figures, so digits line up. It takes text that is already formatted, because money formatting is shared logic and will live in the app's core folder. The package never depends on app code. A hidden flag swaps the amount for dots, and screen readers hear Amount hidden, so the real number is not read out. This is the base for the hide balance feature on the dashboard.


List row and card tile
----------------------

The list row has a leading slot, a title with an optional subtitle, and a trailing slot. The slots take widgets, not data, so the package never learns about money or statuses. The activity list will put an amount and a status chip in the trailing slot, and another screen could put a switch there. The text column wraps at large text sizes, the minimum height is 48, and a screen reader reads the whole row as one item.

The avatar is a 40 pixel circle with initials, used in the leading slot.

The card tile is the Wiremit Visa row on the dashboard. It only ever receives a masked number, so a full card number never reaches the widget. Its trailing slot holds a status chip, so the dashboard decides whether it says Not in wallet or In wallet. The large black card on the card details screen is a different widget and will be built with that screen.

The card thumbnail needs to stay a dark brand colour in both themes, and no existing semantic colour fitted. I added two tokens, cardArt and onCardArt, so components still never use raw colours, and I added them to the contrast script. It now checks 26 pairs and all pass.

The amount display gets a small option for list rows. It uses the Body size and keeps tabular figures, so amounts in a list line up.


Segmented control and step indicator
------------------------------------

The segmented control is a row of connected options where exactly one is selected. It is stateless: the parent owns the selected index and passes an onChanged callback, so there is one source of truth and the control cannot drift from the screen. The selected segment is filled with the primary colour and uses heavier text, so the selection does not depend on colour alone. Each segment has a minimum height and tells a screen reader that it is a button and whether it is selected.

The step indicator will show progress through the identity verification flow. It draws one thin bar per step and fills the bars up to the current step, animated with the motion token so it respects reduce motion. A caption such as Step 2 of 3: Liveness repeats the progress in words, and the bars and caption are one item for a screen reader.


Code input
----------

The code input is the six-digit box row for the one-time code in the wallet flow. It uses one hidden text field that holds the digits, and draws six boxes from that text. That way the keyboard, paste and autofill work normally, and I do not have to move focus between six separate fields. Tapping anywhere on the boxes focuses the hidden field, and a formatter accepts only digits and stops at the length.

The component never decides if a code is right. It reports changes and completion, and the parent passes hasError and errorText. This will let the wallet flow fail 000000 as the brief asks, while the widget stays reusable. In the error state the boxes use the error colours and a message appears under them, so the failure is not shown by colour alone.

For a screen reader the boxes and the hidden field are one text field, labelled One-time code, with a value such as 3 of 6 digits entered.


Camera frame
------------

The camera frame is the viewfinder for the identity flow. It takes any widget as its child and draws a guide on top, so the real camera preview will go into that slot later and the component itself does not depend on the camera package. The document shape draws four corner brackets for the ID, and the face shape draws an oval for the liveness step. A hint line sits on a dark strip at the bottom.

The backdrop and guide use the cardArt and onCardArt tokens, so the frame stays dark like a viewfinder in both themes and the guide is always readable against it. The hint is also the label a screen reader reads, so the instruction does not depend on seeing the guide.


Wallet button
-------------

The wallet button is drawn by hand and shows the platform's own wording: Add to Apple Wallet on iOS and Add to Google Wallet on Android. It reads the platform from the theme, so a test can override it, and the gallery forces each style so I can see both on one phone.

The Apple style has a rounded-corner shape and a black fill with white text, and it inverts to a white fill with black text in dark mode. The Google style is a pill with a black fill and white text in both themes, with a thin border so it stays visible on a dark background. Both keep a minimum height of 52, fade when pressed and when disabled, and have the wording as their screen reader label.

The wallet glyph is a simple shape I draw with a CustomPainter. It is not the official artwork, and a production app would use the official assets from each platform. I will say this in the README, together with the guidelines I followed.


Fonts
-----

Poppins Regular, Medium and SemiBold will be bundled inside wm_ui. The brief forbids fetching fonts at runtime. Keeping them in the package lets the design tokens own the typography.


Delivery approach
-----------------

I will build the foundation first: scaffold, tokens and theme, then components with a gallery screen. Everything later will read from the tokens, so a wrong value is cheap to fix early and costly later. After that will come the data layer, the dashboard, the wallet flow, the identity flow, polish, tests and the README.

Each significant step will be one commit, and the docs will be updated in the same commit.
