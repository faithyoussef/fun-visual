import turtle
import random
import sys
import time

# Configuration for the drawing environment
SCREEN_WIDTH = 800
SCREEN_HEIGHT = 800
MAX_DEPTH = 5  # Controls the complexity of the recursion


def get_random_color():
    """Generates a random hex color code."""
    r = lambda: random.randint(0, 255)
    return f'#{r():02x}{r():02x}{r():02x}'


def draw_starburst_branch(t, length, angle, depth):
    """
    Recursively draws a branch of the fractal Starburst pattern.
    t: turtle object
    length: length of the current branch segment
    angle: base angle for rotation
    depth: current recursion level
    """
    if depth > MAX_DEPTH:
        return

    # Base color for the current depth level
    t.color(get_random_color())
    t.pensize(MAX_DEPTH - depth + 1)  # Thicker lines near the center

    # Draw the main segment
    t.forward(length)

    # Calculate new angle for the next branches
    # We branch out into two directions
    branch_angle_1 = angle + random.randint(20, 40)
    branch_angle_2 = angle - random.randint(20, 40)

    # Calculate new length (shorter for subsequent branches)
    new_length = length * random.uniform(0.6, 0.8)

    # --- Recursive Calls ---

    # Save current state (position and heading)
    current_pos = t.pos()
    current_heading = t.heading()

    # Branch 1
    t.right(branch_angle_1)
    draw_starburst_branch(t, new_length, angle, depth + 1)

    # Restore state
    t.up()
    t.goto(current_pos)
    t.setheading(current_heading)
    t.down()

    # Branch 2
    t.left(branch_angle_2)  # Note: Since we use right(A) then setheading, we adjust the angle directly.
    draw_starburst_branch(t, new_length, angle, depth + 1)

    # Restore state
    t.up()
    t.goto(current_pos)
    t.setheading(current_heading)
    t.down()


def generate_visuals():
    """Initializes the drawing environment and starts the fractal generation."""

    # Setup the screen
    screen = turtle.Screen()
    screen.setup(SCREEN_WIDTH, SCREEN_HEIGHT)
    screen.bgcolor("black")
    screen.title("Fun Starburst Fractal Art")

    # Setup the turtle
    t = turtle.Turtle()
    t.speed(0)  # Fastest speed for drawing
    t.hideturtle()
    t.up()
    t.goto(0, 0)
    t.down()

    # --- Draw the main pattern ---

    initial_length = 150
    num_initial_spokes = 12

    # Draw multiple spokes radiating from the center
    for i in range(num_initial_spokes):
        t.up()
        t.goto(0, 0)  # Always start from the center
        t.down()

        # Set the starting direction for the spoke
        t.setheading(i * (360 / num_initial_spokes))

        # Draw the main branch for the current spoke
        draw_starburst_branch(t, initial_length, 0, 1)

    # Keep the window open until manually closed
    screen.mainloop()


if __name__ == "__main__":
    # Check if we are running in an environment that supports graphics (e.g., not a server terminal)
    # The canvas environment typically supports turtle
    try:
        generate_visuals()
    except turtle.Terminator:
        # Handles graceful exit if the user closes the window
        pass
    except Exception as e:
        print(f"An error occurred during drawing: {e}")
