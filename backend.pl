% Andrew Shannon, Imaginary webapp backend built in Prolog
% CE-4337.001

% E - > Employee, W -> Workstation, S -> Shift 
plan(plan(Morning, Evening, Night)) :-
	findall(E, employee(E), Employees),
	% findall(W, workstation(W), Workstations),
	% findall(S, shift(S), Shifts),
	length(num_E, Employees), % Gets the length of the employees list
	num_E >= MinE, % No workstation should be worked by fewer employees than the minimum
	num_E =< MaxE, % No workstation should be worked by more employees than the minimum
	avoid_workstation(E, W), % No workstations worked on employees that should avoid it.
	avoid_shift(E, S), % No avoided shifts are scheduled
	create_schedule(morning) 
	create_schedule(evening),
	create_schedule(night).


% workstation(W, MinE, MinE)

workstation_idle(_,_) :- fail.
workstation_idle(W, S)

shift(morning)
shift(evening)
shift(night)

avoid_workstation(E, W) :- 
	open_workstation(E, W),
	!,
	fail.

avoid_shift(E, S) :-
	open_shift(E, S),
	!,
	fail.

% schedule(W, Employees)

% Prepares a work schedule for a morning, evening, or night shift that
create_schedule(S, W, E, Schedule) :-
	% findall(E, member(E), Employees)



