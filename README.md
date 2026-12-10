# liddle-idler

## Requirements

- **[Godot Engine 4.7](https://godotengine.org/download)**: the standard build. The .NET/C# build isn't needed because the project uses GDScript.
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
4. Press **F5** (or the ▶ Play button) to run the project. The main scene is `main.tscn`.

## Notes

- Line endings are normalized to LF using `.gitattributes`. Editor settings come from `.editorconfig`.
- Don't commit the `.godot/` folder. It's a local cache that Godot regenerates.

## ToDo
- make sprite and add to _placeholder folder
- create main menu
- create smithing scene
