# residuals.gp
reset
set grid
set logscale y
set format y "%.0e"

# --- Save PNG ---
set term pngcairo size 1000,600
set lmargin 10
set rmargin 10
set output "residuals_plot.png"

set xlabel "Iteration"
set ylabel "Initial Residual"

plot \
"< grep 'Solving for Ux' log_Allscript | awk '{print $8}' | tr -d ','" using 0:1 title 'Ux' with lines, \
"< grep 'Solving for Uy' log_Allscript | awk '{print $8}' | tr -d ','" using 0:1 title 'Uy' with lines, \
"< grep 'Solving for Uz' log_Allscript | awk '{print $8}' | tr -d ','" using 0:1 title 'Uz' with lines, \
"< grep 'Solving for p' log_Allscript | awk 'NR%3==0 {print $8}' | tr -d ','" using 0:1 title 'p' with lines

unset output

# --- Live window ---
set term qt 3 title "new_komegaSST_1"
set lmargin 10
set rmargin 10
plot \
"< grep 'Solving for Ux' log_Allscript | awk '{print $8}' | tr -d ','" using 0:1 title 'Ux' with lines, \
"< grep 'Solving for Uy' log_Allscript | awk '{print $8}' | tr -d ','" using 0:1 title 'Uy' with lines, \
"< grep 'Solving for Uz' log_Allscript | awk '{print $8}' | tr -d ','" using 0:1 title 'Uz' with lines, \
"< grep 'Solving for p' log_Allscript | awk 'NR%3==0 {print $8}' | tr -d ','" using 0:1 title 'p' with lines

unset logscale

# Loop
pause 10
reread
