# Quick Installation Guide

## Prerequisites
- Home Assistant installed (any installation method)
- SSH or file access to your Home Assistant machine
- Port 5000 available (or configure a different port)

## Installation Steps

### Step 1: Package the Addon

On this Replit, run the package script:

```bash
bash home-assistant-addon/package-addon.sh
```

This creates a ready-to-install folder in `addon-package/smart-home-control/`

### Step 2: Download the Package

Download the entire `addon-package/smart-home-control/` folder to your computer.

### Step 3: Copy to Home Assistant

Choose one method:

**Method A: Via SSH**
```bash
# Replace with your HA IP address
scp -r smart-home-control root@192.168.1.xxx:/addons/
```

**Method B: Via Samba/File Share**
1. Access your HA via network share
2. Navigate to `/addons/` folder
3. Copy the `smart-home-control` folder there

**Method C: Via Terminal & Addon**
1. Install "Terminal & SSH" or "File Editor" addon in HA
2. Upload files through the file browser
3. Place in `/addons/smart-home-control/`

### Step 4: Install in Home Assistant

1. Open Home Assistant web interface
2. Go to **Settings** → **Add-ons** → **Add-on Store**
3. Click the **three dots (⋮)** in the top right corner
4. Select **Repositories**
5. Click **Add** and enter: `/addons/smart-home-control`
6. Click **Add** to save
7. Close the repositories dialog
8. Refresh the page or scroll to find "Smart Home Control Panel"
9. Click on it and click **INSTALL**

### Step 5: Configure

1. After installation, go to the **Configuration** tab
2. Set your Home Assistant URL (default: `http://homeassistant.local:8123`)
3. Optionally add allowed IPs for access restriction
4. Click **SAVE**

### Step 6: Start the Addon

1. Go to the **Info** tab
2. Click **START**
3. Wait for it to start (check the **Log** tab if needed)
4. Enable **Start on boot** (recommended)
5. Click **OPEN WEB UI** to access your control panel!

## Access the Control Panel

### Local Access
```
http://homeassistant.local:5000
http://YOUR_HA_IP:5000
```

### Initial Setup
1. Swipe the shield to unlock
2. Click the ⚙️ settings icon
3. Configure your entity IDs
4. Select your room
5. Start controlling your smart home!

## Troubleshooting

### Addon won't start
- Check the **Log** tab for errors
- Verify port 5000 is not in use
- Ensure Home Assistant URL is correct

### Can't access the web UI
- Verify the addon is running (green icon)
- Check your firewall settings
- Try accessing via IP instead of hostname

### Connection to Home Assistant fails
- Verify the URL in configuration
- Try leaving the token empty (uses Supervisor API)
- Check Home Assistant is running and accessible

## Updating

To update after making changes in Replit:

1. Run `bash home-assistant-addon/package-addon.sh` again
2. Download the new package
3. Copy to `/addons/smart-home-control/` (overwrite existing)
4. In HA, go to addon and click **Restart**

## Need Help?

Check the full README.md for detailed documentation, configuration options, and advanced features.
