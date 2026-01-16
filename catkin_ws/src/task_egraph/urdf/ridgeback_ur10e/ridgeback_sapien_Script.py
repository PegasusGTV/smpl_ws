import sapien as sapien
from sapien.utils import Viewer
import numpy as np

# Initialize the SAPIEN Engine
engine = sapien.Engine()



# Create a Simulation Scene
scene = sapien.Scene()
scene.set_timestep(1 / 240.0)
scene.set_ambient_light([0.5, 0.5, 0.5])
scene.add_directional_light([0, 1, -1], [0.5, 0.5, 0.5])

# Add Ground Plane (optional)
#scene.add_ground(altitude=0.0)

# Load the URDF Model
urdf_path = "/home/trevor-stack/Desktop/ridgeback_ur10e/ridgeback_ur10e.urdf"  # Replace with the actual path to your URDF
loader = scene.create_urdf_loader()
cabinet_latch = loader.load(urdf_path)

if cabinet_latch is None:
    print("Failed to load URDF. Please check the file path and contents.")
else:
    print("URDF loaded successfully!")

# Initialize the Viewer
viewer = scene.create_viewer()
viewer.set_scene(scene)

# Set Initial Camera Pose (optional)
viewer.set_camera_xyz(x=-4, y=0, z=2)
    # The rotation of the free camera is represented as [roll(x), pitch(-y), yaw(-z)]
    # The camera now looks at the origin
viewer.set_camera_rpy(r=0, p=-np.arctan2(2, 4), y=0)
viewer.window.set_camera_parameters(near=0.05, far=100, fovy=1)
# Main Simulation Loop
while not viewer.closed:
    scene.step()
    scene.update_render()
    viewer.render()

# Close the Viewer
viewer.close()
