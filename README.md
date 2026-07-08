# The Running Edge - Garmin Watch Face

<div align="center">

![The Running Edge Watch Face](./docs/screenshot.png)

**A powerful, motivation-driven watch face for Garmin fitness devices**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](./LICENSE)
![Version](https://img.shields.io/badge/version-0.0.1-blue.svg)

[Download from Garmin IQ Store](https://apps.garmin.com/apps/3e23d696-97c0-458b-8747-eff655de86d4) • [Support](#support) • [Contributing](#contributing)

</div>

---

## About

**The Running Edge** is an open-source Garmin Connect IQ watch face designed for runners and fitness enthusiasts. Built with a minimalist aesthetic and bold typography, it combines functional time display with motivational messaging to keep you focused on your goals.

### Key Features

- ⏱️ **Clear Time Display** - Large, easy-to-read digital time with custom Impact Italic font
- 🎯 **Motivational Messaging** - Daily inspiration with "#CONQUER CONSISTENCY" tagline
- 🏔️ **Custom Logo** - Distinctive mountain-inspired The Running Edge branding
- 🎨 **Elegant Design** - Black background with vibrant blue accents for maximum readability
- ⚡ **Optimized Performance** - Lightweight and battery-efficient for all-day wear

## Installation

### From Garmin IQ Store (Easiest)

1. Open the **Garmin Connect IQ** app on your smartwatch
2. Browse to **Watch Faces** → **The Running Edge**
3. Tap **Install**

[View on Garmin IQ Store](https://apps.garmin.com/apps/3e23d696-97c0-458b-8747-eff655de86d4)

### From Source (Developers)

1. Clone this repository:
   ```bash
   git clone https://github.com/corcronje/garmin-the-running-edge.git
   cd garmin-the-running-edge
   ```

2. Install [Garmin SDK](https://developer.garmin.com/connect-iq/overview/) and [MonkeyC](https://developer.garmin.com/connect-iq/programmers-guide/)

3. Build the project:
   ```bash
   monkeyc -o TheRunningEdge.prg -w -y private.key -m manifest.xml
   ```

4. Deploy to your Garmin device using Garmin Connect IQ app

## Project Structure

```
├── source/                    # MonkeyC source code
│   ├── TheRunningEdgeApp.mc   # Application entry point
│   ├── TheRunningEdgeDelegate.mc  # Event handling
│   └── TheRunningEdgeView.mc  # UI rendering
├── resources/                 # Application resources
│   ├── fonts/                 # Custom fonts (Impact Italic)
│   ├── drawables/             # Logo and graphics
│   └── strings/               # Localized strings
├── manifest.xml               # Application metadata
└── monkey.jungle              # Build configuration
```

## Development

### Requirements

- Garmin Connect IQ SDK
- MonkeyC compiler
- Git (for contributing)

### Building Locally

```bash
# Build debug version
monkeyc -o build/TheRunningEdge.prg -w -y private.key -m manifest.xml

# Run on simulator (optional)
monkeydo build/TheRunningEdge.prg
```

### Architecture

The watch face is built using Garmin's standard MVC pattern:

- **Model** (`TheRunningEdgeApp.mc`) - Manages application state and logic
- **View** (`TheRunningEdgeView.mc`) - Renders UI elements on screen
- **Delegate** (`TheRunningEdgeDelegate.mc`) - Handles system events and user input

## Roadmap

We're continuously improving The Running Edge. Planned features for upcoming releases:

- [ ] Multiple color themes (dark mode, high contrast)
- [ ] Customizable motivational messages
- [ ] Step counter display
- [ ] Heart rate zone visualization
- [ ] GPS track recording integration
- [ ] Battery percentage indicator
- [ ] Multi-language support

Contributions and feature suggestions are welcome! See [Contributing](#contributing) section below.

## Compatibility

- ✅ Garmin Fenix 5/5S/5X
- ✅ Garmin Fenix 6/6S/6X
- ✅ Garmin Forerunner 245/245M
- ✅ Garmin Forerunner 645/645M
- ✅ Garmin Vivoactive 3/4
- ✅ Most modern Garmin fitness watches with Connect IQ support

For a complete list of compatible devices, visit the [Garmin IQ Store page](https://apps.garmin.com/apps/3e23d696-97c0-458b-8747-eff655de86d4).

## Contributing

We welcome contributions from the community! Whether it's bug reports, feature suggestions, or code improvements, your input helps make The Running Edge better.

### How to Contribute

1. **Fork** this repository
2. **Create** a feature branch (`git checkout -b feature/AmazingFeature`)
3. **Commit** your changes (`git commit -m 'Add some AmazingFeature'`)
4. **Push** to the branch (`git push origin feature/AmazingFeature`)
5. **Open** a Pull Request

### Development Guidelines

- Follow Garmin's [MonkeyC Style Guide](https://developer.garmin.com/connect-iq/programmers-guide/)
- Keep commits atomic and well-documented
- Test on multiple Garmin devices if possible
- Update documentation for new features

## License

This project is licensed under the **MIT License** - see the [LICENSE](./LICENSE) file for details.

The MIT License allows you to use, modify, and distribute this software freely, even for commercial purposes, as long as you include the original license and copyright notice.

## Support

### Getting Help

- 📧 **Email Support**: [cor@phpweb.co.za](mailto:cor@phpweb.co.za)
- 🐛 **Report Issues**: [GitHub Issues](https://github.com/corcronje/garmin-the-running-edge/issues)
- 💬 **Discussions**: [GitHub Discussions](https://github.com/corcronje/garmin-the-running-edge/discussions)

### Troubleshooting

**Watch face won't install?**
- Ensure your Garmin device is connected via Garmin Connect IQ app
- Verify your device is compatible (see [Compatibility](#compatibility) section)
- Check that you have sufficient storage space on your device

**Time display shows incorrectly?**
- Verify your Garmin device's system time is set correctly
- Restart the watch face by uninstalling and reinstalling

**Performance issues?**
- Clear the Garmin Connect IQ cache
- Restart your Garmin device
- Contact support with device model and issue details

## Acknowledgments

- Built with [Garmin Connect IQ SDK](https://developer.garmin.com/connect-iq/overview/)
- Inspired by the running and fitness community
- Thanks to all contributors and testers

## About the Developer

The Running Edge was created to bring a premium watch face experience to the Garmin community. For inquiries or collaborations, reach out to [cor@phpweb.co.za](mailto:cor@phpweb.co.za).

---

**Ready to conquer consistency? Download The Running Edge today from the [Garmin IQ Store](https://apps.garmin.com/apps/3e23d696-97c0-458b-8747-eff655de86d4).**

Made with ❤️ for runners everywhere.
