# Super Ultra Mega Shader - Installation Guide

## Prerequisites

Before installing this shader pack, make sure you have:

1. **Minecraft Java Edition 1.21.1**
   - Purchase from minecraft.net if you don't have it
   - Ensure you're running the correct version

2. **Fabric Loader**
   - Download from [fabric.net](https://fabricmc.net/)
   - Install for Minecraft 1.21.1
   - Follow the installation instructions on their website

3. **Iris Shaders Mod**
   - Download from [irisshaders.net](https://irisshaders.net/)
   - Get the version compatible with Fabric and Minecraft 1.21.1
   - Place the JAR file in your `.minecraft/mods/` folder

## Step-by-Step Installation

### Step 1: Install Java and Minecraft

1. Make sure you have Java 17+ installed
2. Launch Minecraft 1.21.1 at least once
3. This creates the `.minecraft` folder in your user directory

### Step 2: Install Fabric Loader

1. Go to https://fabricmc.net/
2. Download the installer for Minecraft 1.21.1
3. Run the installer
4. Select "Install client"
5. Click "Install"

### Step 3: Install Iris Shaders

1. Go to https://irisshaders.net/
2. Download the JAR for Minecraft 1.21.1
3. Copy the JAR file to `.minecraft/mods/`
4. Launch Minecraft through the Fabric profile
5. Verify Iris is loaded (check Mods menu)

### Step 4: Install the Shader Pack

**Option A: Using the Release ZIP**
1. Download the latest release from GitHub
2. Extract to `.minecraft/shaderpacks/`
   - Path: `%APPDATA%\.minecraft\shaderpacks\` (Windows)
   - Path: `~/Library/Application Support/minecraft/shaderpacks/` (macOS)
   - Path: `~/.minecraft/shaderpacks/` (Linux)
3. Launch Minecraft
4. Go to Video Settings → Shaders
5. Click "Shader Packs" folder to verify it's there
6. Select "Super Ultra Mega Shader" from the list
7. Click "Apply"

**Option B: Manual Installation**
1. Clone or download this repository
2. Copy the entire folder to `.minecraft/shaderpacks/`
3. Rename if needed to `super-ultra-mega-shader`
4. Follow steps 3-7 above

### Step 5: Configure Shader Options

1. Launch Minecraft with the shader enabled
2. Press `Ctrl + R` to open shader options
3. Adjust settings to your preference:
   - Start with your desired quality preset
   - Toggle effects on/off as desired
   - Adjust intensities based on your GPU

## Troubleshooting

### Shader won't load
- Verify Iris is installed and working
- Check that the folder structure is correct
- Ensure `shaders.properties` exists in the root
- Look for errors in the Minecraft log file

### Poor performance
- Lower the quality preset in shader options
- Reduce shadow distance
- Disable volumetric fog
- Lower bloom radius and strength
- Check your render distance (set to 12-16 for good balance)

### Colors look wrong
- Press Ctrl+R and adjust saturation
- Try adjusting exposure
- Check color grading options
- Verify your monitor is properly calibrated

### Shadows are blocky
- Increase shadow quality setting
- Adjust shadow distance to cover less area
- Enable shadow softness option

### Water looks flat
- Verify WATER_WAVES is enabled in options
- Check that water reflection quality is set correctly
- Try adjusting wave strength

## File Locations

**Windows:**
```
C:\Users\[YourUsername]\AppData\Roaming\.minecraft\shaderpacks\
```

**macOS:**
```
~/Library/Application Support/minecraft/shaderpacks/
```

**Linux:**
```
~/.minecraft/shaderpacks/
```

## System Requirements

**Minimum (Low Preset):**
- GPU: NVIDIA GTX 960 / AMD R9 290
- VRAM: 2GB
- CPU: Intel i5-6600K / AMD Ryzen 5 1600
- Render Distance: 8-12 chunks
- FPS Expected: 60-100 FPS

**Recommended (Medium/High Presets):**
- GPU: NVIDIA RTX 2060 / AMD RX 5700
- VRAM: 4GB
- CPU: Intel i7-8700K / AMD Ryzen 7 2700X
- Render Distance: 16-24 chunks
- FPS Expected: 60-120 FPS

**High-End (Ultra Preset):**
- GPU: NVIDIA RTX 3070 / AMD RX 6800
- VRAM: 6GB+
- CPU: Intel i9-9900K / AMD Ryzen 9 3900X
- Render Distance: 24-32+ chunks
- FPS Expected: 60-144 FPS

## Updating

To update to a newer version:
1. Download the latest release
2. Back up your old shader folder (optional)
3. Replace the old folder with the new one
4. Launcher will detect the update automatically

## Performance Optimization Tips

1. **Render Distance:** 12-16 blocks optimal for balanced performance
2. **Max Framerate:** Set to 120 FPS or your monitor's refresh rate
3. **Chunk Loading:** Lower if experiencing lag spikes
4. **Entity Distance:** Set to 75% for better performance
5. **Biome Blend:** Set to 4 for good balance
6. **Mip Map Levels:** 2-4 for balanced quality and performance

## Uninstalling

To remove the shader:
1. Go to `.minecraft/shaderpacks/`
2. Delete the `super-ultra-mega-shader` folder
3. Select a different shader or none in Video Settings
4. Launcher will revert to vanilla rendering

## Support

For issues or feature requests:
1. Check this troubleshooting guide
2. Review GitHub issues
3. Create a new issue with:
   - Your system specs
   - Minecraft version
   - Iris version
   - Shader settings
   - Error messages (from launcher log)

## Resources

- [Iris Shaders Documentation](https://docs.irisshaders.net/)
- [Fabric Wiki](https://fabricmc.net/)
- [Minecraft Java Launcher Help](https://help.minecraft.net/)

---

**Enjoy your enhanced Minecraft experience!** ✨
