# Android Release Checklist

## Policy (recheck on release day)
- [ ] Target API meets the current Play requirement
- [ ] 16 KB alignment verified
- [ ] Developer verification and package registration complete
- [ ] Closed-testing requirement met, if the account is subject to it

## Build
- [ ] Package ID confirmed
- [ ] Version name and code correct
- [ ] Release-signed; certificate fingerprint recorded
- [ ] Key backed up; no secrets in repository
- [ ] Permissions are exactly those in ANDROID-PRIVACY
- [ ] Icons and splash correct on a launcher

## Device evidence
- [ ] A-01 to A-16 passed or explicitly waived with reason
- [ ] Device matrix filled from measurements
- [ ] Clean install and upgrade install verified

## Store (only if publishing on Play)
- [ ] AAB uploaded
- [ ] Screenshots from the actual release build
- [ ] Description claims only tested features
- [ ] Privacy policy, Data safety, content rating, target audience
- [ ] Credits for Godot demo and CC-BY assets
- [ ] Owner gives explicit approval to publish
