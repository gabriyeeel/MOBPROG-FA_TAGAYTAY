# FA6

Pure Flutter (no Firebase, no API, no extra packages).

Flow: Initialize -> Registration -> Login -> Welcome page -> List View (movies)

## Setup
1. `flutter create fa6_app`
2. Copy `lib/` and `assets/` from this zip into the new project (replace lib/main.dart)
3. Add the assets folder to `pubspec.yaml` (see `pubspec_additions.yaml`)
   (keep the same material_ui dependency your other class projects use,
   or change the imports to `package:flutter/material.dart`)
4. Put your image at `assets/images/welcome.png`
5. `flutter pub get` then `flutter run`

Note: accounts are stored in memory, so you register again after restarting the app.
