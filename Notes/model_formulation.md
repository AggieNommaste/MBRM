## Doman
- Time - t
- Storage of water (Bear Lake, Porcupine, Hyrum) - l
- The location to buy water is the same as the place of storage

## Decision Variables
- $X_{t,l}$ : The amount of water to buy each month ($t$) at each location ($l$)

## Objective Function
- $Max(S_{t=sep}) = \Sigma_{t,l} (X_{t,l})$ : Maximize the amount of water to the bird refuge in september
	-  Where,
	- $S_{t=sep}$ = Total amount of water purchased throughout the year until September
	- $X_{t,l}$ = Decision Variables

## Constraints
- $X_{t,l} \leq O_{t,l} * C$ : The maximum amount of water that can be purchased each month is $C\%$ of the outflow. 
	- Where,
	- $O_{t,l}$ is the outflow from each location each month (input)
	- $C$ is the percent of the outflow that is available to purchase (input)
	- $X_{t,l}$ = Decision Variables
- $\Sigma_l (X_{t,l})\$_t\leq B$ : The amount of water that can be bought is limited by the budget. The price of water changes per month
	- Where, 
	- $X_{t,l}$ = Decision Variables
	- $\$_t$ is the price of water each month (input)
	- $B$ = Total Budget (Input)
- $S_{con,l} \leq S_{max,l} - S_{t,l},l$ ;  : The amount of water bought each month cannot exceed the maximum capacity of reservoir
	- Where,
	- $S_{con,l} = \Sigma_t X_{t,l}$ : The continuous additional storage of water at each location
	- $S_{max,l}$ = The max storage at each location (input)
	- $S_{t,l}$ = The current storage of each reservoir per month (input)