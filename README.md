# Migratory Bird Refuge Model (MBRM)

A Linear Programming (LP) optimization model in GAMS that maximizes supplemental water held in upstream reservoirs and delivered to a migratory bird refuge in September.

**Authors:** Ammon Wallace, Maddie Witte  
**Date:** December 2026

> **Note:** AI assisted in creating this `README.md` (and, as noted in `MBRM.gms`, helped with the cross-platform GAMS Connect Excel import and cumulative time alias).

---

## Overview

The model optimizes monthly water purchases $X_{t,l}$ across three reservoir locations—**Bear Lake**, **Hyrum**, and **Porcupine**—over months $t$ leading up to and including September. Purchased water is held in reservoir storage rather than released immediately, accumulating until September delivery.

### Mathematical Formulation

For the full formulation notes, see [Notes/updated_model_formulation.md](Notes/updated_model_formulation.md) (and the earlier draft in [Notes/model_formulation.md](Notes/model_formulation.md)).

**Decision Variables**
- $X_{t,l} \ge 0$: Amount of water purchased in month $t$ at location $l$
- $H_{t,l} = \sum_{\tau \le t} X_{\tau, l}$: Cumulative purchased water held at location $l$ through month $t$
- $Z$: Total purchased water delivered to the bird refuge in September

**Objective**
$$\max \; Z = \sum_{l} H_{\text{sep}, l}$$

**Constraints**
1. **Monthly Outflow Purchase Limit:** $X_{t,l} \le C_l \cdot O_{t,l}$
2. **Yearly Budget Limit:** $\sum_{t,l} p_t \cdot X_{t,l} \le B$
3. **Beginning-of-Month Reservoir Capacity Limit:** $H_{t,l} \le \max\!\left(0,\; S_{\max, l} - S_{\text{beg}, t, l}\right)$
4. **Non-Negativity:** $X_{t,l} \ge 0$

---

## Repository Structure

```text
MBRM/
├── MBRM.gms                            # Main GAMS LP model and GAMS Connect Excel import
├── Input Data/
│   └── input_data_1yr.xlsx             # Input workbook (Overview, locations, time, outflow, storage, cost)
├── Notes/
│   ├── model_formulation.md            # Initial mathematical formulation notes
│   ├── updated_model_formulation.md    # Updated formulation with storage timing & headroom convention
│   └── ToDo.md                         # Project task checklist
├── MBRM.log                            # GAMS execution log
├── MBRM.lst                            # GAMS listing and solution output
├── MBRM.lxi                            # GAMS listing index
└── README.md                           # Project documentation
```

---

## Input Data & Parameters

### Excel Inputs (`Input Data/input_data_1yr.xlsx`)
`MBRM.gms` uses **GAMS Connect (`ExcelReader`)** for cross-platform import (works on both macOS and Windows) from the following sheets:
- `time` → Set `t` (months)
- `locations` → Set `l` (`Bear Lake`, `Hyrum`, `Porcupine`)
- `outflow` → Parameter `O(t,l)` (outflow from location `l` in month `t`)
- `storage` → Parameter `S_beg(t,l)` (observed beginning-of-month storage)
- `cost` → Parameter `p(t)` (price per unit of water in month `t`, USD)

### Model Parameters (defined in `MBRM.gms`)
- `C(l)`: Purchasable fraction of outflow per location (`Bear Lake`: `0.3`, `Hyrum`: `0.2`, `Porcupine`: `0.1`)
- `B`: Yearly budget (`1,000,000` USD)
- `S_max(l)`: Maximum storage capacity per location (`100` for each location as currently configured)

---

## How to Run

### Prerequisites
- **GAMS** (tested with GAMS 54.4.0 on macOS using CPLEX)

### Running the Model
From the repository root, run:

```bash
gams MBRM.gms
```

Or open `MBRM.gms` in **GAMS Studio** and run it directly. Solution values (`X.l`, `H.l`, `Z.l`) and input tables are written to `MBRM.lst`, and run diagnostics are recorded in `MBRM.log`.
