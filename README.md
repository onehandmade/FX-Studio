# FX Studio v3

Live video effects for a webcam (or a screen/window capture) that run in a browser page, plus a launcher that opens it, gives you global hotkeys and lets you save your own effects. Made by Dani for use with OBS.

Written with the help of an AI (Claude). It may contain bugs.

## Files

| File | What it is |
|---|---|
| `fx_studio_v3.html` | The effects page (WebGL). Everything runs locally on your PC. |
| `fx_launcher_v3.ahk` | The launcher (AutoHotkey v2). Opens the page, hotkeys, window mode, custom effects, offline model download. |

The launcher creates these next to itself the first time you use the related feature: `fx_launcher.ini` (settings), `effects\` (your saved custom effects), `fx_effects.js` and `fx_presets.js` (generated for the page), `fx_profile\` (its own browser profile) and `mediapipe\` (offline models).

## Requirements

- Windows, with Chrome or Edge installed.
- [AutoHotkey v2](https://www.autohotkey.com/) (to run the launcher).
- A webcam, or use the "Screen / window capture" source.

## Quick start

1. Put both files in one folder.
2. Double-click `fx_launcher_v3.ahk`.
3. On the **Launch** tab press **Launch**. FX Studio opens in its own window with the camera already allowed.
4. In OBS add a **Window Capture** source and pick the "FX Studio" window.

You can also open `fx_studio_v3.html` directly in Chrome, but the camera permission and the offline models work best through the launcher.

## Effects

Toggle with the checkboxes or the number keys (1 to 9). Every effect has its own sliders; double-click a slider to reset it.

1. **Camcorder**: tape look with bleed, noise, vignette, softness, saturation, warm tint, scanlines, tape wobble, tracking band, compression blocks and an optional REC / battery / date overlay (slider: 0 off, 1 on).
2. **Cyberpsychosis eye shake**: twitching, RGB split, pupil zoom and iris glow on the eyes. Works with eye tracking or with eye positions you place by hand.
3. **Cyber Psychovision**: glitch bands, RGB split, color flashes, invert flicker, scanlines and overload text. Space (Burst) makes it stronger and plays a sound.
4. **Webcam 2005**: low-resolution, soft, banded, grainy early-webcam look.
5. **Background remove**: finds you in the picture and replaces everything else.
6. and up: your own custom effects.

### Background remove

- Default result: you on a solid green background. In OBS add a **Chroma Key** filter to the FX Studio source to make the green transparent. (A window capture cannot carry real transparency, which is why it works this way.)
- Sliders: Cutoff, Edge softness, Edge feather, Mask smoothing, Background blur, Background brightness, Solid color amount, Color hue / saturation / brightness. Set Solid color amount to 0 to blur or dim the background instead of replacing it.
- The first time you switch it on it loads a model. If it cannot load, the effect switches itself off and the status line tells you why.

## Page keys

| Key | Action |
|---|---|
| 1 to 9 | Toggle effect 1 to 9 |
| 0 | All effects off |
| Space | Burst |
| H | Show / hide the control panel |
| C | Next camera |

The page also has: camera and source selection, camera settings (resolution, frame rate, mirror, start automatically, remember last camera), eye tracking and its settings, volume, presets (save, load, delete, export and import a file) and a live GLSL effect editor.

## Launcher

**Launch tab**
- FX Studio file, start the camera automatically, start with the panel hidden.
- **Window**: *Normal app window*, *Fill the screen (maximized)*, or *Fill the screen, title bar hidden*. For the last one, "Bar px" is the height of the title bar that gets pushed off the top edge (default 32; adjust if a sliver shows).
- Camera startup settings: resolution, frame rate, mirror, camera name (part of its name), preset file and preset.
- Buttons: **Launch**, **Close FX Studio**, **About**, **Fill / restore** (puts the window back to its old size at any time) and **Download offline models**.

**Hotkeys tab** (global, they work while you are in a game; click a box, press the key, press Apply)

| Action | Default |
|---|---|
| Effect 1, 2, 3 | F6, F7, F8 |
| Effect 4, Effect 5 | not set |
| All effects off | not set |
| Burst | F9 |
| Show / hide panel | F10 |
| Next camera | F11 |
| Fill screen on/off | not set |
| Quit launcher | F12 |

**Effects tab**: write and save custom GLSL effects (plus optional JavaScript for a text overlay and sound). Each `uniform float u_name;` becomes a 0 to 1 slider. Press Launch to load saved effects. Custom effects start at number 6 in the list.

## Offline use (optional)

The camera and effects never leave your PC. The eye tracker and Background remove use MediaPipe models, which can load from the internet or from local files.

1. In the launcher press **Download offline models** once. This saves the files into a `mediapipe` folder next to the HTML.
2. In FX Studio open *tracking settings* and set **Model files**:
   - **Auto**: offline files first, online if they are missing (default)
   - **Offline only**: never uses the internet
   - **Online only**

## Window modes and OBS

- Browser fullscreen was removed on purpose; "Fill the screen" only resizes the window, and **Fill / restore** or the hotkey always puts it back.
- Chrome and Edge draw their own title bar, so it cannot be removed from outside. "Title bar hidden" pushes it off the top of the screen. If you prefer a normal window, add a **Crop/Pad** filter in OBS and crop about 30 px from the top.

## Troubleshooting

- **Camera error**: start it with the launcher, close other programs using the camera, and check the browser did not block it.
- **Eye tracking or Background remove fails**: check the status line. For offline mode make sure `mediapipe\` sits next to the HTML (run the download once).
- **A hotkey does nothing**: click the FX Studio window once, and make sure two actions do not share the same key.
- **The launcher shows an error**: details are saved in `fx_launcher_error.log` next to it.

## Disclaimer

FX Studio is an independent fan project made by Dani. It is not affiliated with, endorsed by or sponsored by any of the companies or projects named here, and it uses no secret or private access to any of them.

- The external tools and services it can use or load are not mine and belong to their owners: MediaPipe and its models (Google), Chrome (Google), Edge (Microsoft), OBS Studio, AutoHotkey and jsDelivr.
- The effect names and looks (for example the cyberpsychosis effect) are only inspired by games and media. They are not official content and use no original assets. All trademarks, names and rights belong to their respective owners.
- No infringement and no harm to anyone is intended. If a rights holder has a concern, please contact me and I will fix it.
- The software is provided as is, without warranty.

## About

Made by Dani. I am mobility-impaired (in Hungarian: mozgássérült), and I build game-accessibility tools where game companies don't.
