# Bash Scripts Collection

A collection of **Linux Bash utilities** designed to automate common tasks such as **file searching, log analysis, and weather data retrieval**.  
The repository currently contains several scripts demonstrating **shell scripting techniques, text processing pipelines, and simple GUI integrations**.

The project will be **expanded with additional scripts over time**, making it a growing toolbox of practical Bash utilities.

---

## Tech Stack

* **Language:** Bash (POSIX shell scripting)
* **Platform:** Linux
* **CLI Utilities:** `grep`, `cut`, `sort`, `uniq`, `sed`, `find`
* **Networking:** `wget`
* **JSON Parsing:** `jq`
* **GUI Components:** `zenity`

---

## Core Features

* **Log Processing Pipelines:** Extracting and aggregating structured data from server logs using classic Unix tools.
* **Interactive File Searching:** Flexible file finder supporting filters like name, directory, size, and file content.
* **Graphical Interface Support:** Selected scripts use **Zenity** to provide simple GUI dialogs on Linux desktops.
* **API Integration:** Fetching and parsing real-time data from external APIs.

---

## Scripts Overview

### file_finder_terminal.sh

A **terminal-based interactive file search utility** built around the `find` command.

Features include:

* Searching files by **name**
* Restricting search to a specific **directory**
* Filtering by **minimum and maximum file size**
* Searching files containing specific **text content**

The script dynamically builds a `find` command based on selected filters and prints matching file paths in the terminal.

Example internal search logic:

```
find <directory> -type f -name <filename> -size +<min_size> -size -<max_size> -exec grep -l <content> {} +
```

---

### file_finder_zenity.sh

A **graphical version of the file finder** using **Zenity dialogs**.

Differences from the terminal version:

* Uses **GUI menus instead of CLI prompts**
* Displays results in a **scrollable window**
* Accepts search parameters through graphical input dialogs

Key features:

* File name filtering
* Directory selection
* File size filtering
* Searching file contents
* Displaying results in a **Zenity text viewer**

This script demonstrates how **Bash can be combined with simple GUI components** on Linux.

---

### sum_of_downloads.sh

A **log analysis script** designed to count downloads of ISO images from web and FTP server logs.

The script processes two log files:

* `cdlinux.ftp.log`
* `cdlinux.www.log`

Using a pipeline of classic Unix tools:

* `grep`
* `cut`
* `sort`
* `uniq`
* `sed`

The script extracts **ISO download events**, normalizes filenames, and calculates **total download counts per file**.

Example processing pipeline:

```
grep "OK DOWNLOAD" cdlinux.ftp.log | cut -d"\"" -f 2,4 | grep "\.iso"
```

Final output shows **download frequency sorted in descending order**.

Example output format:

```
125 cdlinux-0.9.0.iso
83 cdlinux-0.8.0.iso
47 cdlinux-0.7.1.iso
```

---

### weather-forecast.sh

A **GUI weather application written entirely in Bash**.

The script retrieves **current weather and forecast data** using the **Open-Meteo API** and displays results via **Zenity dialogs**.

Key capabilities:

* Fetching live weather data using `wget`
* Parsing JSON responses using `jq`
* Displaying results in graphical dialogs
* Providing an interactive **7-day forecast menu**

Example API request:

```
https://api.open-meteo.com/v1/forecast?latitude=54.3523&longitude=18.6491
```

Displayed weather parameters include:

* Temperature
* Relative humidity
* Wind speed
* Cloud cover
* Surface pressure
* Daily precipitation
* Min / max temperature

The script automatically downloads and updates weather data before launching the application menu.

---

## Example Menu (Weather App)

```
Current Weather
7-Day Forecast
Update Data
Exit
```

Selecting a forecast day shows detailed meteorological data such as **temperature ranges, precipitation, and wind speed**.

---



## Requirements

Most scripts rely only on **standard Linux utilities**, but some require additional packages.

Install dependencies on Debian/Ubuntu-based systems:

```bash
sudo apt install jq zenity wget
```

---

## Usage

Make scripts executable:

```bash
chmod +x *.sh
```

Run a script:

```bash
./file_finder_terminal.sh
```

Example:

```bash
./weather-forecast.sh
```

---

## Future Expansion

This repository will grow into a **larger collection of Bash utilities**, potentially including:

* system monitoring scripts
* automation tools
* file management utilities
* network diagnostics
* additional API integrations

The goal is to maintain a **modular toolbox of practical shell scripts** demonstrating different aspects of **Linux scripting and automation**.