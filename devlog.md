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

\# Dec 9 1:47pm

I fixed some of the syntax errors and warnings in the program. I added periods after the shift/1 facts, fixed some errors using wrong punctuation, fixed the is_member/2 function, and fixed the
static procedure warnings by removing :- fails. Now I will begin making the function that creates the schedule and see if I can fix additional errors on the way.

\# Dec 9 2:40pm

I have began implementing the predicate that creates the employees schedules. There is a lot of errors and warning left to fix before the program works properly. The create_schedule predicate
will go through the workstations, the shift the employee is working, the employees schedule and the list of assignments. First findall gets all the employees assigned a workstation. Then, I 
moved the length and test_employe_size to create_schedule since it gets the number of assigned employees, and then create_schedule recursively calls itself and with the remaining employees with
the shift, remaining workstations, remaining schedules and all the assignments.

I will be ending the session here, I have gotten a decent ways through the program and I believe I have applied all the main predicate helpers. Now I need to fix the bugs and warnings to see if my
program works. I did not fully meet my goal of getting my code to have no warnings. However, it is getting closer to working. Next session I want to fully finish my program and get it working with
all 5 inputs.

\# Dec 9 5:06pm

Start session 3. During this session I am going to try to finish the webapp backend. First I am going to try to fix some bugs and remove some warnings.

\# Dec 9 5:57pm

I have fixed multiple issues with my program like incorrect punctuation used, punctuation that was suppossed to be there, and improperly named values. There are a couple more warnings I will try 
to fix during the next commit. I also decided to implement the rest of create_schedule by replacing Workstation with a list of remaining workstations and replacing schedule with a list of remaining schedules.
Now I will attempt to remove the remaining warnings and see if the program works correctly.

\# Dec 9 6:28pm

Throughout this commit I fixed the last line of night were I said Night instead of Evening, the second findall function in plan to properly put all workstations into the list, I fixed is_member in
assign_employees_to_workstations to test the workstations in Workstations List and fixed a misspelled value in create_schedule. This will be the end of session 3 and my final commit. I managed to remove
all the warnings signs. However, the test programs are not providing any output. Unforunately I have ran out of time so I am ending the project here. I did not achieve my goal of finishing the program.
However, I managed to remove all warnings and got the program to work.
