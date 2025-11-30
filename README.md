# 🦖 Endless Runner (Chrome Dino Clone)

A high-performance infinite runner game built with **Godot Engine 4.5**. This project replicates the core mechanics of the classic offline browser game while implementing advanced features like parallax scrolling, procedural generation, and dynamic difficulty scaling.

<p align="center">
  <img src="screenshots/start.png" alt="Gameplay Screenshot" width="100%">
  <img src="screenshots/gameplay.png" alt="Gameplay Screenshot" width="100%">
  <img src="screenshots/gameover.png" alt="Game Over Screenshot" width="100%">
</p>

## 🏃 Features

- **Infinite World:** Seamlessly generating terrain using a "leapfrogging" technique (repositioning segments instead of constant instantiation).
- **Dynamic Difficulty:** The game speed increases progressively based on distance traveled.
- **Obstacle Variety:**
  - **Ground:** Cactuses/Rocks (Static obstacles).
  - **Air:** Meteors flying towards the player (Dynamic obstacles).
- **Parallax Background:** Multi-layered background for depth perception.
- **High Score System:** Local saving of the best run distance.

## ⚙️ Technical Highlights

This project focuses on efficient game logic and state management:

- **Leapfrogging Terrain:** Instead of constantly creating and destroying floor tiles (which impacts memory), the game uses one large floor segments that teleport ahead of the player reach its half.
- **Smart Spawning Algorithm:** The obstacle spawner communicates with the game state to prevent "impossible scenarios" (e.g., ensuring a low meteor doesn't spawn immediately after a wide rock).
- **Speed Multiplier Logic:** Obstacle spawn rates are mathematically coupled with the player's movement speed. As the game speeds up, spawn timers are divided by a `speed_multiplier` to maintain consistent gameplay density.
- **Collision Resolution:** Precise hitboxes using `RigidBody2D`, `StaticBody2D` and `CharacterBody2D` interactions.

## 🛠️ Built With

- **Engine:** Godot 4.5
- **Language:** GDScript
- **Version Control:** Git

## 🕹️ Controls

- **Space / Up Arrow:** Jump
- **Enter:** Restart Game (on Game Over screen)

## 🚀 How to Run

1.  Clone this repository.
2.  Import the project folder into **Godot Engine 4.5** (or newer).
3.  Run the project (`F5`).

---

_Created as a learning project to explore procedural generation and infinite loops in Godot._
