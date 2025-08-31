# TikTok Clone (Flutter)

A minimal vertical video feed app inspired by TikTok. It auto-plays the current video, pauses off-screen items, supports tap to play/pause, double-tap to like, and mute/unmute.

Features
- Vertical, full-screen, swipeable video feed (PageView)
- Auto-play current item, pause others (visibility aware)
- Like toggling and counts (with double-tap to like)
- Basic UI chrome (caption, username, like/comment/share buttons)
- Mock data using public MP4 URLs

Prerequisites
- Flutter SDK 3.16+ (Dart 3.x)
- A device target: Android/iOS emulator, Chrome for Web, or Desktop (Windows/macOS/Linux) if enabled in Flutter

Get started
1) Install Flutter and set up an editor: https://docs.flutter.dev/get-started/install
2) Enable your target platform (examples):
   - Windows desktop: flutter config --enable-windows-desktop
   - Web: flutter config --enable-web
3) From the project root, generate platform folders:

```bash
cd todo_app
flutter create .
```

4) Fetch dependencies and run:

```bash
flutter pub get
flutter run -d chrome   # or pick an attached device from `flutter devices`
```

Project structure
- lib/
  - main.dart            -> App bootstrap and theme
  - models/video_post.dart
  - providers/feed_provider.dart
  - pages/feed_page.dart
  - widgets/video_player_tile.dart
- assets/
  - images/
  - videos/

Notes
- The sample feed points to a few public MP4 URLs; ensure your device has internet access.
- On the first run, videos buffer briefly before starting.
- Double-tap anywhere on the video to like; tap once to play/pause; use the speaker icon to mute/unmute.

Troubleshooting
- Missing Flutter SDK / unresolved imports: ensure Flutter is installed and on PATH, then run `flutter pub get` in the tiktok_clone folder.
- No platform folders (android/ios/web/windows): run `flutter create .` inside the project.
- Web autoplay policy: muted playback is allowed; unmute requires user interaction.

Next steps (nice-to-haves)
- Real backend/API for feed, likes, and comments
- Upload and recording flow
- User profiles and auth
- Persistent caching and preloading

