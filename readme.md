# Godot Drag and Drop Toppings Demo

A simple Godot 4 project that demonstrates drag-and-drop functionality for creating toppings on a canvas. The project allows users to drag their mouse across the screen to place toppings that appear with random rotations at the mouse position.

## Files Structure

- `Main.gd`: Main script handling drag detection and topping creation
- `gambar.tscn`: Scene file containing the topping prefab (not included in this demo)

## Technical Details

- Uses Godot 4.x
- Implements InputEventScreenDrag for touch/mouse drag detection
- Utilizes RandomNumberGenerator for random rotation values
- Includes basic resource cleanup on exit

## Usage

1. Run the scene in Godot
2. Click and drag your mouse across the screen
3. Watch as toppings appear along your drag path with random rotations


[!Godot Drag And Drop Toppings]](https://youtu.be/FkX7bjWAb58)

## Customization

You can modify the rotation range in the `_on_area_2d_input_event` function to change how much the toppings rotate.
