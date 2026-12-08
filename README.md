## UAV Barometer Sensor Noise Filtering Simulation (MATLAB)

A MATLAB simulation modeling a noisy UAV barometric altitude sensor and applying an exponential low-pass filter to reduce measurement noise. The script evaluates filtering performance using Root Mean Square Error (RMSE) and generates comparative plots of raw, true, and filtered altitude data.

### Features
* Realistic barometric altitude profile modeling with additive Gaussian sensor noise.
* Exponential Low-Pass Filter implementation with tunable smoothing factor (`alpha = 0.15`).
* Quantitative performance evaluation using Root Mean Square Error (RMSE) and noise reduction percentage.

### Requirements
* MATLAB (R2020a or later recommended)
* No additional toolboxes required

### Installation & Usage
1. Clone the repository:
   ```bash
   git clone [https://github.com/](https://github.com/)<your-username>/<your-repo-name>.git
   cd <your-repo-name>
   ```
2. Open **MATLAB** and navigate to the project directory.
3. Open `barometer_sensor_filtering.m` in the editor and click **Run**, or execute the following command in the MATLAB Command Window:
   ```matlab
   barometer_sensor_filtering
   ```

### Output
Running the script displays and saves the comparison plot as `barometer_filtering_plot.png`, and prints the following error analysis to the MATLAB Command Window:

```text
Raw Sensor RMSE: 2.51 m
Filtered Data RMSE: 0.96 m
Noise Reduction: 61.8%
```
