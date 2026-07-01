# Super Ultra Mega Shader

A beautiful, cinematic fantasy-realism shader pack for Minecraft Java Edition 1.21.1 with full Iris shader loader support.

## Features

✨ **Visual Enhancements**
- Dynamic sun and moon lighting with realistic color transitions
- Soft real-time shadows with smooth penumbra
- Volumetric fog and atmospheric scattering
- Realistic water with reflections, waves, and subtle caustics
- Beautiful skies, sunsets, sunrises, and nighttime lighting
- Bloom and HDR tone mapping
- Ambient occlusion and improved indirect lighting
- Rain and wet-surface effects
- Color grading and exposure control

⚙️ **Performance**
- 4 configurable quality presets: Low, Medium, High, Ultra
- Scalable for mid-range and high-end PCs
- In-game shader options for toggling major effects
- Optimized GLSL shader code

## Installation

### Requirements
- Minecraft Java Edition 1.21.1
- [Iris Shaders](https://irisshaders.net/) (latest version)
- Fabric Loader

### Steps
1. Download and install Fabric Loader for Minecraft 1.21.1
2. Install the latest Iris mod from the Iris website
3. Extract this shader pack to `.minecraft/shaderpacks/`
4. Launch Minecraft and select this shader in Video Settings > Shaders
5. Configure shader options to your preference

## Configuration

### Quality Presets
- **Low**: Minimal performance impact, essential effects only
- **Medium**: Balanced visuals and performance
- **High**: High-quality visuals with good performance
- **Ultra**: Maximum visual fidelity (requires powerful GPU)

### In-Game Options
Toggle these effects in the shader options menu (Ctrl+R in-game):
- Shadow Quality
- Volumetric Fog Intensity
- Water Reflections
- Bloom Strength
- Ambient Occlusion
- Rain Effects
- Wet Surface Effects

## File Structure

```
super-ultra-mega-shader/
├── shaders/
│   ├── core/
│   │   ├── composite.fsh
│   │   ├── composite.vsh
│   │   ├── composite1.fsh
│   │   ├── composite1.vsh
│   │   ├── final.fsh
│   │   ├── final.vsh
│   │   ├── gbuffers_textured.fsh
│   │   ├── gbuffers_textured.vsh
│   │   ├── gbuffers_terrain.fsh
│   │   ├── gbuffers_terrain.vsh
│   │   ├── gbuffers_water.fsh
│   │   ├── gbuffers_water.vsh
│   │   ├── shadow.fsh
│   │   └── shadow.vsh
│   └── lib/
│       ├── common.glsl
│       ├── lighting.glsl
│       ├── water.glsl
│       ├── atmosphere.glsl
│       ├── shadows.glsl
│       ├── fog.glsl
│       └── util.glsl
├── shaders.properties
├── README.md
└── LICENSE
```

## Performance Tips

- Start with Medium preset and adjust to your system
- Reduce shadow distance for better performance
- Disable volumetric fog for low-end systems
- Use Low preset on mid-range systems

## System Requirements

**Minimum (Low preset)**
- GPU: GTX 960 or equivalent
- VRAM: 2GB
- CPU: i5-6600K or equivalent

**Recommended (Medium/High presets)**
- GPU: RTX 2060 or equivalent
- VRAM: 4GB
- CPU: i7-8700K or equivalent

**High-End (Ultra preset)**
- GPU: RTX 3070 or better
- VRAM: 6GB+
- CPU: i9-9900K or better

## Compatibility

- Minecraft Java Edition 1.21.1
- Iris Shaders (latest)
- Fabric Loader
- OptiFine **not supported** (use Iris instead)

## Art Style

This shader pack aims for a fantasy-realism aesthetic:
- Natural, balanced colors without oversaturation
- Smooth, cinematic feel
- Atmospheric depth and clarity
- Realistic lighting and shadows
- Immersive environmental effects

## License

This shader pack is provided as-is for personal use. All code is original and free to modify for personal use.

## Credits

Developed for Minecraft 1.21.1 using Iris Shaders and GLSL.

## Support

For issues or suggestions, please create an issue on GitHub.

---

**Enjoy your enhanced Minecraft experience!** ✨
