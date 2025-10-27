# Fuzzy-Based Intelligent Fault Detection and Navigation System for Power Plant Inspection Robot

---

## 🤖 Project Overview

This project develops an autonomous robot for inspecting power plants. It uses two independent Mamdani-type fuzzy logic systems to manage its core functions: one for navigation and one for fault detection.

The control system is designed for a four-wheeled robot equipped with two 12V 120RPM DC geared motors for locomotion.

### Hardware & Sensor Integration

The fuzzy logic systems are designed to process inputs from the following hardware:

* **Navigation Sensors:**
    * 3x Infrared Laser Distance Sensor (SEN0366)
    * 2x Wheel Encoders from DC motors
* **Fault Detection Sensors:**
    * 1x Radiation Detector (C12137)
    * 1x Gas Sensor (MQ-6)
    * 1x Infrared Temperature Sensor

The laser sensors are positioned at the front, left, and right of the robot chassis.

---

## 1. Navigational System (`Navigational_System.fis`)

This system controls the robot's movement, processing data from distance sensors and wheel encoders to manage motor direction and speed for autonomous navigation and obstacle avoidance.

### Inputs (4)

* **`left_sensor`** (Range: 0-80 m)
    * `Close`: [0, 5] meters
    * `Far`: [5, 80] meters
* **`middle_sensor`** (Range: 0-80 m)
    * `Close`: [0, 5] meters
    * `Far`: [5, 80] meters
* **`right_sensor`** (Range: 0-80 m)
    * `Close`: [0, 5] meters
    * `Far`: [5, 80] meters
* **`encoder`** (Range: 0-120 RPM)
    * `LowSpeed`: [0, 60] RPM
    * `HighSpeed`: [60, 120] RPM

### Outputs (3)

* **`mdir_A`** (Motor A Direction)
    * `Clockwise (CW)`
    * `Counter-Clockwise (CCW)`
* **`mdir_B`** (Motor B Direction)
    * `Clockwise (CW)`
    * `Counter-Clockwise (CCW)`
* **`mspeed`** (Motor Speed Adjustment)
    * `No_change`
    * `Increase`
    * `Decrease`

### Rule Base

The system uses a set of **16 rules** to govern its behavior. These rules define how the robot should react (e.g., turn, stop, speed up) based on all possible combinations of sensor inputs (e.g., "If left_sensor is Close AND middle_sensor is Far...").

---

## 2. Fault Detection System (`Fault_Detection.fis`)

This system runs in parallel to navigation, constantly monitoring environmental sensors for hazardous conditions. It evaluates radiation, gas, and temperature levels to trigger alarms and indicators.

### Inputs (3)

* **`RadiationDetector`** (Range: 0.03-2)
    * `Low`: [0.03, 0.5]
    * `High`: [0.5, 2]
* **`GasSensor`** (Range: 200-10,000 ppm)
    * `Low`: [200, 1000] ppm
    * `High`: [1000, 10,000] ppm
* **`TemSensor`** (Range: 0-1200 °C)
    * `Low`: [0, 300] °C
    * `High`: [300, 1200] °C

### Outputs (4)

* **`Buzzer`** (Alarm)
    * `Off`
    * `On`
* **`RadiationLED`** (Indicator)
    * `Off`
    * `On`
* **`GasLED`** (Indicator)
    * `Off`
    * `On`
* **`TemLED`** (Indicator)
    * `Off`
    * `On`

### Rule Base

The system uses a simple and robust set of **8 rules**:

1.  If (RadiationDetector is Low) and (GasSensor is Low) and (TemSensor is Low) then (Buzzer is Off)(RadiationLED is Off)(GasLED is Off)(TemLED is Off)
2.  If (RadiationDetector is High) or (GasSensor is High) or (TemSensor is High) then (Buzzer is On)
3.  If (RadiationDetector is High) then (RadiationLED is On)
4.  If (GasSensor is High) then (GasLED is On)
5.  If (TemSensor is High) then (TemLED is On)
6.  If (RadiationDetector is Low) then (RadiationLED is Off)
7.  If (GasSensor is Low) then (GasLED is Off)
8.  If (TemSensor is Low) then (TemLED is Off)

---

## 🔧 How to Use

The `.fis` files in this repository can be loaded, viewed, and tested using the **Fuzzy Logic Designer** app in MATLAB.

A utility script `export_membership_functions.m` is included in the `/utils` folder. It can be used to read a `.fis` file and print its membership function parameters to a text file.
