# Smart Home Control Panel - Home Assistant Addon

A retro iPad 1 OS-style smart home control panel with carbon fiber theme for managing lights, shades, media players, WebRTC intercom, and security systems through Home Assistant.

![Version](https://img.shields.io/badge/version-1.0.0-blue.svg)
![Architecture](https://img.shields.io/badge/architecture-amd64%20%7C%20aarch64%20%7C%20armhf%20%7C%20armv7%20%7C%20i386-blue.svg)

## Features

- 🏁 **Carbon Fiber Theme** - Sleek dark monochrome design with diagonal weave pattern
- 💡 **Lighting Control** - Vertical brightness sliders with dynamic grid layout
- 🪟 **Shade Management** - Control window coverings and blinds
- 📺 **Media Control** - Volume, input selection, and playback controls
- 📞 **WebRTC Intercom** - Room-to-room video calling with iOS 4 FaceTime-style UI
- 🔒 **Security Panel** - DSC Neo-style alarm control (passcode: 1023)
- 🏠 **Multi-Room Support** - Media Room, Main Room, Master Bedroom, Playroom
- 🔐 **iPad 1 Lockscreen** - Skeuomorphic swipe-to-unlock with shield button
- 🎨 **iOS-Style Animations** - Smooth tab transitions with 350ms fly-in/fly-out effects
- 🔊 **Audio Feedback** - Metallic click sounds, ringtones, and haptic feedback

## Installation

### Method 1: Local Addon (Recommended)

1. **Download the addon files** from this Replit project

2. **Copy to Home Assistant**:
   ```bash
   # On your Home Assistant machine
   mkdir -p /addon_configs/smart-home-control
   
   # Copy all files from home-assistant-addon/ folder to:
   # /addon_configs/smart-home-control/
   
   # Also copy your application files:
   # - client/
   # - server/
   # - shared/
   # - package.json
   # - tsconfig.json
   # - vite.config.ts
   # - tailwind.config.ts
   # - postcss.config.js
   # - drizzle.config.ts
   ```

3. **Install in Home Assistant**:
   - Go to **Settings** → **Add-ons** → **Add-on Store**
   - Click the three dots (⋮) in top right
   - Select **Repositories**
   - Add local path: `/addon_configs/smart-home-control`
   - Refresh the Add-on Store
   - Find "Smart Home Control Panel" in the list
   - Click **INSTALL**

4. **Configure the addon**:
   - Click on the addon
   - Go to **Configuration** tab
   - Set your Home Assistant URL (default: `http://homeassistant.local:8123`)
   - Optionally set allowed IPs for access control
   - Click **SAVE**

5. **Start the addon**:
   - Go to **Info** tab
   - Click **START**
   - Enable **Start on boot** if desired
   - Click **OPEN WEB UI** to access the control panel

### Method 2: Copy Files to Home Assistant Filesystem

If you have SSH access to your Home Assistant:

```bash
# SSH into Home Assistant
ssh root@homeassistant.local

# Create addon directory
mkdir -p /addons/smart-home-control

# Copy files (use scp, rsync, or your preferred method)
# Then follow steps 3-5 from Method 1
```

## Configuration

### Options

| Option | Type | Default | Description |
|--------|------|---------|-------------|
| `homeassistant_url` | string | `http://homeassistant.local:8123` | Your Home Assistant URL |
| `homeassistant_token` | string | _(optional)_ | Long-lived access token (leave empty to use Supervisor API) |
| `allowed_ips` | list | `[]` | IP addresses allowed to access (empty = allow all) |

### Example Configuration

```json
{
  "homeassistant_url": "http://homeassistant.local:8123",
  "homeassistant_token": "",
  "allowed_ips": [
    "192.168.1.100",
    "192.168.1.101"
  ]
}
```

### IP-Based Access Control

To restrict access to specific IP addresses:

1. Go to addon **Configuration**
2. Add IP addresses to `allowed_ips` list
3. Save and restart the addon

**Examples:**
- Home network only: `["192.168.1.0/24"]`
- Specific devices: `["192.168.1.100", "192.168.1.101"]`
- Allow all: Leave empty `[]`

## Usage

### First Time Setup

1. **Access the app**: Navigate to `http://your-ha-ip:5000` or use the **OPEN WEB UI** button
2. **Unlock the screen**: Swipe the shield button to the right
3. **Configure settings**: Click the ⚙️ icon in the header
4. **Set entity IDs**: Configure your light, shade, media player, and security entities
5. **Select room**: Choose your current room from the dropdown

### Room Configuration

Each room supports these tabs:
- **Media Room**: Lighting, Media, Shades, Intercom, Security
- **Main Room**: Lighting, Shades, Intercom, Security
- **Master Bedroom**: Lighting, Shades, Intercom
- **Playroom**: Lighting, Shades, Intercom

### Security Panel

- **Default passcode**: `1023`
- **Alarm entity**: `alarm_control_panel.stamps_residence`
- Supports: Arm Home, Arm Away, Disarm

### Intercom System

- Uses WebRTC for peer-to-peer video calling
- Click a room button to call
- Answer incoming calls with the green button
- End calls with the red button

## Accessing the Control Panel

### Local Network
```
http://homeassistant.local:5000
http://[YOUR_HA_IP]:5000
```

### With Nginx Proxy Manager
If you're using Nginx Proxy Manager, you can set up a custom domain:
1. Create a proxy host pointing to `http://homeassistant.local:5000`
2. Enable SSL with Let's Encrypt
3. Access via your custom domain

## Updating the Addon

When you want to make UI changes:

1. **Edit in Replit** with AI assistance
2. **Download** the updated code
3. **Copy** to Home Assistant addon folder
4. **Restart** the addon from the Home Assistant UI

## Troubleshooting

### Addon won't start
- Check logs in Home Assistant: **Settings** → **Add-ons** → **Smart Home Control Panel** → **Log**
- Verify your Home Assistant URL is correct
- Ensure port 5000 is not used by another service

### Can't connect to Home Assistant
- Verify `homeassistant_url` in configuration
- If using token auth, ensure the token is valid
- Try using Supervisor API (leave token empty)

### Intercom not working
- Check that WebSocket connections are allowed
- Ensure both rooms are on the same network
- Check browser console for WebRTC errors

### IP restrictions not working
- Verify allowed_ips format in configuration
- Check addon logs for IP rejection messages
- Ensure you're accessing from an allowed IP

## Support

For issues or questions:
1. Check the addon logs
2. Review Home Assistant logs
3. Verify entity IDs in settings
4. Ensure Home Assistant connection is working

## Technical Details

- **Port**: 5000
- **Platform**: Node.js + Express + React
- **Database**: In-memory storage (no PostgreSQL required)
- **WebSocket**: Integrated for intercom signaling
- **Build**: Vite for frontend, esbuild for backend

## License

This addon is provided as-is for personal use with Home Assistant.

## Changelog

### Version 1.0.0
- Initial release
- Carbon fiber theme
- Multi-room support
- WebRTC intercom
- Security panel integration
- iOS-style lockscreen
