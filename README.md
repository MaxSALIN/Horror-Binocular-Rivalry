# Horror Binocular Rivalry

## Project Description

This project is a VR horror experience developed with Godot Engine. It explores the use of binocular rivalry to create ghost-like visual effects by presenting different colors to each eye.

The project combines virtual reality, interactive environments, and experimental visual effects to create an immersive horror experience.

## Project Structure

This section describes the organization of the project and the purpose of each folder.

### Asset/
Contains all the assets used to build and decorate the haunted house.

- **Furniture/** – Contains all the furniture assets used in the scene.
- **Interactible/** – Contains the wooden door asset.
- **Light/** – Contains all the lighting assets.

### BinoRival/
Contains the shaders and algorithms used to implement binocular rivalry, including the algorithm responsible for generating a second color.

- **OtherBinoRival/** – Contains alternative implementations and different versions of the binocular rivalry system developed during the project.

### Interactions/
Contains the interactive objects used in the scene.

- Includes the **door** and the **light switch**, along with their associated interaction logic.

### Level/
Contains the main level used for the horror experience.

- **Block/** – Contains the initial blockout of the level, representing the map layout without textures or detailed assets.
- **Textured/** – Contains the textured version of the level, as well as the scripts responsible for spawning and managing ghosts in the scene.

### Models/
Contains the 3D models used in the project, particularly the ghost model, along with the different ghost scenes and their associated behaviors.

### Player/
Contains the player scene and its associated scripts and components.

### Prototype/
An archive of previous project files and experimental implementations. These files were used to test ideas and develop prototypes throughout the project and are kept for reference purposes.

### Textures/
Contains all the textures used by the project's assets and environments.

### XR/
Contains the XR-related components, including the VR camera setup and the scripts responsible for handling player interactions in the virtual environment.

## Requirements

To run and experience the project, the following software and hardware are recommended.

### Software
- **Godot Engine** – The project was developed using Godot Engine 4.7. Use the same version as the one used during development to ensure compatibility.
- **OpenXR** – Required to enable VR functionality and communicate with compatible XR headsets.
- **XR Runtime** – A compatible OpenXR runtime must be installed and configured on your computer.

### Hardware
- **VR Headset** – An OpenXR-compatible VR headset is required to experience the project in virtual reality. The HMD used was Meta Quest 3 (260YC5ZG5B08DX, purple dot).
- **Computer** – A computer capable of running Godot and rendering a 3D environment in VR.

## How to Run

### 1. Open the Project
1. Download or clone the project repository.
2. Launch the Godot Engine Project Manager.
3. Select **Import** and navigate to the project folder.
4. Select the `project.godot` file to import the project.
5. Open the project.

### 2. Run in Desktop Mode
1. Open the project in Godot.
2. Navigate to the main scene.
3. Press **F6** to run the current scene or **F5** to run the main project scene.

### 3. Run in VR Mode
1. Connect your VR headset to your computer.
2. Make sure your OpenXR runtime is running and properly configured.
3. Make sure the project is configured to use OpenXR.
4. Ensure that the XR interface is successfully initialized by the project.
5. Launch the main scene using **F5**.
