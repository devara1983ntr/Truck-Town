# Release Checklist

Product-level gate. Android specifics are in [ANDROID-RELEASE-CHECKLIST](android/ANDROID-RELEASE-CHECKLIST.md). An item is checked only with linked evidence.

## Scope and quality
- [ ] All P0 and P1 requirements in PRD pass
- [ ] No open P0 or P1 defect
- [ ] Headless suite passes from a clean clone
- [ ] No placeholder art, text or inactive control
- [ ] Listening and visual review completed by a person

## Legal
- [ ] MIT notice, CC-BY credits and engine licences readable in-game
- [ ] Developer credit worded as "V1.0.0 development: Jaya Prakash Sahu", with the demo origin shown
- [ ] Name and icon searched for conflicts
- [ ] Every new asset recorded with its licence

## Build
- [ ] Version name `1.0.0`; version code higher than any uploaded build
- [ ] Release export, debug features off, tests excluded from the package
- [ ] No keystore or password in the repository or ZIP

## Delivery
- [ ] ZIP excludes `.godot/`, build output and secrets
- [ ] ZIP extracted to a clean folder, imported and tested
- [ ] SHA-256 recorded for ZIP, APK and AAB
- [ ] Installation instructions verified on a second device
