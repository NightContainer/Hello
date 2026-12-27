<div align="center">
   <img width="217" height="217" src="images/icon.png" alt="Hello icon">
</div>

<div align="center">
  <h1><b>Hello</b></h1>
  <p><i>A template for <a href="https://github.com/LiveContainer/LiveContainer">LiveContainer</a> add-ons</i></p>
</div>

# Hello

- Add a tab and a settings page, in one Objective-C file
- Build on Linux with clang and lld: run `build.sh`
- GitHub Actions builds your releases and attaches the package

# Making your own

1. Copy this repository.
2. Change the name and identifier in `Info.plist`, and the page in `luna.json`.
3. Publish a release whose tag is the version, such as `0.1.0`.

## Requirements

- iOS 15 or later
- [LiveContainer nightly](https://github.com/LiveContainer/LiveContainer/releases/tag/nightly)

# Releasing in Luna

To offer it in Luna, you need a source. See [Luna Sources](https://github.com/NightContainer/Luna#luna-sources).

The release's notes are shown under "What's New", as plain text. `MinimumOSVersion` and `UIDeviceFamily` (1: iPhone, 2: iPad) in
`Info.plist` are what it requires. The rest of the page comes from `luna.json`:

| Key | |
| --- | --- |
| `name` | Required |
| `author` | |
| `description` | One line, for lists |
| `longDescription` | For the add-on's page. Can have `**bold**` and `[links](https://example.com)` |
| `banner` | Path of an image in the repository, cropped to 2:1 |
| `wideBanner` | The same for iPad and iPhone in landscape, cropped to 4:1. Without it, they show the middle of `banner` |
| `screenshots` | List of image paths |
