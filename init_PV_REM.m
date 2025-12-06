%% init_PV_REM.m
% Programme d'initialisation pour le Bureau d'Etude
% M2 PIE 2020-2021
% Représentation Energétique Macroscopique en vue de la commande
% BE : Simulation d’un système photovoltaïque raccordé au réseau triphasé
% Programme réalisé par Clément MAYET le 05/02/2019
% Dernière modification réalisé par Clément MAYET le 28/10/2020

%% RAZ
clear all; clc;

% Computation time (s)
Comp_time = 240;         % 1h = 10s (24h) accélérée par 360;
% Step (sample) time (s)
Step_time = 2e-4;

%% Matrices de transformations

Kvu= [1 0 -1;                   % matrice de tranformation v -> u (u=[Kvu]*v)
     0 1 -1];                   % avec u=[u13, u23] et v=[vs1n, vs2n, vs3n]
     	    
Kuv=(1/3)*[2 -1;-1 2;-1 -1];    % matrice de transformation u-> v (v=[Kuv]*u)
                                % avec u=[u13, u23] et v=[vs1n, vs2n, vs3n]

Kii=[1 0 0;0 1 0];              % matrice de transformation des courants
                                % de i=[is1, is2, is3] vers i=[is1, is2]

Kij=[1 0; 0 1; -1 -1];          % matrice de transformation des courants
                                % de i=[is1, is2] vers i=[is1, is2, is3]

%% Définition du réseau triphasé
% Tension composée efficace (V)
U_res = 230;

%% Bâtiment
% Puissance active consommée (W) en fonction du temps (s)
P_cons_bd_p = [200 250 190 180 185 195 400 1000 6200 6000 8100 1000 500 1100 7300 2100 600 400 500 700 1250 6500 2100 1600 1000 700];
P_cons_bd_t = [0 1 2 3 4 5 6 7 8 8.5 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24]*Comp_time/24;
% Cos Phi (déphasage courant/tension)
Cos_Phi_bd = 0.83;

%% Panneaux Photovoltaïques SOLAREX MSX-83
load data_PV;
% Nombre de panneaux en séries
Npv_s = 4;
% Nombre de panneaux en parallèles
Npv_p = 15;

%% Filtre PV - Condensateur
Cpv = 220e-6;
Rpv_C = 10e3;

%% Filtre PV - Inductance
Lpv = 20e-3;
Rpv_L = 50e-3;

%% Hacheur élévateur ("Boost")
n_boost = 0.98; 

%% Onduleur
n_onduleur = 0.98; 

%% Bus continu
Cbus = 5e-3;
Rbus = 10e3;

%% Filtre réseau
Lf = 0.2e-3;
Rf = 0.1;

%% Inversion filtre réseau (Correcteur PI)
Kp_i_sys = 0.5;  
Ki_i_sys = 100;

%% Inversion du bus DC (correcteur PI)
Kp_i_bus = 0.5; 
Ki_i_bus = 100; 

%% Inversion filtre PV - Inductance (Correcteur PI)
Kp_pi_pv = 0.98;
Ki_pi_pv = 0.98; 

%% Inversion du filtre PV - Condensateur (Correcteur PI)


%% Affichage de fin d'initialisation
disp(' ');
disp('**********************************************');
disp('*** Initialisation des paramètres terminée ***');
disp('**********************************************');
disp(' ');