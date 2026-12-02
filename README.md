# Named Shortcut

Adds "Create desktop shortcut" to the right-click menu. Apps get a desktop icon named after the app (or a copy of their Start menu shortcut); other files and folders get a shortcut with just their name.

Windows 10/11, .NET Framework 4.8 (built in). A single portable `NamedShortcut.exe`, signed with Azure Artifact Signing.

## Download

Get `NamedShortcut.exe` from [Releases](../../releases).

## Build

Install the .NET SDK (`winget install Microsoft.DotNet.SDK.8`), then run `src/build.bat`.

## Release

In GitHub: **Actions → Release → Run workflow**, enter a version such as `1.0.1`. The workflow builds, signs and publishes `NamedShortcut.exe`.
