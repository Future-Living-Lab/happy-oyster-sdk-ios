# HappyOysterSDK iOS

[English](README.md)

Happy Oyster iOS SDK 提供实时音视频互动能力，最低支持 iOS 15。

## Swift Package Manager

1. 在 Xcode 中选择 **File > Add Package Dependencies**，输入 `https://github.com/Future-Living-Lab/happy-oyster-sdk-ios.git`，然后选择包含 `Package.swift` 的分支或标签。使用本地检出时，点击 **Add Local** 并选择仓库目录。
2. 将 `HappyOysterSDK` 产品添加到 App target。它包含 `HappyOysterCore`、`HappyOysterWorld` 和 `HappyOysterStream`，这三个产品也可以单独引入。如需 SDK 提供的 UI 组件，再添加 `HappyOysterUI`。
3. SDK 使用 AliRTC 传输音视频，必须在同一个 App target 中添加 `HappyOysterStreamAliRTC`。
   将 `AliVCSDK_ARTC` 7.11.0 或更高版本的 iOS 发行包内的 `AliVCSDK_ARTC.framework` 和 `alivcffmpeg.framework` 手动添加到同一 target，并将两者设为 **Embed & Sign**。
   如果发行包内的 framework 缺少 arm64 模拟器切片，请使用 arm64 iOS 真机。[阿里云 ARTC iOS 接入指南](https://help.aliyun.com/zh/live/artc-call-ios)

```swift
import HappyOysterSDK
```

## CocoaPods

在 `Podfile` 中添加 `HappyOysterSDK` 和必需的 `HappyOysterSDK/StreamAliRTC`，并将 `YourApp` 替换为实际的 Xcode target 名称。`HappyOysterSDK/UI` 可按需引入。

```ruby
source 'https://cdn.cocoapods.org/'

platform :ios, '15.0'

target 'YourApp' do
  use_frameworks!

  sdk_source = {
    :git => 'https://github.com/Future-Living-Lab/happy-oyster-sdk-ios.git',
    # 省略 :tag 时，首次安装会拉取默认分支的最新提交。
    # 如需固定版本，取消下一行的注释，将 x.y.z 替换为已发布的版本 Tag。
    # :tag => 'x.y.z'
  }

  pod 'HappyOysterSDK', sdk_source
  pod 'HappyOysterSDK/UI', sdk_source
  pod 'HappyOysterSDK/StreamAliRTC', sdk_source
end
```

在 `Podfile` 所在目录运行 `pod install`，然后打开生成的 `.xcworkspace`。

## 示例 App

参见 [Happy Oyster iOS SDK 示例](https://github.com/Future-Living-Lab/happyoyster-sdk-demo-ios)，了解如何在 SwiftUI 中接入 SDK 并启动 Travel 会话。
