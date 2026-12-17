# HappyOysterSDK iOS

[简体中文](README-CN.md)

Happy Oyster SDK for real-time interactive video on iOS. The SDK requires iOS 15 or later.

## Swift Package Manager

1. In Xcode, choose **File > Add Package Dependencies** and enter `https://github.com/Future-Living-Lab/happy-oyster-sdk-ios.git`. Choose a branch or tag that contains `Package.swift`. For a local checkout, choose **Add Local** and select the repository folder.
2. Add the `HappyOysterSDK` product to your app target. It includes `HappyOysterCore`, `HappyOysterWorld`, and `HappyOysterStream`, which are also available as standalone products. Add `HappyOysterUI` if you want the SDK's UI components.
3. The SDK uses AliRTC for audio and video streaming. Add the required `HappyOysterStreamAliRTC` product to the same app target.
   Manually add `AliVCSDK_ARTC.framework` and `alivcffmpeg.framework` from the `AliVCSDK_ARTC` iOS distribution (7.11.0 or later) to the same target and set both to **Embed & Sign**.
   Use an arm64 iOS device when the vendor frameworks lack an arm64 simulator slice. [Alibaba Cloud ARTC integration guide](https://www.alibabacloud.com/help/en/live/quickly-start-interactive-live-streaming#d9aa5a50f86a1)

```swift
import HappyOysterSDK
```

## CocoaPods

Add `HappyOysterSDK` and the required `HappyOysterSDK/StreamAliRTC` subspec to your `Podfile`. Replace `YourApp` with your Xcode target name.

```ruby
source 'https://cdn.cocoapods.org/'

platform :ios, '15.0'

target 'YourApp' do
  use_frameworks!

  sdk_source = {
    :git => 'https://github.com/Future-Living-Lab/happy-oyster-sdk-ios.git',
    # The first install uses the latest commit on the default branch.
    # To pin a release, uncomment the next line and replace x.y.z with its tag.
    # :tag => 'x.y.z'
  }

  pod 'HappyOysterSDK', sdk_source
  pod 'HappyOysterSDK/UI', sdk_source
  pod 'HappyOysterSDK/StreamAliRTC', sdk_source
end
```

`HappyOysterSDK/StreamAliRTC` brings in `AliVCSDK_ARTC` from the public CocoaPods source. [Alibaba Cloud ARTC integration guide](https://www.alibabacloud.com/help/en/live/quickly-start-interactive-live-streaming#d9aa5a50f86a1)

Run `pod install` in the directory containing your `Podfile`, then open the generated `.xcworkspace`.

## Example app

See the [Happy Oyster iOS SDK demo](https://github.com/Future-Living-Lab/happyoyster-sdk-demo-ios) for a SwiftUI integration example and instructions for starting a Travel session.
