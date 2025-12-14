# OrangeBright - Garmin Watch Face

A vibrant orange-themed watch face for Garmin fenix 8 Solar 51mm.

## Project Structure

```
OrangeBright/
├── manifest.xml              # App metadata and device targets
├── monkey.jungle            # Build configuration
├── developer_key.pem        # Developer signing key
├── icon.png                 # App launcher icon
├── source/                  # Source code
│   ├── OrangeBrightApp.mc  # Main application entry
│   └── OrangeBrightView.mc # Watch face view logic
├── resources/              # Resources
│   ├── resources.xml       # Resource definitions
│   ├── icon.png           # Icon for resources
│   └── strings/
│       └── strings.xml    # Localized strings
└── build/                  # Build output directory
```

## Requirements

### System Requirements
- Garmin Connect IQ SDK 7.3.1 or later (for fenix 8 support, use SDK 7.4.1+)
- Java Runtime Environment (JRE) 8 or later
- OpenSSL (for key generation, if needed)

### SDK Installation

1. **Download SDK:**
   - Visit: https://developer.garmin.com/connect-iq/sdk/
   - Download Connect IQ SDK for your platform (Windows/Mac/Linux)
   - Extract to a location like `/opt/garmin-sdk` or `C:\Garmin\ConnectIQ\SDK`

2. **Add SDK to PATH:**
   
   **Linux/Mac:**
   ```bash
   export PATH=/path/to/connectiq-sdk/bin:$PATH
   ```
   
   **Windows:**
   Add SDK bin directory to your system PATH environment variable

3. **Verify Installation:**
   ```bash
   monkeyc --version
   ```

## Building the Application

### Command Line Build

Navigate to the project directory and run:

```bash
monkeyc -f monkey.jungle -o build/OrangeBright.prg -d fenix8solar51mm -y developer_key.pem
```

### Build Parameters Explained

- `-f monkey.jungle` - Project configuration file
- `-o build/OrangeBright.prg` - Output file path
- `-d fenix8solar51mm` - Target device ID
- `-y developer_key.pem` - Developer signing key

### Alternative Device IDs

If fenix8solar51mm is not available in your SDK version, you can target compatible devices:

```bash
# For fenix 7X Pro (similar 280x280 MIP display)
monkeyc -f monkey.jungle -o build/OrangeBright.prg -d fenix7xpro -y developer_key.pem

# For fenix 6X Pro
monkeyc -f monkey.jungle -o build/OrangeBright.prg -d fenix6xpro -y developer_key.pem
```

To target multiple devices, update `manifest.xml`:

```xml
<iq:products>
    <iq:product id="fenix8solar51mm"/>
    <iq:product id="fenix7xpro"/>
    <iq:product id="fenix6xpro"/>
</iq:products>
```

## Installing on Watch

### Method 1: Using Garmin Express (Recommended)

1. Connect your fenix 8 Solar 51mm to computer via USB
2. Open Garmin Express
3. Click on your device
4. Navigate to "Apps, Widgets & Data Fields"
5. Click "Install Watch Faces"
6. Select `OrangeBright.prg` from the build folder
7. Sync to watch

### Method 2: Using Connect IQ Mobile App

1. Build app and upload to Garmin Connect IQ Store (developer portal)
2. Or use sideload feature in Connect IQ mobile app
3. Send .prg file to phone
4. Open in Connect IQ app
5. Transfer to watch

### Method 3: Direct Copy (Development)

1. Connect watch via USB (appears as USB storage)
2. Navigate to `GARMIN/APPS` folder
3. Copy `OrangeBright.prg` to this folder
4. Safely eject and restart watch

## Features

### Current Features
- **Digital Time Display**: Large, easy-to-read time in orange
- **Date Display**: Day of week, day, and month
- **Seconds Indicator**: Animated circular seconds indicator
- **Orange Theme**: Bright orange colors optimized for visibility
- **Low Power**: Designed for Memory-In-Pixel displays

### Display Specifications
- **Target Device**: fenix 8 Solar 51mm
- **Screen Resolution**: 280x280 pixels
- **Display Type**: Memory-In-Pixel (MIP) - Solar charging compatible
- **API Level**: 5.2

## Customization

### Changing Colors

Edit `source/OrangeBrightView.mc`:

```monkeyc
// Change main color from orange
dc.setColor(Gfx.COLOR_ORANGE, Gfx.COLOR_TRANSPARENT);
// To another color, e.g.:
dc.setColor(Gfx.COLOR_BLUE, Gfx.COLOR_TRANSPARENT);
```

Available colors: `COLOR_RED`, `COLOR_BLUE`, `COLOR_GREEN`, `COLOR_YELLOW`, `COLOR_PURPLE`, `COLOR_PINK`, `COLOR_WHITE`, `COLOR_BLACK`

### Changing Font Sizes

```monkeyc
// Time font
dc.drawText(width / 2, height / 2 - 40, Gfx.FONT_NUMBER_HOT, timeString, Gfx.TEXT_JUSTIFY_CENTER);
// Change FONT_NUMBER_HOT to: FONT_NUMBER_MILD, FONT_NUMBER_MEDIUM, FONT_NUMBER_THAI_HOT

// Date font
dc.drawText(width / 2, height / 2 + 30, Gfx.FONT_SMALL, dateString, Gfx.TEXT_JUSTIFY_CENTER);
// Change FONT_SMALL to: FONT_TINY, FONT_MEDIUM, FONT_LARGE
```

## Testing

### Simulator Testing

```bash
# Run in simulator
monkeydo build/OrangeBright.prg fenix8solar51mm
```

### Device Testing

1. Build the app
2. Transfer to watch via Garmin Express
3. Navigate to watch faces on device
4. Select OrangeBright
5. Test different watch modes (active, sleep, ambient)

## Troubleshooting

### "Invalid device id" Error

**Problem**: SDK doesn't recognize fenix8solar51mm

**Solution**:
1. Update to latest SDK (7.4.1 or newer)
2. Or use compatible device ID (fenix7xpro, fenix6xpro)
3. Check device support: https://developer.garmin.com/connect-iq/compatible-devices/

### Build Fails with "Resource not found"

**Problem**: Missing resource files

**Solution**:
1. Verify all files in `resources/` directory exist
2. Check `resources/resources.xml` references correct files
3. Ensure `icon.png` exists in resources folder

### "Java not found" Error

**Problem**: JRE not installed or not in PATH

**Solution**:
1. Install Java JRE 8 or later
2. Add Java to system PATH
3. Verify: `java -version`

### Watch Face Doesn't Appear

**Problem**: App not properly installed

**Solution**:
1. Verify .prg file was built successfully
2. Check watch has sufficient storage
3. Restart watch after installation
4. Ensure app is signed with valid developer key

## Development

### SDK Documentation
- **API Docs**: https://developer.garmin.com/connect-iq/api-docs/
- **Monkey C Guide**: https://developer.garmin.com/connect-iq/monkey-c/
- **Device Specs**: https://developer.garmin.com/connect-iq/compatible-devices/

### Key Files to Edit

- `source/OrangeBrightView.mc` - Watch face rendering logic
- `manifest.xml` - App metadata and permissions
- `resources/resources.xml` - UI resources
- `monkey.jungle` - Build configuration

### Adding New Features

Example: Add battery indicator

```monkeyc
// In OrangeBrightView.mc, add to onUpdate():
var battery = Sys.getSystemStats().battery;
var batteryString = Lang.format("$1$%", [battery.format("%d")]);
dc.drawText(width / 2, height / 2 + 60, Gfx.FONT_TINY, batteryString, Gfx.TEXT_JUSTIFY_CENTER);
```

## License

This is a sample Connect IQ watch face for educational and personal use.

## Support

For Connect IQ development questions:
- **Forums**: https://forums.garmin.com/developer/connect-iq/
- **Documentation**: https://developer.garmin.com/connect-iq/
- **GitHub**: Search for Connect IQ examples

## Version History

### 1.0.0 (Current)
- Initial release
- Digital time display
- Date display
- Seconds indicator
- Orange theme
- fenix 8 Solar 51mm support

---

**Note**: This watch face is optimized for the fenix 8 Solar 51mm with its 280x280 MIP display and solar charging capability. The orange theme provides excellent visibility while being power-efficient for the solar display technology.
