# PV_REM_simulink

## Project Overview

This project involves the simulation of a photovoltaic (PV) system connected to a three-phase grid, utilizing the Energetic Macroscopic Representation (EMR) formalism. It is designed for the study of control strategies applied to renewable energy integration.

## Features

- **System Simulation**: Includes Simulink models (`.mdl` and `.slx` files) representing the PV panels, grid connection, and associated control logic.
- **Initialization**: The `init_PV_REM.m` script sets up the simulation environment, including:
  - Transformation matrices for control.
  - Three-phase grid parameters.
  - Building power consumption profiles.
  - PV panel characteristics (SOLAREX MSX-83).
- **Data**: Contains `data_pv.mat` with specific data for the photovoltaic components.

## Context

Originally developed for the M2 PIE course (2020-2021), this project focuses on the "Energetic Macroscopic Representation for Control" (Représentation Energétique Macroscopique en vue de la commande).
