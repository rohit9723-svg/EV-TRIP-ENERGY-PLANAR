clc;
clear;

% -----------------------------------
% EV Trip Energy Planner
% -----------------------------------

disp('EV Trip Planner')
disp('---------------')

% Inputs
battery_capacity = input('Enter Battery Capacity (kWh): ');
SOC = input('Enter Current SOC (%): ');
efficiency = input('Enter Vehicle Efficiency (km per kWh): ');
trip_distance = input('Enter Trip Distance (km): ');

% Available energy
available_energy = (SOC/100) * battery_capacity;

% Energy required for trip
energy_required = trip_distance / efficiency;

% Remaining energy
remaining_energy = available_energy - energy_required;
remaining_SOC = (remaining_energy / battery_capacity) * 100;

disp(' ')
disp(['Energy Required = ', num2str(energy_required), ' kWh'])
disp(['Remaining SOC after trip = ', num2str(remaining_SOC), ' %'])

% Decision
if remaining_energy >= 0
    disp('Trip is POSSIBLE')
else
    disp('Trip is NOT possible - Please charge')
end