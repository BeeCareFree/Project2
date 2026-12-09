% Andrew Shannon, Imaginary webapp backend built in Prolog
% CE-4337.001

% E - > Employee, W -> Workstation, S -> Shift 
plan(plan(Morning, Evening, Night)) :-
	findall(E, employee(E), Employees), # Makes a list of employees
	findall(W, workstation(W, Min_E, Max_E), Workstations), # Makes a list of workstations
	length(Employees, num_employees), % Gets the length of the employees list
	test_employee_size(num_employees, Min_E, Max_E),
	assign_employees_to_workstations(Employees, Workstations),
	% create_schedule(morning), 
	% create_schedule(evening),
	% create_schedule(night).


% workstation(W, MinE, MinE)

workstation_idle(_,_) :- fail.
workstation_idle(W, S)

shift(morning)
shift(evening)
shift(night)

% Assigns all employees to their workstations.
assign_employees_to_workstations(Employees, Workstations) :-
	avoid_workstation(E, W), % No workstations worked on employees that should avoid it.
	avoid_shift(E, S). % No avoided shifts are scheduled
	

% Tests to see if employee size is greater than Min and less than Max.
test_employee_size(Num_E, Min, Max) :-
	Num_E >= Min, % No workstation should be worked by fewer employees than the minimum
	Num_E =< Max, % No workstation should be worked by more employees than the minimum
	
% avoid_workstation(_,_) :- fail.
avoid_workstation(E, W) :- 
	open_workstation(E, W),
	!,
	fail.

% avoid_shift(_,_) :- fail.
avoid_shift(E, S) :-
	open_shift(E, S),
	!,
	fail.

% schedule(W, Employees)

% Creates a work schedule for a morning, evening, or night shift.
create_schedule(S, W, Schedule) :-
	% findall(E, member(E), Employees)



