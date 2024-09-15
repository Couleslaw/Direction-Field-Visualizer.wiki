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

### Tracing a solution curve

- To trace a solution curve, right-click and a solution passing through that point will be drawn
- Erase all drawn curves by moving, left-clicking or changing the parameters of the plot
- It is possible to change the width of the curve
- The tracing algorithm automatically picks a suitable $dx$ step size, but you can set it manually if you uncheck `Auto trace dx`. Smaller $dx$ means better chance of detecting singularities but longer generation time

![trace](images/trace_curve.svg)

### Arrow color based on curvature

- The arrows can be colored based on the curvature of the solution curve at the point where the arrow is tangent to the curve
- This is on by default, but can be toggled off using the `Color by curvature` checkbox
- There are many different color schemes to choose from, I encourage you to try them all
- By changing the `Color contrast` slider, you can change the contrast of the colors. Lower values mean that even slight changes in curvature will result in a change in color.
- Some color schemes are showcased in the [gallery](gallery.md)

### Drawing a tangent line at cursor position

- To draw a tangent line at the cursor's position, toggle `Mouse line` on. It is off by default
- You can change the width and length of this line

![mouse line example](images/mouse_line.gif)

### Arrow parameters

- The number of arrows drawn can by changed either by entering a number or by clicking the `+` and `-` buttons which change the value by 5
- It is also possible to change the width and the length of the arrows

![showcase](images/showcase.gif)

### Exporting the figure

- The figure can be exported as a `.png`, `.svg` or `.pdf` file by clicking the `Save image` button or by pressing `Ctrl+S`

### Changing the limits of the coordinate axes

- By default 'Equal axes' is toggled, but you can untoggle it to change the limits independently
- You can't change limits manually while 'Equal axes' is toggled
- Grid lines can be toggled on and off - they are off by default
- The coordinate axes can be toggled on and off - they are on by default
