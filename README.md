# Livecaller iOS SDK

Native iOS live chat for [Livecaller](https://livecaller.io). It includes the chat screens, visitor login with your backend's JWT, and events your app can listen to. It is the Swift version of the Flutter and React Native SDKs: same backend, same behaviour.

- iOS 16+, Swift 6, Xcode 16+
- Swift Package Manager (prebuilt XCFramework), no third-party dependencies

## Install

In Xcode, choose **File → Add Package Dependencies…**, enter `https://github.com/livecaller/livecaller-ios-sdk`, and add the **LivecallerSDK** library to your app target.

In a `Package.swift`:

```swift
.package(url: "https://github.com/livecaller/livecaller-ios-sdk", from: "1.0.0"),

// In your target's dependencies:
.product(name: "LivecallerSDK", package: "livecaller-ios-sdk"),
```

Your app needs no `Info.plist` entries. The photo and file pickers run outside your app, and the SDK uses no camera or microphone. The SDK ships its own privacy manifest.

## Show the chat

SwiftUI:

```swift
import LivecallerSDK

.sheet(isPresented: $showChat) {
    LivecallerView(widgetId: "YOUR_WIDGET_ID", language: "en")
}
```

UIKit:

```swift
present(LivecallerViewController(widgetId: "YOUR_WIDGET_ID"), animated: true)
```

Present it in a sheet or full-screen cover, or push it. The chat shows a close button when it is presented; pass `onClose:` to `LivecallerView` to handle closing yourself. The conversation survives closing and reopening the chat.

`LivecallerView` and `LivecallerViewController` also take `appUrl:` and `pusherKey:`. Both default to Livecaller's production servers, so you only pass them if Livecaller gives you a different server.

## Events

```swift
// A callback. Keep the subscription, and cancel it when you are done.
let subscription = Livecaller.events.onMessageReceived { message in
    print("\(message.senderName ?? "Operator"): \(message.content)")
}
subscription.cancel()

// Or an async sequence.
.task {
    for await event in Livecaller.events.stream {
        switch event {
        case .conversationMessageReceived(let message): print(message.content)
        case .conversationWasStarted(let conversation): print(conversation.id)
        case .conversationWasClosed(let conversation): print(conversation.id)
        case .conversationAuthFailed(let conversationId): print(conversationId) // log the user in again
        }
    }
}
```

| Event | Fires when |
|---|---|
| `conversationWasStarted` | A conversation starts; once per conversation |
| `conversationMessageReceived` | An operator or bot sends a message; never for the visitor's own messages |
| `conversationWasClosed` | Either side closes the conversation |
| `conversationAuthFailed` | The SDK lost access to a conversation (HTTP 403); log the user in again |

There are also `on(_:_:)`, `onAny`, `onConversationStarted`, `onConversationClosed` and `onAuthFailed`. `event.payload` is the server's JSON, the same data the Flutter and React Native SDKs deliver.

### Events while the chat is closed

Call this once at launch:

```swift
.task { await Livecaller.startBackgroundEvents() }
```

Once the chat has been opened, events keep arriving on every screen of your app, also after a relaunch. iOS suspends apps in the background, so events arrive while your app is in the foreground; when it comes back, the SDK reconnects and catches up. Call `await Livecaller.stopBackgroundEvents()` on logout.

## Users and language

```swift
await Livecaller.userLogin(token: jwt)      // a JWT your backend issued for the widget
await Livecaller.userUpdate(token: newJwt)
await Livecaller.userLogout()               // forgets the visitor and their conversations
Livecaller.updateLocale("ka")               // kept until it is changed again
```

Logging in with no conversation in progress starts a new visitor session; an open conversation continues. Logging out keeps the language and mute settings.

## Security and privacy

- Tokens are kept in the Keychain, on this device only. Other data is kept in `UserDefaults`.
- The visitor token is sent to the API host only, never to the widget-settings host or to attachment hosts.
- Release builds allow https only.
- The SDK's debug log prints in debug builds only.

## License

See [LICENSE](LICENSE).
