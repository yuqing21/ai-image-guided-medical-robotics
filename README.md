# AI- and Image-Guided Robotics for Medical Applications

![Geomagic Touch lab demonstration in Unity](geomagic-touch-preview.gif)

[Download the full 39-second demonstration (MP4)](https://github.com/yuqing21/ai-image-guided-medical-robotics/raw/refs/heads/main/geomagic-touch-demo.mp4)

**We connected a Geomagic Touch to Unity and used the physical stylus to probe three virtual materials.** Most recorded force traces levelled off near **3.3 N**. When the initial bone setting made contact feel jerky, we rescaled the material parameters and tested the stylus again. The table shows the actual Unity settings before and after tuning.

| Virtual material | Stiffness, initial → final | Damping, initial → final |
| --- | ---: | ---: |
| Fat | 0.055 → 0.055 | 0.20 → 0.05 |
| Muscle | 0.331 → 0.100 | 0.60 → 0.70 |
| Bone | 0.667 → 0.750 | 0.02 → 0.02 |

These are normalized Unity settings. In the final scene, bone had the highest stiffness and muscle the highest damping. The 3.3 N plateau limited how much we could infer about material differences at larger indentations.

## From the stylus to a force–position curve

Our three-person team paired each tip position with the force reported by the haptic device. We extended the Unity C# logger to record the three position and three force components, skipped samples where all force components were zero, and cross-checked the CSV against the Unity console. We then plotted force along the indentation axis against tip position for both sets of material settings. A few spikes coincided with missing force samples and should be treated as recording artefacts.

Before the lab, we compared the displacement of three mass–spring–damper models under a unit step in force. The figure below reproduces that MATLAB exercise from the parameter values in our report appendix. It shows simulated displacement. The 3.3 N plateau above comes from the separate hardware experiment.

![Simulated displacement over five seconds for the fat, muscle and bone presets under a unit step in force](model-response.png)

[Run the MATLAB model](model-response.m) with MATLAB and Control System Toolbox. The original lab submission included a Unity project, a MATLAB script, a ten-page report and a video demonstration.

## Robot motion and visual feedback

| Coursework | What I worked on |
| --- | --- |
| Robot kinematics and control | Modelled the six-joint FAZE4 arm using Denavit–Hartenberg parameters and MATLAB forward and inverse kinematics. The Unity exercise used a virtual pick-and-place scene. |
| Segmentation and tracking | Calibrated a camera at a fixed working distance to convert image coordinates into millimetres. Tracked a real object in 2D and used the measurements to update a virtual object's pose in Unity. The assessed result covers camera integration and target updates. End-effector tracking accuracy was not established. |

## Research proposal

Our team proposed an adaptive lower-limb exoskeleton for people with incomplete spinal cord injuries. The design used EMG feedback to adjust assistance to the user's movement. We outlined how to evaluate the approach against conventional assistance in preclinical tests. This was the course's research proposal.

## Credits

Yuqing Liu, MSc Robotics, University of Twente. The haptics experiment and exoskeleton proposal were group work with Anouk Bakker and Thirza de Groot. The course was *AI- and Image-Guided Robotics: From Theory to Medical Applications* (2024–25). Haptics settings and observations above come from Tables 2–3 and Section 5 of our 24 March 2025 report.
