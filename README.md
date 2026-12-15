# HAFIDH | حافظ — Professional Prototype

## Included
- Arabic RTL interface with an institutional purple visual identity.
- Home dashboard with XP, streak and lesson progress.
- Page selection (1–604) and four-stage lesson flow.
- Written mental-imagery method clearly separated from tafsir.
- Active-recall demonstration question.
- Review schedule concept and progress dashboard.
- Local persistence for selected page, XP, completed lessons, streak and reminder preference.
- Settings and GitHub Actions APK build workflow.

## Critical limitations before ministry presentation/deployment
This is a polished functional UI prototype, not a production Quran platform. It does not yet include:
- Verified complete Quran text corpus, page mapping, selectable Mushaf editions or qira'at.
- Audio playback, recitation recording, tajweed/voice recognition or automated correction.
- Actual scheduled notifications, accounts, cloud sync, teacher/supervisor portal or analytics backend.
- Scholar-approved tafsir/meaning content or reviewed mnemonic cues.

Before public or ministry deployment: obtain formal review by qualified Quran specialists and educational experts; use authoritative/licensed Quran text and audio; document edition, riwayah, orthography and correction policy; complete privacy/security and accessibility reviews; and test on supported Android devices.

## Build with GitHub Actions
1. Upload the contents of this folder to the root of your GitHub repository.
2. Keep `.github/workflows/main.yml` in place.
3. Open Actions and run `Build HAFIDH APK`.
4. After success, download artifact `HAFIDH-APK`, extract it, and install `app-release.apk` on Android.

## Local build
`flutter pub get`
`flutter analyze`
`flutter build apk --release`
