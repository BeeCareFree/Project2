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


\# Dec 7 12:15pm

Throughout this commit, I began creating the create_schedule, then I realized I do not believe I have fully created the resources I can use for create schedule. I figure that I should call
create_schedule from the plan predicate when I am ready to create the schedule. I am unsure I can fully implement the create_schedule predicate with what I have. This will be the last commit
for this short session. I believe that I got a good starting point this session, and my goal for the next session is to finish the create_schedule session and get close to finishing the 
rest of the project.

\# Dec 9 8:40am

Start of session 2. The goal of this session to get the main portion of the backend done and begin seeing results when applying the input. I hope to figure out how the programming errors the
project will face and change any errors I see. First I will create some predicate helpers to make better sense of what the program is trying to do.

\# Dec 9 10:02am

For this commit I first implemented the test_employee_size predicate that will test the employee size. Then I reviewed the program to see what I need to add next. The next predicate I need to
implement is one that assigns employees to their workstations. In the next commit I will make the assign_employees_to_workstation function that assigns employees to their respective workstations. 
So far the testing program will not work due to syntax errors, I will attempt to fix them.

\# Dec 9 11:19am

Throughout this commit, I began implementing the assign_employees_to_workstations function that should assign all employees to their respective workstation. I also added on the test programs
within the Project2 file for easier testing. There are some warnings and syntax errors within my code I still need to fix. Now I will continue reviewing my code and see how I can finish
assign_employees_to_workstation.

\# Dec 9 12:42pm

I took a small break though this commit. I implemented the is_member function (similar to the one in the notes) to test if there is a specific workstation given in Workstations. First the
assign_employees_to_workstations() function gets the Employees list, Workstations list and uses a list of Assignments for the workers to do. Then the function uses the is_member function 
and uses the employee's shift to test if their workstation is idle, if they should avoid a workstation, or avoid their shift. Finally, the function recursively recalls itself until all employees
are assigned to a Workstation. There is a few warnings and syntax errors, so I will try to fix those.
