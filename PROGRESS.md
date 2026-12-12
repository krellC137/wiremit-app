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


Step 3, piece 1: Connect the theme
----------------------------------

I connect the theme to the app so I can see it for the first time. main.dart now only starts the app. app.dart builds the MaterialApp with both themes and follows the system light and dark setting. A temporary gallery screen shows the five text styles and a stand-in primary button.

On the Android emulator the Poppins text renders, the button is a dark green 52 pixel pill with white text, and the page background is the pale sage from the palette. I check dark mode by forcing night mode on the emulator with adb, and the colours flip without a restart: the background turns near black, the app bar dark green, the text pale and the button pale green with dark text.

While doing this the Android build failed, because permission_handler needs SDK 37 and the app compiled against 36. I set compileSdk to 37, which is backward compatible.

The gallery uses tokens only, so it also proves that changing a token changes the screen.


Step 3, piece 2: Buttons
------------------------

I build WmButton in wm_ui, with primary, secondary and text kinds. The gallery shows each kind in its states: normal, disabled and, for primary, loading.

On the emulator the primary button darkens while I hold it, the disabled buttons look flat and ignore taps, and the loading button keeps the primary colour with a spinner. My first version of the loading state looked like a disabled button with a dot, so I changed it to keep the normal fill.

The button reads every colour, size and radius from the tokens, and its height is a minimum so large text will not clip.


Step 3, piece 3: Status chip and amount display
-----------------------------------------------

I build WmStatusChip and WmAmountDisplay in wm_ui and add them to the gallery. The chip shows Pending, Paid, Active, Failed and Cancelled with the colours the brief asks for. The amount display shows a balance in the Display style, and a hidden version with dots.

On the emulator the chips wrap onto a second line on a narrow screen instead of overflowing, and the hidden amount reads USD with six dots. I also remove the loose amount line from the top of the gallery, because the real component replaces it.


Step 3, piece 4: List row and card tile
---------------------------------------

I build WmListRow with WmAvatar, and WmCardTile, in wm_ui, and add them to the gallery. The row shows an avatar, a title and subtitle, and an amount over a status chip. The tile shows the card thumbnail, the name, the masked number and a wallet status chip.

I add the cardArt and onCardArt tokens so the card thumbnail stays dark in both themes, and the contrast script now checks 26 pairs. I also add a small option to the amount display for list rows, with tabular figures kept.

On the emulator in dark mode the tiles and the row look right. The thumbnail is fairly close in tone to the tile behind it, which I accept because it is decorative and the text beside it carries the meaning.


Step 3, piece 5: Segmented control and step indicator
-----------------------------------------------------

I build WmSegmentedControl and WmStepIndicator in wm_ui and add them to the gallery. The segmented control has three options and the filled pill moves to whichever segment I tap. The step indicator is shown at steps 1, 2 and 3 of 3, with one, two and three filled bars and a caption under each.

On the emulator both components look right in light and dark mode, and the empty bars stay visible against the background.


Step 3, piece 6: Code input
---------------------------

I build WmCodeInput in wm_ui and add it to the gallery. Tapping the boxes opens the number keyboard, digits fill the boxes from the left, and the active box has a thicker green border. Entering 000000 in the gallery demo turns the boxes red and shows the message under them, and typing again clears it.

On the emulator it works in light and dark mode.


Step 3, piece 7: Camera frame
-----------------------------

I build WmCameraFrame in wm_ui and add it to the gallery, once with the document shape and once with the face shape. The document frame is landscape with four white corner brackets, the face frame is portrait with an oval, and each has its hint on a dark strip at the bottom. The gallery uses an empty dark box as the child, because the real camera preview comes with the identity flow.

On the emulator both frames look right in light and dark mode.


Step 3, piece 8: Wallet button
------------------------------

I build WmWalletButton in wm_ui and add it to the gallery as an Apple button, a Google button and a disabled one. The Apple button has a rounded-corner shape and the Google one is a pill, and each shows its own wording. Holding a button fades it slightly.

In dark mode the Apple button flips to white with black text, and the Google button stays black with a thin border. Both look right on the emulator. My first analyze run failed because defaultTargetPlatform was not exported, so I read the platform from the theme instead, which is also easier to test.


Step 3, piece 9: Neutral dark theme
-----------------------------------

On the emulator the dark theme felt like too much green, because the background, cards, borders and the card thumbnail were all green tinted. I tried a plum tinted background first, then a neutral charcoal, 141716, and I kept the charcoal. The surfaces, borders and text were matched to it, so green is now only the accent colour.

The contrast script still prints 26 passes and no failures. The light theme is unchanged.


Next
----

I will build the card face for the card details screen and add it to the gallery. That finishes the component list, and I move on to the shared logic and the data layer.
