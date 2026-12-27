# liddle-idler

## Requirements

- **[Godot Engine 4.7.2](https://godotengine.org/download/archive/4.7.2-stable/)**: the standard build. The .NET/C# build isn't needed because the project uses GDScript.
- **[Git](https://git-scm.com/downloads)**: to clone the repo and contribute.
- A GPU/driver that supports **OpenGL 3.3 / OpenGL ES 3.0**. The project uses the *Compatibility* renderer, so most hardware will work.

## Setup

1. Clone the repository:
   ```sh
   git clone <repo-url>
   cd liddle-idler
   ```
2. Open Godot 4.7. In the Project Manager, click **Import** and select the `project.godot` file in the cloned folder.
3. Click **Import & Edit**. Godot imports the assets on first open, which creates the `.godot/` folder. Git ignores that folder.

## Workflow

1. Run a git fetch to see if there's any new changes from remote and git pull to pull in the latest changes (or just run git pull and if there's nothing new, it'll do nothing)
   ```sh
   git fetch
   git pull
   ```
2. Make changes
3. Check what files were changed
   ```sh
   git status
   ```
   If you made a wrong change or don't want to keep your changes, you can do a reset
   ```sh
   git reset --hard
   ```
4. Add changes to be committed to remote (use the relevant one)
   ```sh
   git add -u
   git add -A
   ```
5. Commit changes with a meaningful message
   ```sh
   git commit -m "meaningful message here"
   ```
6. Push changes to remote
   ```sh
   git push
   ```

## Notes

- Line endings are normalized to LF using `.gitattributes`. Editor settings come from `.editorconfig`.
- Don't commit the `.godot/` folder. It's a local cache that Godot regenerates.

## Design Notes

- Art style could be lived-in urban futuristic space

## ToDo
- Create a scene for selling
- Create a scene for customization
- Update scenes inside of viewport look better/fit better within the window
- Create shared game state — This keeps ore, currency, and upgrades independent of individual scenes and prevents resource loss when screens change.
- Implement saving and offline progression — This preserves player progress between sessions and adds value for an idle game.
- Separate mining economy from visuals — This allows mining rules to continue independently of the visible scene and keeps gameplay logic separate from animations.
- Validate mining pulse settings — This prevents invalid exported values from causing negative tween durations or inconsistent mining behavior.
- Improve hub screen lifecycle — This prevents navigation from unexpectedly resetting or losing mining and other screen state.
- Make mining UI resolution-responsive — This keeps the interface usable across different window sizes and resolutions.
- Remove unused lifecycle callbacks — This simplifies scripts and avoids unnecessary per-frame processing.
- Replace hardcoded scene paths — This makes scene transitions easier to configure and reduces maintenance risk.
- Build buying, selling, and upgrading systems — This turns current placeholders into the core gameplay loop.
- Add focused game tests — This catches regressions and verifies that idle-game systems behave predictably.
