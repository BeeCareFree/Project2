\# Dec 6 10:15pm

For this program, I will first figure out some of the initial predicates I need to implement and read the instructions closely.

Not starting programming tonight. I will start tomorrow morning.


\# Dec 7 9:07am

Starting Prolog backend for imaginary webapp. For this session I hope figure out the helper predicates I will need, begin implementing the predicates I need and figure out the main
structure of the program.


\# Dec 7 9:36am

Implemented the recommended functions on the instructions (plan, employee, workstation, etc.). Then I used Negation-as-failure on avoid_workstation and avoid_shift by creating new predicates
called open_workstation and open_shift. Now I want to begin building up the plan predicate and figuring out how many predicates I will need.


\# Dec 7 10:40am

I have began building plan by applying findall after the if statement in plan to get a list of employees. Then I created num_E to show no workstations can be worked on by fewer employees
than the minimum and more employees of the maximum. After that I applied the avoid_workstation and avoid_shift functions to ensure employees do not work on avoided workstations and shifts.
Finally, I fixed some issues I have with the rest of code, including wrong predicates and variables. The next commit I want to build a predicate function that will create a schedule
and if I can connect it to the plan function.


\#
