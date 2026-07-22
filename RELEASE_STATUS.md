# 消防法規全圖解 Release Status

Updated: 2026-07-22 Asia/Taipei

- ASC app: `6776620148`
- Bundle ID: `com.taiwanarch.firecode`
- Live baseline: `1.2 (5)` / build `VALID`
- Update target: `1.3 (3)`
- Account/team: `jushiung@gmail.com` / Yu Shiung Jiang (`7H7ZUG2WX8`)

## Ready locally

- 250/250 article records and HEIC assets matched.
- `圖卡快覽` two-column gallery and six-tab navigation implemented.
- 10 groups / 100 unique interactive tools implemented.
- Xcode 27 beta Simulator build passed.
- iPhone 6.9 UI navigation/tool interaction test passed.
- iPhone 6.9 and iPad 13 visual screenshot QA passed.
- Fastlane metadata uploaded to ASC version 1.3; local binary upload disabled.
- Fastlane uploaded all 12 current screenshots to ASC version 1.3.

## Release gates

- [x] Push current source/privacy manifest to GitHub.
- [x] Verified the existing single Xcode Cloud `Archive - iOS` workflow (run `76471eba-ae88-4f0b-8fca-2bc81400a777`).
- [x] Cloud build `3` succeeded; ASC build `997f4eb7-b3b9-432c-8bed-38066de6be8b` is `VALID` for version 1.3.
- [x] Capture and validate current 6 iPhone 6.9 + 6 iPad 13 screenshots.
- [x] Upload the 12 current screenshots to ASC.
- [x] Fastlane selected Cloud build `3`; version 1.3 and submission `b1c8692c-1167-4c2b-a740-903151a5c85c` are `WAITING_FOR_REVIEW`.
