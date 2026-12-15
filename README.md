# HAFIDH | حافظ — repaired prototype

This archive replaces the previous broken Flutter source.

## Upload
Replace the repository's `pubspec.yaml`, `lib/main.dart`, and `.github/workflows/main.yml` with the matching files in this archive. Keep the workflow at `.github/workflows/main.yml`.

## Build
GitHub Actions runs Flutter analyze and builds `app-release.apk`, then uploads it as `HAFIDH-APK`.

## Scope and limitations
This is a functional prototype with Arabic RTL screens, page selection, four-step lesson flow, a sample active-recall question, XP, local persistence, review and progress sections. It does not include verified Quran text, Mushaf edition/page mapping, recitation audio, voice recognition, real notifications, cloud accounts or a teacher dashboard. These require authoritative content, specialist review and further engineering before official deployment.
