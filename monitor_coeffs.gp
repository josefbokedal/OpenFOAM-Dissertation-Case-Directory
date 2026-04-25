# forces.gp
reset
set grid
set format y "%.0f"

FORCEFILES = "< cat postProcessing/dragForce/*/coefficient.dat 2>/dev/null"

# --- Save PNG ---
set term pngcairo size 1000,800
set output "coefficients_plot.png"
set lmargin 10
set rmargin 10
set multiplot layout 2,1

set title "(a)"
set xlabel "Time"
set ylabel "Coefficient"
plot FORCEFILES using 1:2 title "Cd" with lines

set title "(b)"
set xlabel "Time"
set ylabel "Coefficient"
plot FORCEFILES using 1:5 title "Cl" with lines

unset multiplot
unset output

# --- Live window ---
set term qt 2 title "new_komegaSST_1"
set lmargin 10
set rmargin 10
set multiplot layout 2,1

set title "(a)"
set xlabel "Time"
set ylabel "Coefficient"
plot FORCEFILES using 1:2 title "Cd" with lines

set title "(b)"
set xlabel "Time"
set ylabel "Coefficient"
plot FORCEFILES using 1:5 title "Cl" with lines

unset multiplot

# Loop
pause 10
reread
