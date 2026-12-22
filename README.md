# Sporting CP 2026/2027 Jerseys Pack (v1.0)

Wear the colours of **Sporting CP** in Vice City — for both **Jason (`JASON 7`)** and **Lucia (`LUCIA 7`)**.

This mod replaces 6 short-sleeve crew-neck T-shirts with the Sporting CP 2026/2027 kit collection:

- **Home 26/27:** classic green & white hoops, white collar and cuffs, Betano front sponsor, Super Bock back sponsor, 120 back-neck detail, gold name and number `7`
- **UCL 26/27 Alternate:** gold base with black piping, sleeve patches, sponsors, black name and number `7`
- **Strike 26/27 120th Anniversary:** forest green with metallic gold logos, sponsors, name and number `7`
- True-to-life Nike Swoosh and Sporting CP crest sizing
- Right-side-up sleeve patches and clean back-neck alignment
- Zero baked studio wrinkles; aspect-compensated separately for Jason and Lucia

## Previews

| Jason (`JASON 7`) | Lucia (`LUCIA 7`) |
| :---: | :---: |
| ![Jason 3D Preview](previews/jason_3d_sheet.png) | ![Lucia 3D Preview](previews/lucia_3d_sheet.png) |

## Download

Download the ready-to-use **`SportingCP_26-27_Jerseys_v1.0.zip`** from the **[Releases](../../releases/latest)** page. It already includes `Setup.cmd`, `Setup.ps1`, the textures, and `vicerpf` v0.9.6.

> **No game files are included.** Setup uses `vicerpf` to pack the mod non-destructively into your port's `mods\rpf\` folder only. Original game archives are never touched.

## Requirements

- GTA VI PC port with game build **1.0.2.1**
- **`vicerpf` mod loader (`vicerpf_mods.dll`)** — `Setup.cmd` downloads it for you from GitHub (SHA-256 verified) if missing, or grab it manually from [vicerpf-modloader releases](https://github.com/0x000NULL/vicerpf-modloader/releases)
- **`vicerpf` 0.9.6** — already included in the Release ZIP (if running from raw repo files instead, download it from [vicerpf releases](https://github.com/0x000NULL/vicerpf/releases))
- Tested on **VODKA**. `vicerpf` mods are known to load under **VIctory**, **larp**, and **Darner**, though this pack has not been tested on all of them yet.
- Does **not** require VISE or ViceHook.
- **Optional (recommended):** [ViceLiving](https://github.com/search?q=ViceLiving+GTA+6&type=repositories) — adds an in-game **Boutique** phone app so you can buy and equip all 6 shirts without driving to a store.

## Installation (Automatic — `Setup.cmd`)

1. **Close the game.**
2. **Download and extract** the entire `SportingCP_26-27_Jerseys_v1.0.zip` from [Releases](../../releases/latest) to any folder. *Do not run Setup from inside the ZIP.*
3. Double-click **`Setup.cmd`**, type **`1`**, and press **Enter**.
4. Setup automatically scans for your port folder (`vodka.exe`, `larp.exe`, `victory.exe`, `darner.exe`):
   - If **1 port** is found, it asks `[Y/n]` to confirm.
   - If **2 or more ports** are found, it shows a numbered list so you pick which one to use (plus a manual browse option).
   - If **none** are found, a folder picker opens automatically.
5. Select your **game folder** (the folder containing `game_scarlett_master.exe`).
6. If `vicerpf_mods.dll` is missing, Setup asks to download it from GitHub. Type **`y`**.
7. Wait ~1–2 minutes for `vicerpf` to pack the files into `<YourPort>\mods\rpf\`.
8. Start the game and equip the shirts listed below.

If Windows asks *"Do you want to run this file?"*, click **Run**.

## Installation (Manual — No `.cmd`)

If you prefer not to run `Setup.cmd`:

1. Close the game and extract `SportingCP_26-27_Jerseys_v1.0.zip` from [Releases](../../releases/latest).
2. Make sure `vicerpf_mods.dll` is inside `<YourPort>\mods\`:
   ```text
   tools\vicerpf.exe mod loader --mods "<YourPort>\mods"
   ```
3. From inside the extracted folder, run:
   ```text
   tools\vicerpf.exe mod install "<YourGameFolder>" "." --mods "<YourPort>\mods"
   ```
   *(If your game build differs from `1.0.2.1`, append `--force`.)*
4. Confirm `vicerpf` outputs:
   ```text
   data.rpf: 1 files -> ...\mods\rpf\data.rpf
   data/ttdb/peds/decorations_0_3.ttpf: 1 files -> ...
   data/ttdb/peds/decorations_1_3.ttpf: 3 files -> ...
   data/ttdb/peds/decorations_2_3.ttpf: 1 files -> ...
   data/ttdb/peds/decorations_3_3.ttpf: 4 files -> ...
   installed Sporting CP 26-27 Jerseys
   ```

> If you keep a clean/unmodded port alongside a modded one, only point `--mods` to your modded port's `mods` folder.

## Which Jerseys to Select In-Game

Menus keep the original GTA VI item names. Find them at any clothing store or safehouse wardrobe under **`TOPS -> T-SHIRTS`**.

> **Fastest way:** Use the **ViceLiving** mod's **Boutique** phone app: `iFruit Phone -> Next Page -> Boutique -> T-Shirts & Tops`.

### Jason (`JASON 7`)

| Kit | In-Game Item |
| :--- | :--- |
| **Home 26/27** (Green & White Hoops) | `MID Strike Twice T-Shirt` (Black / Classic Blue / Dark Green) |
| **UCL 26/27 Alternate** (Gold & Black) | `Adorn Desert Race T-Shirt` (Burgundy) |
| **Strike 26/27 120th Anniversary** (Forest Green & Gold) | `Adorn Desert Race T-Shirt` (White) |

### Lucia (`LUCIA 7`)

| Kit | In-Game Item |
| :--- | :--- |
| **Home 26/27** (Green & White Hoops) | `Falco Ammunition T-Shirt` (White) |
| **UCL 26/27 Alternate** (Gold & Black) | `Falco Ammunition T-Shirt` (Ruby Red) |
| **Strike 26/27 120th Anniversary** (Forest Green & Gold) | `Handgun Diversity T-Shirt` (White) |

## Where Installed Files Go

After installation, `vicerpf` writes rebuilt archives strictly inside:

```text
<YourPort>\mods\rpf\data.rpf
<YourPort>\mods\rpf\data\ttdb\peds\decorations_0_3.ttpf
<YourPort>\mods\rpf\data\ttdb\peds\decorations_1_3.ttpf
<YourPort>\mods\rpf\data\ttdb\peds\decorations_2_3.ttpf
<YourPort>\mods\rpf\data\ttdb\peds\decorations_3_3.ttpf
```

Check `<YourPort>\mods\vicerpf_mods.log` after launch to confirm all archives loaded cleanly.

## Uninstall

- **Automatic:** Close the game, double-click **`Setup.cmd`**, and type **`2`**.
- **Manual:**
  ```text
  tools\vicerpf.exe mod uninstall "<YourGameFolder>" "Sporting CP 26-27 Jerseys" --mods "<YourPort>\mods"
  ```

## Known Limitations

- The store and wardrobe still show the original GTA VI shirt names and tiles.
- Conflicts only with other mods that overwrite `data.rpf/data/decoration_presets.zmt` or the exact same texture hashes inside `decorations_0_3..3_3.ttpf`.

## Credits

- **vicerpf** by Ethan Aldrich (MIT License): https://github.com/0x000NULL/vicerpf
- **Mod loader** (`vicerpf_mods.dll`): https://github.com/0x000NULL/vicerpf-modloader

## Disclaimer

This is a fan-made mod for personal use. It is not affiliated with or endorsed by Sporting Clube de Portugal, Nike, Betano, or Super Bock. All logos and trademarks belong to their respective owners.

---

portwatch-verify-7gmopxpouxr4
