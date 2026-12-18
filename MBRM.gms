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


* Define Sets (populated from Excel)
Sets
   t 'month'
   l 'location of water';

* Declare Excel-imported Parameters
Parameters
   O(t,l)     'Outflow from location l in month t'
   S_beg(t,l) 'Beginning of month storage at location l in month t'
   p(t)       'Price per unit of water in month t (USD)'
   C(t)       'Purchasable probability of outflow in month t';

* Cross-platform Excel import using GAMS Connect; works on both Windows and macOS.
* (AI-Gemini helped me figure how to make this compatable for macOS and mindows)

$onEmbeddedCode Connect:
- ExcelReader:
    file: Input Data/input_data_1yr.xlsx
    symbols:
      - name: t
        type: set
        range: time!A1
        rowDimension: 1
        columnDimension: 0
      - name: l
        type: set
        range: locations!A1
        rowDimension: 1
        columnDimension: 0
      - name: O
        type: par
        range: outflow!A1
        rowDimension: 1
        columnDimension: 1
      - name: S_beg
        type: par
        range: storage!A1
        rowDimension: 1
        columnDimension: 1
      - name: p
        type: par
        range: cost!A1
        rowDimension: 1
        columnDimension: 0
      - name: C
        type: par
        range: probability_of_sell!A1
        rowDimension: 1
        columnDimension: 0
- GAMSWriter:
    symbols: all
$offEmbeddedCode

* Scalar and location parameters
Parameters
   B        'Yearly Budget (USD)' /30000/
   S_max(l) 'Maximum storage capacity at each location (ac-ft)' /'Bear Lake' 1421000, Hyrum 18685, Porcupine 15000/;
   

* Alias for cumulative time summation (AI-Gemini helped me figure out this alias part)
Alias(t, tau);

* Define Variables 
Variables
   X(t,l)  'The amount of water to buy each month at each location'
   Z       'Total amount of water delivered to the bird refuge in September'
   H(t,l)  'Cumulative purchased water held at time and location'
   Spent   'The amount of money spent';

* Non-negativity 
Positive Variable X;

* Define Equations
Equations
   water_held(t,l)         'Cumulative purchased water held at location l through month t'
   obj_func                'Objective: total water delivered in September'
   purchase_limit(t,l)     'Monthly purchase limit'
   total_spent             'The total amount of money spent'
   budget_limit            'Total yearly budget limit'
   reservoir_capacity(t,l) 'Beginning-of-month reservoir capacity limit';

* Cumulative Held Water & Objective Function
water_held(t,l).. H(t,l) =E= sum(tau$(ord(tau) <= ord(t)), X(tau,l));
obj_func..        Z =E= sum(l, H('sep',l));

* Constraints
purchase_limit(t,l)..     X(t,l) =L= C(t) * O(t,l);
total_spent..             sum((t,l), p(t) * X(t,l)) =E= Spent;
budget_limit..            Spent =L= B;
reservoir_capacity(t,l).. H(t,l) =L= max(0, S_max(l) - S_beg(t,l));

* Create Model
Model MBRM /all/;

* Solve Model
Solve MBRM using LP maximizing Z;

display t, l, O, S_beg, p, C, B, S_max, X.l, H.l, Z.l, Spent.L;
