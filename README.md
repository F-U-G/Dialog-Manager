# Dialog Manager

A dialog manager I built in Godot from scratch.

**This is a work in progress**.

## How It Works

main.gd
- instantiates first level
- calls dialog manager to parse json file that is tied to that level
- the change level function can be called from the level script

global.gd
- signal bus

dialog_manager.gd
- holds json data that is loaded from the level
- start dialog function is what is called when player sends interact signal with an NPC name
- start dialog function also send a signal to ui.gd in order to display npc name and text

ui.gd
- displays text onscreen when receiving a signal from the dialog_manager

level_1.gd
- This level is just an example and can be changed
- Holds NPCs
- The script can call the change level function from main.gd in order to have modular level scenes
- Holds the json file containing all dialog for the NPCs in the level

player.gd
- handles simple player movement
- the interact function is important to this project as it gets the NPC name and sends it via signal bus to the dialog manager

## Features

- [x] Move with WASD
- [x] Interact with E
- [x] Talk to NPCs
- [x] Dialog UI

## Additions Planned

- [ ] Add UI controls for player to talk to NPCs
- [ ] Manage player choices, creating branching dialog paths
