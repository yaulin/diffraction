# Fraunhofer diffraction from N identical, equally spaced slits.
# Run from this directory with: gnuplot diffraction.gp

# Edit these values, or override them before the script on the command line.
if (!exists("wavelength_nm")) wavelength_nm = 550
if (!exists("slit_width_um")) slit_width_um = 20
if (!exists("slit_spacing_um")) slit_spacing_um = 100
if (!exists("slit_count")) slit_count = 2
if (!exists("angle_range_deg")) angle_range_deg = 4
if (!exists("plot_samples")) plot_samples = 1601
if (!exists("output_file")) output_file = "diffraction.svg"

if (wavelength_nm <= 0 || slit_width_um <= 0 || angle_range_deg <= 0) {
    print "Wavelength, slit width, and angle range must be positive."
    exit
}
if (slit_count < 1 || slit_count > 20 || slit_count != int(slit_count)) {
    print "slit_count must be an integer from 1 to 20."
    exit
}
if (slit_count > 1 && slit_spacing_um <= 0) {
    print "Slit center spacing must be positive for multiple slits."
    exit
}
if (slit_count > 1 && slit_spacing_um < slit_width_um) {
    print "Slit center spacing must be at least the slit width."
    exit
}

pi = acos(-1)
wavelength_um = wavelength_nm / 1000.0
sin_theta(x) = sin(x * pi / 180.0)
beta(x) = pi * slit_width_um * sin_theta(x) / wavelength_um
phase_gamma(x) = pi * slit_spacing_um * sin_theta(x) / wavelength_um
envelope(x) = (abs(beta(x)) < 1e-12 ? 1 : (sin(beta(x)) / beta(x))**2)
array_factor(x) = (slit_count == 1 || abs(sin(phase_gamma(x))) < 1e-12 \
    ? 1 : (sin(slit_count * phase_gamma(x)) / (slit_count * sin(phase_gamma(x))))**2)
intensity(x) = envelope(x) * array_factor(x)

if (slit_count == 1) {
    plot_title = "Single-slit Fraunhofer diffraction"
} else if (slit_count == 2) {
    plot_title = "Double-slit interference with diffraction envelope"
} else {
    plot_title = sprintf("%d-slit grating: interference and diffraction", slit_count)
}

set terminal svg size 900,520 dynamic enhanced font "monospace,12" background rgb "#111111"
set output output_file
set title plot_title textcolor rgb "#eeeeee"
set xlabel "Angle from central axis (degrees)" textcolor rgb "#bbbbbb"
set ylabel "Normalized intensity" textcolor rgb "#bbbbbb"
set xtics textcolor rgb "#bbbbbb"
set ytics textcolor rgb "#bbbbbb"
set border lc rgb "#777777"
set grid lc rgb "#333333" dt 2
set xrange [-angle_range_deg:angle_range_deg]
set yrange [0:1.05]
set samples plot_samples
set style line 1 lc rgb "#66d9d0" lw 2
set style line 2 lc rgb "#ffd166" lw 1 dt 2

if (slit_count == 1) {
    unset key
    plot intensity(x) with lines ls 1 title "Intensity"
} else {
    set key top right textcolor rgb "#bbbbbb"
    plot intensity(x) with lines ls 1 title "Intensity", \
         envelope(x) with lines ls 2 title "Single-slit envelope"
}

unset output
