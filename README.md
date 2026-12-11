# TradPlus zMaticoo Adapter Swift Package

Swift Package Manager support for the TradPlus zMaticoo adapter (15.20.0).

## Installation

```text
https://github.com/tradplus/TradPlusAdSDK-SPM-ZMaticoo.git
```

```swift
.package(url: "https://github.com/tradplus/TradPlusAdSDK-SPM-ZMaticoo.git", exact: "15.20.0")
```

Third-party dependency: zMaticoo SDK `2.3.3`. Minimum iOS 12.

## Notes

- This package automatically resolves `TradPlusAdSDK` 15.20.0.
- **Required:** add `$(inherited) -ObjC` to the app target's `Other Linker Flags` for both Debug and Release configurations.
- Adapter classes are discovered by name at runtime. Without `-ObjC`, the app may build successfully while adapter classes are omitted from the executable.
