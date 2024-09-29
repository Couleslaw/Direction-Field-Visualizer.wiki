### Entering the differential equation

- The differential equation must be syntactically correct. For example, you can't write `2x` instead of `2*x`. Use `**` for exponentiation. The available functions are

  - `sin`, `cos`, `tan`, `asin`, `acos`, `atan`
  - `sinh`, `cosh`, `tanh`, `asinh`, `acosh`, `atanh`,
  - `exp`, `ln`=`log`, `log2`, `log10`
  - `sqrt`, `abs`, `sign`, `floor`, `ceil`
  - constants `pi` and `e`

- Confirm the differential equation by pressing the `Enter` key or by clicking the `Graph` button.

### Movement in the figure

- The graph can be moved by left-clicking and dragging
- You can also zoom in and out using the scroll wheel

### Exporting the figure

- The figure can be exported as a `.png`, `.svg` or `.pdf` file by clicking the `Save image` button or by pressing `Ctrl+S`

### Arrow parameters

- The number of arrows drawn can by changed either by entering a number or by clicking the `+` and `-` buttons which change the value by 5
- It is also possible to change the width and the length of the arrows

![showcase](images/docs/showcase.gif)

### Arrow color based on curvature

- The arrows can be colored based on the curvature of the solution curve at the point where the arrow is tangent to the curve
- This is on by default, but can be toggled off using the `Color by curvature` checkbox
- There are many different color schemes to choose from, I encourage you to try them all
- By changing the `Color contrast` slider, you can change the contrast of the colors. Lower values mean that even slight changes in curvature will result in a change in color.
- By changing the `Color precision` slider, you can influence the size of $dx$ used to calculate the curvature. Higher precision means smaller $dx$ which means more accurate curvature. Most of the time you won't need to change this value. There are two situations where you might want to change it:

  - If there are weird artifacts in the coloring, try increasing the precision. This might happen when dividing by zero or when infinities are involved

  |                 Precision=3                 |                Precision=8                |
  | :-----------------------------------------: | :---------------------------------------: |
  | ![before](images/docs/artifacts_before.png) | ![after](images/docs/artifacts_after.png) |

  - If there are some parts of the curve that have really high curvature, they might overpower the rest of the colors. In this case, you can decrease the precision.

  |                   Precision=5                    |                  Precision=2                   |
  | :----------------------------------------------: | :--------------------------------------------: |
  | ![before](images/docs/high_curvature_before.png) | ![after](images/docs/high_curvature_after.png) |

- Some color schemes are showcased in the [gallery](gallery)

### Tracing a solution curve

- To trace a solution curve, right-click and a solution passing through that point will be drawn
- If you need to specify the initial condition exactly, you can do so by clicking the `Trace point` button and entering the $x$ and $y$ coordinates of the point
- Erase all drawn curves by moving, left-clicking or changing the parameters of the plot
- It is possible to change the width of the curve
- The tracing algorithm automatically picks a suitable $dx$ step size, but you can set it manually if you uncheck `Auto trace dx`. Smaller $dx$ means better chance of detecting singularities but longer generation time

![trace](images/docs/trace_curve.svg)

### Drawing a tangent line at cursor position

- To draw a tangent line at the cursor's position, toggle `Mouse line` on. It is off by default
- You can change the width and length of this line

![mouse line example](images/docs/mouse_line.gif)

### Changing the limits of the coordinate axes

- By default `Equal axes` is toggled, but you can untoggle it to change the limits independently
- You can't change limits manually while `Equal axes` is toggled
- Grid lines can be toggled on and off - they are off by default
- The coordinate axes can be toggled on and off - they are on by default
- The `Center X` and `Center Y` buttons center the plot on the x-axis and y-axis respectively
