# Fraunhofer Diffraction with Gnuplot

A standalone Gnuplot script for visualising far-field diffraction from one slit, two slits, or an equally spaced multi-slit grating. It draws the interference pattern and, for multiple slits, the single-slit diffraction envelope.

## Requirements

- Gnuplot with the SVG terminal

No Python packages, web server, or external data files are required.

## Quick start

From this directory, run:

```sh
gnuplot diffraction.gp
```

The default settings produce `diffraction.svg`: a double-slit pattern for 550 nm light, 20 µm slit width, 100 µm center spacing, and an angular range of ±4°.

Choose a different number of slits or output filename on the command line:

```sh
gnuplot -e "slit_count=1; output_file='single-slit.svg'" diffraction.gp
gnuplot -e "slit_count=5; output_file='five-slit.svg'" diffraction.gp
```

The default plot is also included as [`examples/double-slit.svg`](examples/double-slit.svg).

## Parameters

The script defines editable defaults at the top. They can also be set with `gnuplot -e` before the script name.

| Parameter | Default | Meaning |
| --- | ---: | --- |
| `wavelength_nm` | 550 | Wavelength of monochromatic light, in nanometres |
| `slit_width_um` | 20 | Width of each slit, in micrometres |
| `slit_spacing_um` | 100 | Center-to-center slit spacing, in micrometres |
| `slit_count` | 2 | Number of slits, from 1 to 20 |
| `angle_range_deg` | 4 | Half-width of the plotted angle range, in degrees |
| `plot_samples` | 1601 | Number of samples used to draw the curves |
| `output_file` | `diffraction.svg` | Output SVG filename |

For one slit, `slit_count=1` and the slit-spacing parameter is unused. For two or more slits, center spacing must be at least the slit width.

## Model

For wavelength `λ`, slit width `a`, center spacing `d`, slit count `N`, and angle `θ`, the normalized intensity is

```text
I(θ) = sinc²(β) [sin(Nγ) / (N sin γ)]²
β = πa sin(θ) / λ
γ = πd sin(θ) / λ
```

Here `sinc(β) = sin(β)/β`, with its limiting value of 1 at `β=0`. For a single slit, the array factor is 1. The dashed curve for multiple slits shows the single-slit envelope.

This is the scalar Fraunhofer far-field model for identical, equally illuminated slits. It does not model near-field propagation, slit imperfections, polarization, or partial coherence.

## License

No software license is declared yet. Choose a license before publishing the repository on GitHub.
