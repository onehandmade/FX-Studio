# FX Studio (version 2)

A custom live video-effects tool for streaming and recording. It takes your webcam
(or a captured window), applies chainable GPU effects, draws text overlays, plays
sounds, and shows the result in its own window that OBS can capture.

Made by Dani. I am mobility-impaired (in Hungarian: mozgássérült), and I build
game-accessibility tools where game companies don't.

## What's new in version 2

- **More tracking inputs for custom effects:** mouth open, blink, smile and head tilt, turn and nod
  (before, custom effects could only use the eye positions).
- **JavaScript hooks for custom effects:** a custom effect can now draw text and play sounds too.
- **Tracking settings:** new Mouth gain and Blink gain sliders and a live read-out of the tracked values.
- The page and launcher say "v2". The previous version is kept as `fx_studio_v1.html`.

## AI warning

This project was written with the help of an AI (Claude, made by Anthropic). The code was
only partly tested and not on every computer, browser or camera, so it may contain bugs.
Use it at your own risk, keep backups of anything important, and read the code if you want
to know exactly what it does. See **Privacy** below for what does and does not leave your computer.

## Privacy

- **Your camera video stays on your computer.** FX Studio's own code never sends video, pictures or
  tracking data anywhere. Chrome's camera permission lets the page see the camera locally; it does not
  send the video to Google.
- **Everything works offline except Eye tracking.** With Eye tracking off, FX Studio makes no network requests.
- **Eye tracking does contact the internet.** When you switch it on, the page downloads the tracking library
  (from `cdn.jsdelivr.net`) and the face model (from `storage.googleapis.com`, a Google server). That tells those
  servers your internet address, but not what your camera sees. The tracking library is Google's MediaPipe.
  According to Google's MediaPipe terms, it processes camera input on the device and does not send that input to
  Google, but it may contact Google from time to time (for updates) and send usage and performance
  metrics. I could not confirm exactly what the web version sends, so if this matters to you, leave Eye tracking
  off or check it yourself (below).
- **The launcher uses its own Chrome profile.** It is not signed in to a Google account, so your settings in it
  are not synced. Chrome and its updater can still make their own requests, as they always do.
- **Check it yourself:** in the FX Studio window press Ctrl+Shift+I (not F12: while the launcher runs, F12 is its
  quit hotkey), open the **Network** tab, and use the app. You will see every request it makes.

## Files

| File | What it is |
| --- | --- |
| `fx_studio_v2.html` | The tool itself. One file, no install. |
| `fx_studio_v1.html` | The previous version (v1), kept as a backup. You do not need it. |
| `fx_launcher_v2.ahk` | AutoHotkey v2 launcher: opens FX Studio with the camera pre-allowed and adds global hotkeys. |

Keep both files in the same folder. The launcher also creates these:

| Created by the launcher | What it is |
| --- | --- |
| `effects/` | Your saved custom effects, one `.glsl` file each. |
| `fx_effects.js` | Generated from the `effects` folder so the page can load your effects. Do not edit it. |
| `fx_presets.js` | Generated from the preset file you chose in the launcher. Do not edit it. |
| `fx_profile/` | The launcher's own browser profile. |
| `fx_launcher.ini` | Remembers your launcher settings. |
| `fx_launcher_error.log` | Only appears if the launcher hits an error. |

## Quick start (recommended)

1. Install [AutoHotkey v2](https://www.autohotkey.com/) and Chrome or Edge.
2. Double-click `fx_launcher_v2.ahk`.
3. Press **Launch**. FX Studio opens in its own window and starts the camera.
4. In OBS, add a **Window Capture** source and pick the window titled **FX Studio**.
   Do not also add the webcam directly in OBS, because many webcams can only be
   used by one program at a time.

The launcher uses its own browser profile (a `fx_profile` folder next to the script),
so it never touches your normal Chrome or Edge.

The launcher window has three tabs: **Launch**, **Hotkeys** and **Effects**.

### Launch tab

- **Start the camera automatically:** begins capture as soon as the window opens.
- **Start with the control panel hidden:** clean window for recording. Bring the panel back with its hotkey (F10 by default).
- **Browse:** point it at `fx_studio_v2.html` if it is somewhere else.
- **Camera startup settings:** sent to FX Studio every time you press Launch. Each one can also be left on **Page setting**,
  which means "use whatever is set in FX Studio's own camera settings".

| Setting | What it does |
| --- | --- |
| Resolution | 640x480, 1280x720 or 1920x1080. The camera uses the closest it supports. |
| Frame rate | 15, 24, 30 or 60 fps (same note). |
| Mirror | Flips the picture left to right (On/Off). Eye tracking follows the flipped picture. |
| Camera | Part of a camera's name, for example `Logitech`. Empty = the last used or default camera. |
| Preset file | Press **Browse** to pick a presets file (the `fx_presets.json` you get from **Export file** in FX Studio). Its presets are added to FX Studio every time it starts. Empty = none. |
| Preset | Which preset to load when FX Studio starts. After you pick a preset file, its names appear in this list (you can also type a name). Empty = none. |

### Hotkeys tab (global hotkeys, change them any time)

Global hotkeys work while you are in a game. Click a box, press the key or combination you want,
then press **Apply hotkeys**. Delete or Backspace clears a box. **Defaults** puts the original keys back.
Two actions cannot share a key. Your choices are remembered.

| Action | Default key | What it does |
| --- | --- | --- |
| Effect 1 / 2 / 3 | F6 / F7 / F8 | Toggle Camcorder / Cyberpsychosis eye shake / Cyber Psychovision |
| Effect 4 / 5 | none | Toggle the first two custom effects (set a key if you want them) |
| All effects off | none | Switches every effect off at once |
| Burst | F9 | A short boost to the glitch effects, plus sound |
| Show/hide panel | F10 | Shows or hides FX Studio's control panel |
| Next camera | F11 | Switches to the next camera |
| Quit launcher | F12 | Closes FX Studio and quits the launcher |

The launcher sends these keys to the FX Studio window without switching to it.
If a key does not register, click the FX Studio window once and try again.

### Effects tab (saving custom effects)

1. Type a **Name** and write GLSL in the code box (a working example is already there).
   It must define `vec4 fx(vec2 uv)`.
2. Press **Save**. The effect is stored as `effects/<name>.glsl`.
3. Press **Launch**. Every saved effect appears in FX Studio's effect list, after the three
   built-in ones, with a slider for each `uniform float u_name;` you declared.

Other buttons: select a name in the **Saved** list to edit it, **Delete** removes it,
**New** resets the editor to the example, **Folder** opens the `effects` folder
(you can copy `.glsl` files between computers).

If your code has a GLSL error, FX Studio shows the error text under its **New effect** box
and the effect does not appear. Saved effects load switched off, so tick the box to use them.

## Using the HTML file without the launcher

Open `fx_studio_v2.html` in Chrome or Edge from your disk and press **Start**.
Chrome asks for camera permission each time. The camera does not work inside
embedded or hosted copies of the page, so use the local file.

In the page itself:

| Key | Action |
| --- | --- |
| 1 to 9 | Toggle the effect at that position in the list |
| 0 | Switch all effects off |
| Space | Burst |
| H | Hide or show the panel |
| C | Switch to the next camera |

These keys work when the page is focused, except while you are typing in a text box.
The keys are fixed here; to choose your own, use the launcher's Hotkeys tab.

URL options (add to the end of the file address, joined with `&`):
`auto` starts the camera immediately, `clean` hides the panel, `res=1280x720`, `fps=30`,
`mirror=1` (or `0`) and `cam=Logitech` set the camera startup options, and `preset=Stream%20look` loads a saved preset.
Example: `fx_studio_v2.html?auto&res=1920x1080&fps=30&mirror=1&cam=Logitech`.

## The control panel

- **Source:** pick a camera, or **Screen / window capture** (for example a VTuber avatar window). Press **Start**.
  **Next cam (C)** switches to the next camera.
- **Camera settings** (press the button to open):
  - **Resolution** and **Frame rate:** applied when you press Start. If the camera cannot do it, it uses its default and the status line says so.
  - **Mirror image:** flips the picture left to right, instantly.
  - **Start camera when the page opens:** starts capture without pressing Start.
  - **Remember the last camera:** next time it picks the camera you used last.
  The status line under Source shows the real resolution and frame rate the camera is using.
  Settings are remembered in the browser profile, and options from the launcher override them for that run.
- **Eye tracking:** follows your eyes for the eye-shake effect. See below.
- **Volume:** loudness of the built-in sounds.
- **Burst:** same as the Space key.
- **Effects:** tick the box to turn an effect on. Effects run top to bottom, so the order matters.
  Press the **sliders** button under an effect to open its settings. Double-click a slider to reset it.

## Saving your settings and presets

**Settings are remembered automatically.** Every slider (all effects and the tracking settings),
the eye positions and which effects are switched on are saved a moment after you change them
and come back the next time you open FX Studio. Untick **Remember settings between sessions**
in the Presets area to turn this off.

**Presets** let you keep several looks and switch between them:

- Type a name and press **Save** to store the current sliders, eye positions and on/off states.
- Pick a name in the list and press **Load** to bring it back, or **Delete** to remove it.
  To overwrite a preset, pick it (its name fills the box) and press **Save** again.
- **Export file** downloads all presets as `fx_presets.json` (a backup you can move to another computer);
  **Import file** loads such a file and adds its presets.
- In the launcher, press **Browse** next to **Preset file** and choose your exported `fx_presets.json`
  instead of importing it by hand. Its presets are added every time FX Studio starts (a preset with the same
  name as one saved in the browser is replaced by the one from the file). Then pick one in the **Preset** list
  to load it at start.

Everything is stored in the browser profile you use. The launcher keeps its own in the `fx_profile`
folder, so settings made in a normal Chrome window do not appear in the launcher's window.
Camera choices are remembered separately (see the camera settings above). Presets do not change the camera.

## Built-in effects

**1. Camcorder** — a 2005 handheld camcorder look with a blinking REC mark and a date/time stamp.
Options: bleed, noise, vignette.

**2. Cyberpsychosis eye shake** — shakes only the eye area.
Options: shake, twitch rate, RGB split, pupil zoom, iris glow, glow color, eye tint,
eye flicker, tracked size, and manual eye positions and size.

**3. Cyber Psychovision** — glitch vision plus flickering "system overload" messages and a glitch sound on Burst.
Options: intensity, glitch rate, band tear, RGB split, color flash, invert flicker,
scanlines, color, overload text amount.

### Eye tracking

Tick **Eye tracking** to follow your eyes automatically. The first time, it downloads a
face model from the internet (see Privacy above), so you need a connection. It tracks one face. If tracking
fails or is off, the eye effect uses its manual position and size sliders instead.
Use **Tracked size** to make the affected area bigger or smaller.

Press **tracking settings** under the Eye tracking box to tune it (double-click a slider to reset it;
your choices are remembered):

| Setting | What it does |
| --- | --- |
| Smoothing | Higher = steadier, but the effect follows your eyes a little later. |
| Offset X / Y | Nudges the effect sideways or up/down if it sits slightly off your eyes. |
| Detect conf. | Higher = only accepts clear face detections. Lower = finds your face more easily but may jump. |
| Track conf. | Higher = drops the face sooner when unsure. Lower = holds on to it longer. |
| Hold (s) | Keeps the last eye position for this long when the face is lost, before falling back to the manual sliders. |
| Mouth gain | Makes the mouth-open input react more or less (see Extra tracking inputs below). |
| Blink gain | Makes the blink input react more or less. |

The line at the top of the tracking settings shows the live values (mouth, blink, smile, roll, yaw, pitch),
so you can watch them while you adjust the gains.

### Placing the eyes by hand

The manual eye position is used when eye tracking is off (or when it loses your face).
You do not need the sliders to set it:

1. Press **Place eyes** in the panel. Two cyan circles (L and R) appear on the picture.
2. **Drag** a circle to move that eye. **Shift + drag** moves both eyes together.
3. Use the **mouse wheel** to make both circles bigger or smaller.
4. Press **Done placing** when you are finished.

While placing, the effect shows the hand-placed position even if eye tracking is on.
The sliders stay in sync, so you can still fine-tune them. Two more buttons help:
**Copy from tracking** saves where your eyes are right now (with tracking on) as the manual position,
and **Reset eyes** puts the manual position and size back to the defaults.
The solid circle is the full edge of the effect and the dashed circle is where it starts to fade.

## Making your own effects

**In the FX Studio panel:** use the **New effect** box.

1. Type a name and write GLSL in the text box (a working example is already there).
2. Press **Add / update**. Compile errors show right under the box.
3. Every `uniform float u_something;` you declare becomes a slider from 0 to 1.

Available inside your code: `uTex` (the picture), `uRes` (size), `uTime` (seconds),
`uBurst` (0 to 1 burst amount), `uEL` / `uER` (eye centers), `uES` (eye size),
the extra tracking inputs below, `h(float)` and `h2(vec2)` (random numbers) and `hue(float)` (color from 0 to 1).
Your effect must define `vec4 fx(vec2 uv)`.

### Extra tracking inputs (new in v2)

These need **Eye tracking** switched on and are all `0` when no face is tracked.

| Input | Range | Meaning |
| --- | --- | --- |
| `uMouth` | 0 to 1 | How far the mouth is open (jaw). Scaled by **Mouth gain**. |
| `uBlink` | 0 to 1 | How closed the eyes are (both eyes averaged). Scaled by **Blink gain**. |
| `uSmile` | 0 to 1 | How much you smile. |
| `uRoll` | radians | Head tilt. Positive = tilted clockwise as seen on screen. |
| `uYaw` | -1 to 1 | Head turn, approximate. Positive = turned toward the right of the picture. |
| `uPitch` | -1 to 1 | Head nod, approximate. Positive = looking down. |

They use your Smoothing setting and follow Mirror. Example: brighten the picture when you open your mouth.

```glsl
uniform float u_amount;
vec4 fx(vec2 uv){
  vec4 c = texture2D(uTex, uv);
  c.rgb *= 1. + uMouth * u_amount * 2.;
  return c;
}
```

### JavaScript hooks: text and sound for custom effects (new in v2)

Under the GLSL box there is an optional **JavaScript** box (in the launcher's Effects tab too).
Write one object with an `overlay` function (draws on top of the picture) and/or a `sound` function
(runs when you press Burst):

```js
({
  overlay: (o, w, h, t, P, burst, T) => {
    if (T.mouth > 0.4) { o.fillStyle = '#f33'; o.font = '48px monospace'; o.fillText('SCREAM', 60, 100); }
  },
  sound: (S, P) => { S.beep(440, 0.1, 'square', 0.2); S.noise(0.2, 0.15); }
})
```

- `o` is a 2D drawing surface of size `w` by `h`, `t` is the time in seconds, `P` holds your sliders
  (for `uniform float u_amount;` use `P.amount`), `burst` is 0 to 1 and `T` holds the tracking inputs
  (`T.mouth`, `T.blink`, `T.smile`, `T.roll`, `T.yaw`, `T.pitch`, `T.ok`).
- `S.beep(frequency, seconds, 'square'|'sawtooth'|'sine'|'triangle', volume)` and `S.noise(seconds, volume)` make sounds.
- A JavaScript error shows as red text under the box and the effect is not added.
- **Only use JavaScript you trust.** It runs inside FX Studio exactly like any other script, so effects or
  preset files from other people can run their code on your computer. Read it first, as you would any script.
- In the launcher it is saved as `effects/<name>.js` next to `effects/<name>.glsl`.

Effects made in the panel are kept in the browser profile you used (the launcher's own
`fx_profile` folder, or normal Chrome if you opened the file directly). To keep an effect as
a file, paste its code into the launcher's editor and press **Save**.

**In the code:** a comment block at the top of the script in `fx_studio_v2.html` shows how to add
a full effect with sliders, a text overlay and a sound.

## Audio in OBS

Window Capture does not carry the page's sound. In OBS 28 or newer on Windows, add an
**Application Audio Capture** source and choose the FX Studio window. The sound effects
only play on Burst.

## Background removal for VTubers (separate project)

FX Studio can only take a camera or a captured window or screen as its input. It cannot use an OBS
**Game Capture** source, so if your VTuber setup is captured with Game Capture, FX Studio cannot see it
and has no way to remove its background. For background removal, use this OBS plugin instead:

**OBS Background Removal (Portrait Background Removal / Virtual Green-screen):**
<https://github.com/royshil/obs-backgroundremoval>

It works inside OBS and uses a neural network to remove the background from portrait video without a
green screen. Download and usage instructions are on its own page:
<https://royshil.github.io/obs-backgroundremoval/>. I have not tested it together with FX Studio.

> **WARNING - credit:** all credit for background removal goes to the creators and contributors of
> the repository above (Roy Shilkrot, "royshil", and everyone who works on it). It is a separate, free,
> open-source project (GPL-3.0 licensed) and is **not part of FX Studio**. FX Studio is not affiliated
> with it and does not include, copy or modify its code. Please read its license, and support its
> creators if you find it useful (their page has sponsor links).

## Troubleshooting

- **Camera does not start:** close any other program using the webcam (including OBS capturing it directly). Check Windows camera privacy settings.
- **No FX Studio window in OBS:** launch it first, then refresh the Window Capture list.
- **Hotkeys do nothing:** click the FX Studio window once, then try again. Make sure the launcher is still running.
- **Eye tracking failed:** check your internet connection and try again. The manual sliders still work.
- **A saved effect does not show up:** press **Launch** again (effects load when FX Studio starts), and check for red error text under the **New effect** box.
- **Launcher shows an error:** the details are saved in `fx_launcher_error.log` next to the script. Send me that text and I will fix it.
- **Browser warning bar about an unsupported flag:** the launcher now hides it (it uses `--test-type`). It was harmless.
- **Custom effect shows red text under the box:** that is the GLSL compile error. Fix the line it names.
