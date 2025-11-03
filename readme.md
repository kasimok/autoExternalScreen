## Getting Started

This is a demo project for learning Apple's new UIKit scene-based lifecycle, as described in the [TN3187: Migrating to the UIKit scene-based life cycle](https://developer.apple.com/documentation/technotes/tn3187-migrating-to-the-uikit-scene-based-life-cycle) article.



### Requirements
- iOS 13.0+


### Updates to the info.plist

> Supporting multiple scenes is optional. Adopting multiple scenes may require restructuring your app to make your data model more scene-specific. Consider whether your app’s user experience would benefit from it before supporting multiple scenes.


### Example of a multi-scene configuration in info.plist
```swift
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
	<key>UIApplicationSupportsMultipleScenes</key>
	<true/>
	<key>UISceneConfigurations</key>
	<dict>
		<key>UIWindowSceneSessionRoleApplication</key> 
		<array>
			<dict>
				<key>UISceneClassName</key>
				<string></string>
				<key>UISceneDelegateClassName</key>
				<string></string>
				<key>UISceneConfigurationName</key>
				<string></string>
				<key>UISceneStoryboardFile</key>
				<string></string>
			</dict>
		</array>
		<key>UIWindowSceneSessionRoleExternalDisplayNonInteractive</key>
		<array>
			<dict>
				<key>UISceneClassName</key>
				<string></string>
				<key>UISceneDelegateClassName</key>
				<string></string>
				<key>UISceneConfigurationName</key>
				<string></string>
				<key>UISceneStoryboardFile</key>
				<string></string>
			</dict>
		</array>
	</dict>
</dict>
</plist>
```

Where `UIWindowSceneSessionRoleApplication` is a configuration for scenes you use to display content on the device’s main screen and respond to user interactions.
And `UIWindowSceneSessionRoleExternalDisplayNonInteractive` is a configuration for scenes you use to display content on an external display that does not respond to user interactions. 
