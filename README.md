# Orange ส้ม

Assignment 02 · flutter_workshop_ui_project

A Flutter UI workshop based on the [Figma mockup](https://www.figma.com/design/I065WCgZ4Ht8KDYJ1usuqr/Project--flutter_ui_workshop_project?node-id=1-1438).
The seven supplied PNGs are in the assets directory.

| Screen | Flow |
| --- | --- |
| E01PageUI | Welcome and Explore Now |
| E02PageUI | Login, password visibility, and navigation to registration and recovery |
| E03PageUI | Registration form |
| E04PageUI | Password recovery email form |
| E05PageUI | Four-digit OTP verification and resend |
| E06PageUI | New password and confirmation |

Authentication is simulated locally. Use OTP **1234** to try the recovery flow.

```sh
flutter pub get
flutter run
flutter analyze
flutter test
flutter build web
```

The widget tests use the iPhone 15 Pro Max logical viewport of 430 × 932.
