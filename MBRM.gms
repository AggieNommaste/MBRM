$ontext
================================================================================
Model:       Migratory Bird Refuge Model (MBRM)
Reservoirs:   Bear Lake, Porcupine, Hyrum (l)
Time Step:   Monthly (t) through September

Objective:
  Maximize total supplemental water held and delivered to the bird refuge
  in September by optimizing monthly purchases X(t,l) across locations.

Key Assumptions & Modeling Notes:
  1. Storage Timing:
     Storage readings S_beg(t,l) represent observed beginning-of-month
     reservoir storage prior to monthly purchases.
  2. Held Until September:
     Purchased water X(t,l) is retained in storage rather than released
     month-by-month, accumulating as H(t,l) = sum(tau <= t, X(tau,l))
     until September release.
  3. Inflow / Capacity Handling:
     Because explicit reservoir inflow data are unavailable, physical
     headroom at the start of each month is approximated as:
       rem_cap(t,l) = max(0, S_max(l) - S_beg(t,l))
     Cumulative held purchases cannot exceed rem_cap(t,l).
  4. Operational & Budget Constraints:
     - Monthly purchase cap: X(t,l) <= C * O(t,l)   (C as decimal fraction)
     - Total budget cap:     sum((t,l), p(t,l) * X(t,l)) <= B
     - Non-negativity:       X(t,l) >= 0

Author:      Ammon Wallace, Maddie Witte 
Date:        December 2026
================================================================================
$offtext


* Define Sets
Sets
t month /t1*t9/
l location of water /BL, Por, Hyrum/;

Parameters
C purchasable fraction of outflow /0.15/,
B Yearly Budget (USD) /1000000/,
S_max(l) Maximum storage capacity at each location /BL 0, Por 0, Hyrum 0/;
