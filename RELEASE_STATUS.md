# 消防法規全圖解 Release Status

Updated: 2026-07-22 Asia/Taipei

- ASC app: `6776620148`
- Bundle ID: `com.taiwanarch.firecode`
- Live baseline: `1.2 (5)` / build `VALID`
- Update target: `1.3 (6)`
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
- [ ] Create the Xcode Cloud product relationship and single `Archive - iOS` workflow.
- [ ] Cloud build `6` succeeds and appears in ASC as `VALID`.
- [x] Capture and validate current 6 iPhone 6.9 + 6 iPad 13 screenshots.
- [x] Upload the 12 current screenshots to ASC.
- [ ] Fastlane selects Cloud build `6`, submits update, and ASC shows `WAITING_FOR_REVIEW`.
