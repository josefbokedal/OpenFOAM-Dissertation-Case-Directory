# probes.gp
reset
set grid
set format y "%.0f"

# Detect probes
UFILES = "< sed 's/[()]//g' postProcessing/ProbeMonitoring/*/U 2>/dev/null"
PFILES = "< cat postProcessing/ProbeMonitoring/*/p 2>/dev/null"
VFILES = "< sed 's/[()]//g' postProcessing/ProbeMonitoring/*/vorticity 2>/dev/null"

stats UFILES using 0 nooutput
ncols = STATS_columns
nProbes = (ncols > 1) ? int((ncols-1)/3) : 0

# --- Save PNG ---
set term pngcairo size 1000,1200
set output "probes_plot.png"
set lmargin 10
set rmargin 10
set multiplot layout 3,1

set title "(a)"
set xlabel "Time [s]"
set ylabel "U [m/s]"
plot for [i=0:nProbes-1] UFILES using 1:(sqrt(column(2+i*3)**2 + column(3+i*3)**2 + column(4+i*3)**2)) \
     title sprintf("P%d",i) with lines

set title "(b)"
set ylabel "p [Pa]"
plot for [i=0:nProbes-1] PFILES using 1:(column(2+i)) title sprintf("P%d",i) with lines

set title "(c)"
set ylabel "|Vorticity|"
plot for [i=0:nProbes-1] VFILES using 1:(sqrt(column(2+i*3)**2 + column(3+i*3)**2 + column(4+i*3)**2)) \
     title sprintf("P%d",i) with lines

unset multiplot
unset output

# --- Live window ---
set term qt 1 title "new_komegaSST_1"
set lmargin 10
set rmargin 10
set multiplot layout 3,1

set title "(a)"
set xlabel "Time [s]"
set ylabel "U [m/s]"
plot for [i=0:nProbes-1] UFILES using 1:(sqrt(column(2+i*3)**2 + column(3+i*3)**2 + column(4+i*3)**2)) \
     title sprintf("P%d",i) with lines

set title "(b)"
set ylabel "p [Pa]"
plot for [i=0:nProbes-1] PFILES using 1:(column(2+i)) title sprintf("P%d",i) with lines

set title "(c)"
set ylabel "|Vorticity|"
plot for [i=0:nProbes-1] VFILES using 1:(sqrt(column(2+i*3)**2 + column(3+i*3)**2 + column(4+i*3)**2)) \
     title sprintf("P%d",i) with lines

unset multiplot

# Loop
pause 10
reread
