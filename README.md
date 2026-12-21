# The Thomson problem

**PHYS 410 · University of British Columbia · Raishar Shayan**

[Full project write-up (PDF)](writeup.pdf) · [Charge evolution (AVI)](video/charges.avi) · [Energy survey](data/survey.dat) · [Equivalence classes](data/ecsurvey.dat)

How do identical charges arrange themselves when they repel one another but cannot leave the surface of a sphere? I simulated their motion in MATLAB with a centred finite-difference scheme and damping. I tracked the potential energy as the charges settled and compared the symmetry of the resulting configurations for 2 to 60 charges.

## Twelve charges on a sphere

| Final configuration from the energy run | Last time step of the video run |
| --- | --- |
| ![Twelve charges distributed on the unit sphere](images/Final-Config.webp) | ![Twelve charges at time 10 in a separate simulation](images/FinalFinalConfig.webp) |

The two runs start from independently randomized positions. In the energy plot below, the potential energy drops rapidly, rises briefly, then settles near 49.17 as the oscillations decay.

![Potential energy versus time for twelve charges](images/pevt.webp)

## Energy and symmetry

For each charge, I sorted its distances to all other charges. I grouped charges whose lists agreed to within $10^{-5}$ in every entry. The group sizes show how many charges share the same distance pattern.

| Charges | Final potential energy | Equivalence class sizes |
| ---: | ---: | :--- |
| 4 | 3.6742346142 | 4 |
| 6 | 9.9852813742 | 6 |
| 12 | 49.1652530576 | 12 |
| 16 | 92.9116553025 | 12 + 4 |
| 18 | 120.0844674475 | 8 + 8 + 2 |
| 32 | 412.2612746505 | 20 + 12 |

All 12 charges share one distance pattern. For 18 charges, the same test separates them into two groups of eight and one pair. The survey records the energy reached in each run. Damping can bring the system to a local minimum, so a run alone cannot establish the global minimum.

## Four-level convergence test

For four charges, I compared the first charge’s x coordinate at levels 10, 11, 12 and 13. Both plots use the same differences between successive resolutions.

| Scaling factor 2 | Scaling factor 4 |
| --- | --- |
| ![Scaled differences nearly coincide for a factor of two](images/rho2.webp) | ![Scaled differences diverge in amplitude for a factor of four](images/rho4.webp) |

The curves agree more closely with a factor of 2, indicating approximately first-order convergence. One possible explanation is the starting step. I set the first two positions equal, omitting the acceleration term that can remain even when the initial velocity is zero.

## Run in MATLAB

Set the repository root as the current folder. Start with `test_charges` for a three-charge example. Each script runs independently.

| Command | Output |
| --- | --- |
| `test_charges` | Initial and final energies, equivalence classes and an energy plot |
| `plotv` | Twelve-charge energy curve, animation and final configuration |
| `convtest` | Both convergence plots |
| `survey` | New `survey.dat` and `ecsurvey.dat` files for 2–60 charges |
| `Video` | A new `charges.avi` using MATLAB VideoWriter |

The scripts use [charges.m](charges.m) for the simulation, [charges_plot.m](charges_plot.m) for playback and [charges_video.m](charges_video.m) for recording. The randomized runs can differ from the saved results. Running from the repository root keeps new outputs separate from the originals in `data/` and `video/`.
