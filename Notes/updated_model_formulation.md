## Domain

* Time: $t$ (months leading up to and including September)

* Storage locations: $l \in \{\text{Bear Lake}, \text{Porcupine}, \text{Hyrum}\}$

* Purchasing assumption: Water is purchased at each storage location and held in storage until it is released to the bird refuge in September.

* Storage timing convention: Observed baseline reservoir storage readings are taken at the beginning of each month $t$.

## Decision Variables

* $X_{t,l} \ge 0$ : The amount of water purchased in month $t$ at location $l$ (non-negative).

* $H_{t,l} = \sum_{\tau \le t} X_{\tau, l}$ : Cumulative amount of purchased water held at location $l$ through month $t$.

## Objective Function

$$
\max \; Z = \sum_{l} H_{\text{Sep}, l} = \sum_{t \le \text{Sep}} \sum_{l} X_{t,l}
$$


Maximize the total amount of purchased water held and delivered to the bird refuge in September.

* Where:

  * $Z$ = Total water delivered to the bird refuge in September

  * $X_{t,l}$ = Amount of water purchased in month $t$ at location $l$

  * $H_{\text{Sep}, l}$ = Cumulative purchased water held at location $l$ by September

## Constraints

### 1. Monthly Purchase Limit

$$
X_{t,l} \le C_t \cdot O_{t,l} \quad \forall t \le \text{Sep},\; \forall l
$$


The amount of water purchased each month at each location cannot exceed fraction $C$ of that month's outflow. $C_t$ assumes a percent of irrigators that would be willing to lease their water right during the corresponding month.

* Where:

  * $O_{t,l}$ = Outflow from location $l$ in month $t$ (input)

  * $C_t \in [0,1]$ = Purchasable fraction of outflow expressed as a decimal for each month (input)

  * $X_{t,l}$ = Decision variable

### 2. Total Budget Limit

$$
\sum_{t \le \text{Sep}} \sum_{l} p_{t} \, X_{t,l} \le B
$$


The total cost of all water purchased across all months and locations cannot exceed the total budget.

* Where:

  * $X_{t,l}$ = Decision variable

  * $p_{t}$ = Price per unit of water in month $t$ (input)

  * $B$ = Yearly budget (input)

### 3. Reservoir Capacity Limit

$$
\sum_{\tau \le t} X_{\tau, l} \le \max\!\left(0,\; S_{\max, l} - S_{\text{beg}, t, l}\right) \quad \forall t \le \text{Sep},\; \forall l
$$


Because purchases are held in storage until September, cumulative held water through month $t$ cannot exceed the remaining available storage.

* Where:

  * $\sum_{\tau \le t} X_{\tau, l}$ = Cumulative purchased water held at location $l$ through month $t$ ($H_{t,l}$)

  * $S_{\max, l}$ = Maximum storage capacity at location $l$ (input)

  * $S_{\text{beg}, t, l}$ = Observed storage of reservoir $l$ at the beginning of each month $t$ (input)

  * $\max(0, \cdot)$ = Ensures available storage is non-negative if observed storage is at or above nominal capacity [^1]

### 4. Non-Negativity

$$
X_{t,l} \ge 0 \quad \forall t \le \text{Sep},\; \forall l
$$


Purchases cannot be negative.

<small>note: AI-gemini updated the formating of [[model_formulation]] to make the equations more clear <small>

[^1]: AI-Gemini helped introduce the idea of using the max(0, .). This was useful because it mean the reservoir couldn't store more water than what was available. 

