# Setup Instructions for Procrastination Enabler Pro

## Quick Start Guide

Since this is a SwiftUI iOS app, you'll need to create an Xcode project to run it. Follow these steps:

### Step 1: Create a New Xcode Project

1. **Open Xcode** (download from Mac App Store if you don't have it)
2. Select **"Create a new Xcode project"**
3. Choose **iOS** → **App** template
4. Configure your project:
   - **Product Name**: `ProcrastinationEnablerPro`
   - **Team**: Select your Apple Developer team (or leave as None for simulator only)
   - **Organization Identifier**: `com.yourname` (or any identifier)
   - **Interface**: **SwiftUI**
   - **Language**: **Swift**
   - **Storage**: None (uncheck Core Data and CloudKit)
   - **Testing**: You can uncheck "Include Tests" for simplicity
5. Click **Next** and choose where to save (you can save it elsewhere and move files)
6. Click **Create**

### Step 2: Replace Default Files

1. **Delete** the default `ContentView.swift` that Xcode created
2. **Copy all files** from this directory into your Xcode project:
   - Drag and drop the files into the Project Navigator in Xcode
   - Make sure to check "Copy items if needed"
   - Select "Create groups" for folders

### Step 3: Organize Files in Xcode

Your project structure should look like this:

```
ProcrastinationEnablerPro/
├── ProcrastinationEnablerProApp.swift
├── ContentView.swift
├── Models/
│   ├── TaskType.swift
│   ├── ExcuseGenerator.swift
│   ├── AutoReplyTemplate.swift
│   └── EmergencyScenario.swift
├── Views/
│   ├── ExcuseGeneratorView.swift
│   ├── FakeProductivityTimerView.swift
│   ├── AutoReplyView.swift
│   └── PanicButtonView.swift
├── Assets.xcassets/
├── Info.plist
└── Preview Content/
```

### Step 4: Configure Project Settings

1. Select your project in the Project Navigator
2. Under **General** tab:
   - Set **Deployment Target** to iOS 16.0 or later
   - Verify **Bundle Identifier** is set correctly
3. Under **Signing & Capabilities**:
   - For simulator testing: You can leave "Automatically manage signing" unchecked
   - For device testing: Enable "Automatically manage signing" and select your team

### Step 5: Build and Run

1. Select a simulator from the device menu (e.g., iPhone 15 Pro)
2. Press **⌘ + R** or click the **Play** button
3. Wait for the build to complete
4. The app should launch in the simulator!

## Alternative: Manual File Setup

If you prefer to set up manually:

1. Create the Xcode project as described in Step 1
2. Right-click on the project folder in Xcode → **New Group** → Name it "Models"
3. Right-click on the project folder in Xcode → **New Group** → Name it "Views"
4. For each `.swift` file:
   - Right-click on the appropriate folder → **New File** → **Swift File**
   - Copy and paste the content from the provided files
5. Replace the default `Assets.xcassets` and `Info.plist` with the provided ones

## Troubleshooting

### Build Errors

**Error: "Cannot find type 'X' in scope"**
- Make sure all files are added to the project target
- Check that all files are in the correct groups
- Clean build folder: **Product** → **Clean Build Folder** (⇧⌘K)

**Error: "No such module 'SwiftUI'"**
- Make sure your deployment target is iOS 16.0 or later
- Verify you selected "SwiftUI" when creating the project

### Preview Errors

**Previews not working**
- Make sure you're using Xcode 14.0 or later
- Try: **Editor** → **Canvas** → **Refresh Canvas**
- Previews require macOS 12.0 or later

### Simulator Issues

**App crashes on launch**
- Check the console for error messages
- Make sure all required files are included
- Try resetting the simulator: **Device** → **Erase All Content and Settings**

**App not appearing**
- Check that the scheme is set correctly
- Make sure the simulator is running iOS 16.0+

## Running on a Physical Device

To run on your iPhone or iPad:

1. Connect your device via USB
2. Select your device from the device menu
3. In **Signing & Capabilities**:
   - Enable "Automatically manage signing"
   - Select your Apple Developer team
   - If you don't have a paid developer account, you can use a free provisioning profile (limited to 7 days)
4. Trust the developer certificate on your device:
   - Go to **Settings** → **General** → **VPN & Device Management**
   - Tap your developer certificate and trust it
5. Build and run (⌘ + R)

## Project Requirements

- **Xcode**: 14.0 or later
- **macOS**: 12.0 (Monterey) or later
- **iOS Deployment Target**: 16.0 or later
- **Language**: Swift 5.7+
- **Framework**: SwiftUI

## Features to Test

Once the app is running, test each feature:

1. **Excuse Generator Tab**:
   - Select different task types
   - Generate excuses
   - Copy and share functionality

2. **Timer Tab**:
   - Start/pause/reset timer
   - Change activities
   - Watch fake stats update

3. **Auto-Reply Tab**:
   - Browse templates by category
   - Search for templates
   - Copy and share templates

4. **Panic Button Tab**:
   - Tap the panic button
   - Filter by severity
   - Browse all emergencies

## Need Help?

If you encounter any issues:

1. Make sure all files are properly added to the Xcode project
2. Clean the build folder (⇧⌘K) and rebuild
3. Check that your Xcode and macOS versions meet the requirements
4. Verify all file paths are correct in the project navigator

## Customization

Feel free to customize:

- **Colors**: Modify gradient colors in each view
- **Excuses**: Add more excuses in `ExcuseGenerator.swift`
- **Templates**: Add templates in `AutoReplyTemplate.swift`
- **Emergencies**: Add scenarios in `EmergencyScenario.swift`
- **Icons**: Change SF Symbols icons throughout the app

Enjoy your new procrastination tool! 🎉
