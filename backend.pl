% Andrew Shannon, Imaginary webapp backend built in Prolog
% CE-4337.001

% E - > Employee, W -> Workstation, S -> Shift, A -> Assignment
plan(plan(Morning, Evening, Night)) :-
	findall(E, employee(E), Employees), % Makes a list of employees
	findall(workstation(W, MinE, MaxE), workstation(W, MinE, MaxE), Workstations), % Makes a list of workstations
	assign_employees_to_workstations(Employees, Workstations, Assignments),
	create_schedule(Workstations, morning, Morning, Assignments), 
	create_schedule(Workstations, evening, Evening, Assignments),
	create_schedule(Workstations, night, Night, Assignments).

shift(morning).
shift(evening).
shift(night).

% Assigns all employees to their workstations.
assign_employees_to_workstations([], _, []).
assign_employees_to_workstations([E|RemainingE], Workstations, [assign(E, W, S) | RemainingA]) :-
	is_member(workstation(W, _, _), Workstations), % Tests if workstation is in Workstations list
	shift(S), % Creates the shift
	\+ workstation_idle(W, S), % Workstation will not be used.
	\+ avoid_workstation(E, W), % No workstations worked on employees that should avoid it.
	\+ avoid_shift(E, S), % No avoided shifts are scheduled
	assign_employees_to_workstations(RemainingE, Workstations, RemainingA).

% Tests if X is a member of the Y list.
is_member(X, [X|_]).
is_member(X, [_|Y]) :- is_member(X, Y).

% Tests to see if employee size is greater than Min and less than Max.
test_employee_size(NumE, Min, Max) :-
	NumE >= Min, % No workstation should be worked by fewer employees than the minimum
	NumE =< Max. % No workstation should be worked by more employees than the minimum
	
% Creates a work schedule for a morning, evening, or night shift.
create_schedule([], _, [], _).
create_schedule([workstation(W, MinE, MaxE) | RemainingW], S, [workstation(W, AssignedE) | RemainingSchedule], Assignments) :-
	findall(E, is_member(assign(E, W, S), Assignments), AssignedE),
	length(AssignedE, NumE), % Gets the length of the employees list
	test_employee_size(NumE, MinE, MaxE),
	create_schedule(RemainingW, S, RemainingSchedule, Assignments).

