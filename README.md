# The Thomson problem

**Raishar Shayan · PHYS 410 · University of British Columbia**

Where do identical charges settle when they repel one another but cannot leave the surface of a sphere? I simulated systems of 2 to 60 charges in MATLAB and compared their final energies with tabulated minima.

## Energy survey

![Difference between simulated and reference energies for 2 to 60 charges, with the largest gap at 54 charges](images/energy-gap.png)

For 12 charges, the simulation reached **49.1652530576**, matching the reference value to nine decimal places. The largest gap in the survey occurred at 54 charges, where the final energy exceeded the reference by **0.011726**.

A small gap can be hard to see on a plot of total energy because the energy grows rapidly with the number of charge pairs. The figure shows the difference directly. A zero at the precision of the table does not prove that the configuration is a global minimum.

[View all 59 results](data/Thomson_all_data.csv) · [Reference energies](https://en.wikipedia.org/wiki/Thomson_problem)

## Numerical method

I initialized the charges at random positions on a unit sphere and evolved their motion with a damped finite-difference scheme. After each update, I normalized the position vectors to keep the charges on the surface. The energy counts each pair once.

$$
V = \sum_{i<j} \frac{1}{|\mathbf r_i-\mathbf r_j|}
$$

Damping lets the charges settle into a local minimum. Different starting positions can lead to different final arrangements.

## Reproduce the comparison

Run this from the project root in MATLAB to find the largest energy gap in the saved survey.

```matlab
results = readtable('data/Thomson_all_data.csv');
[gap, index] = max(results.Delta_V);
fprintf('N = %d, energy gap = %.9f\n', results.N(index), gap)
```

The simulation uses `charges.m`. To compare the geometry around two charges, the code sorts their distances to all other charges and compares the lists with a tolerance of $10^{-5}$.
