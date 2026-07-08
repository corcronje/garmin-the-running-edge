# The Running Edge - Watch Face Starter

This project is ready to use in VS Code with the Garmin Monkey C extension.

## 1) Open the project

Open this folder in VS Code:

- ~/Projects/Garmin/TheRunningEdge

## 2) One-time checks

Run these commands from the Command Palette:

1. Monkey C: Verify Installation
2. Monkey C: Generate a Developer Key
3. Monkey C: Edit Products

For Edit Products, select the device(s) you want to target.

## 3) Run in simulator

1. Open any file in source/ (for example source/TheRunningEdgeView.mc)
2. Run without debugging (Cmd+F5)
3. Choose a target device when prompted

## 4) Project layout

- manifest.xml: App metadata and target devices
- monkey.jungle: Build project entry
- source/TheRunningEdgeApp.mc: App bootstrap
- source/TheRunningEdgeView.mc: Main watch face drawing logic
- source/TheRunningEdgeDelegate.mc: Input/event delegate
- resources/strings/strings.xml: App display strings

## 5) What to edit first

Edit source/TheRunningEdgeView.mc:

- formatTime(now): controls time format
- formatBattery(): battery text display
- onUpdate(dc): rendering layout and colors

## 6) Build for a real watch

1. Connect Garmin watch by USB
2. Command Palette -> Monkey C: Build for Device
3. Pick your watch model
4. Copy generated PRG into GARMIN/APPS on the watch

## 7) Important

Back up your developer key file in at least one safe location.
You must use the same key for future updates of the same app.

## 8) Next upgrades (recommended)

- Add step count and distance panel
- Add color themes and settings
- Add low-power rendering mode
- Test on both AMOLED and MIP devices
