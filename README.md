# Network Traffic Analysis Using R

## Overview

This project analyzes simulated network traffic data using **R** to gain insights into traffic patterns, protocol usage, packet sizes, and network connections. It includes visualizations and basic anomaly detection for exploratory data analysis (EDA) in network monitoring scenarios.

The dataset consists of 500 simulated network packets with attributes such as `Timestamp`, `SourceIP`, `DestinationIP`, `Protocol`, and `PacketSize`.

## Features

* **Traffic Volume Analysis:** Hourly and minute-wise traffic trends.
* **Protocol Analysis:** Distribution of TCP, UDP, and ICMP packets.
* **Packet Size Analysis:** Histograms, boxplots, and time-series trends.
* **Top IP Analysis:** Identifies top source and destination IPs.
* **Traffic Heatmap:** Hour vs Protocol traffic density visualization.
* **Network Graph:** Visualizes connections between source and destination IPs using `igraph` and `ggraph`.
* **Anomaly Detection:** Flags packets with sizes above the 99th percentile.
* **Summary Report:** Quick stats on traffic volume, IP diversity, protocol usage, and anomalies.

## Libraries Used

* `dplyr` – Data manipulation
* `ggplot2` – Data visualization
* `lubridate` – Timestamp handling
* `igraph` & `ggraph` – Network graph visualization
* `tidyr` – Data cleaning
* `viridis` – Color palettes

## Installation

Install required packages in R:

```r
install.packages(c("dplyr", "ggplot2", "lubridate", "igraph", "ggraph", "tidyr", "viridis"))
```

Load the libraries:

```r
library(dplyr)
library(ggplot2)
library(lubridate)
library(igraph)
library(ggraph)
library(tidyr)
library(viridis)
```

## Usage

1. Generate or load your network traffic data (sample dataset included).
2. Run the R script to perform:

   * Group and summarize data by hour, minute, protocol, and IP.
   * Visualize traffic trends using line charts, histograms, boxplots, heatmaps, and network graphs.
   * Detect anomalies based on packet size thresholds.
   * Generate a summary report for quick statistics.
3. Modify thresholds, visualization parameters, or dataset size as needed.

## Sample Visualizations

* Hourly Traffic Volume
* Protocol Distribution
* Packet Size Trends
* Traffic Heatmap (Hour vs Protocol)
* Network Traffic Connection Map

*(Screenshots can be added here for GitHub README preview)*

## Summary Report

The script generates a summary including:

* Total records
* Unique source and destination IPs
* Protocol distribution
* Number of anomaly packets

## Author

**Your Name** – Aspiring Data Analyst / Network Traffic Analyst

## License

This project is open-source
