# 消防法規全圖解 iOS

- Bundle ID: `com.taiwanarch.firecode`
- App Store Connect ID: `6776620148`
- Update target: `1.3 (3)`
- Apple team/account: Yu Shiung Jiang / `jushiung@gmail.com`

## Commercial update

- Six functional tabs, including `圖卡快覽`.
- Pinterest-style two-column gallery backed by all 250 local illustrations.
- 100 unique interactive professional tools with checklist, progress, risk score, persistent notes, and sharing.
- UI tests live in `UITests/CommercialUpdateUITests.swift`.

## Release contract

The App Store binary must be produced only by an Xcode Cloud `Archive - iOS` workflow and synchronized to App Store Connect as `VALID`. Fastlane may update metadata/screenshots, select that Cloud build, and submit review. Local IPA/archive upload is disabled in `fastlane/Fastfile`.

Use the Jiang account and Xcode 27 beta through a per-command `DEVELOPER_DIR`; never switch global `xcode-select`.

## App Store Connect result

- Xcode Cloud Archive run: `76471eba-ae88-4f0b-8fca-2bc81400a777`
- Selected ASC build: `1.3 (3)` / `997f4eb7-b3b9-432c-8bed-38066de6be8b` / `VALID`
- Review submission: `b1c8692c-1167-4c2b-a740-903151a5c85c` / `WAITING_FOR_REVIEW`
- Storefront assets: 6 iPhone 6.9 + 6 iPad 13 screenshots, all `COMPLETE`; IAP `6776623092` is `APPROVED`.
