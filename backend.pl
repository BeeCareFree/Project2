# Andrew Shannon, Imaginary webapp backend built in Prolog
# CE-4337.001

# E - > Employee, W -> Workstation, S -> Shift 
plan(plan(Morning, Evening, Night))

employee(E)

workstation(W, )

workstation_idle(_,_) :- fail.
workstation_idle(W, S)

S(Morning)
S(Evening)
S(Night)

avoid_workstation(E, W) :- 
	open_workstation,
	!,
	fail.

avoid_shift(E, S) :-
	open_shift,
	!,
	fail.

findall(E, employee(E), Employees) # Gives a list of employees
