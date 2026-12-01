# TaurusX ironSource (LevelPlay) Adapter for iOS

An iOS adapter for integrating TaurusX ads with ironSource (LevelPlay), distributed through Swift Package Manager.


## Requirements

Your project must meet the minimum Xcode and iOS requirements of the adapter and its SDK dependencies. Refer to the selected version's package declaration and the relevant SDK documentation.

## Installation

1. In Xcode, choose **File > Add Package Dependencies…**.
2. Enter the repository URL:

   ```text
   https://github.com/taurusxteam/taurusx-ironsource-adapter-swift-package.git
   ```

3. Choose a published adapter version and the appropriate dependency rule.
4. Click **Add Package** and add the `TaurusxIronSourceAdapter` product to your app target.

SPM automatically includes the SDK dependencies declared by this package. Refer to the selected version's `Package.swift` for the specific dependencies.

For SDK initialization and platform configuration, see the [LevelPlay integration guide](https://publisher.taurusx.com/knowledge/ios/unity-levelplay.html).

## Migration Guide

### Migrating from the Previous SPM Repository

If your project currently integrates the ironSource Adapter through:

```text
https://github.com/taurusxteam/taurusx-ads-sdk-ios.git
```

Remove the previous adapter product reference and add this repository using the installation steps above. Remove the previous package dependency if it is no longer used.

We no longer maintain SPM support for this adapter in the previous repository. Use this repository for future updates.

### Migrating from CocoaPods

Remove `TaurusxAdsSDK/IronSourceAdapter` and the SDK dependencies involved in this migration from your `Podfile`, run `pod install`, then add this package using the installation steps above.

Include each SDK and adapter only once in your app target to avoid duplicate integration.

## Documentation

- [LevelPlay Integration Guide](https://publisher.taurusx.com/knowledge/ios/unity-levelplay.html)
- [TaurusX iOS SDK Documentation](https://publisher.taurusx.com/knowledge/ios/taurusx.html)
