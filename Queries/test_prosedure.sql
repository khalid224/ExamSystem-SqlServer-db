

SELECT dbo.fn_IsExamAvailable(13) AS Exam13;
SELECT dbo.fn_IsExamAvailable(14) AS Exam14;
SELECT dbo.fn_IsExamAvailable(15) AS Exam15;
UPDATE Exam
SET Exam_Date = CAST(GETDATE() AS DATE),
    Start_Time = '00:00',
    End_Time   = '23:59'
WHERE Exam_id = 13;
SELECT dbo.fn_IsExamAvailable(13);
----------------------------------------------------------------
EXEC SubmitAnswer
    @Stud_id = 62,
    @Exam_id = 13,
    @Question_id = 48,
    @Answer_text = 'Index speeds up data retrieval by providing a fast lookup structure.';
-------------------------------------------------------------------------------
	EXEC CalculateResult
    @Stud_id = 62,
    @Exam_id = 13,
    @Crs_id = 29;


--------------------------------------------------------------------------------


--Test success
EXEC AddCourse
    @Crs_name = 'Machine Learnings',
    @Crs_desc = 'Intro to ML3',
    @Max_degree = 100,
    @Min_degree = 50;

--AddCourse duplicate
EXEC AddCourse
    @Crs_name = 'Machine Learning',
    @Crs_desc = 'Intro to ML',
    @Max_degree = 100,
    @Min_degree = 50;

-- invalid degree
EXEC AddCourse
    @Crs_name = 'Deep Learning',
    @Crs_desc = 'DL Basics',
    @Max_degree = 50,
    @Min_degree = 60;

--------------------------------------------
--INSERT INTO [dbo].[User] (User_Name, Pass, Role,Is_active)
--VALUES ('khalid.ins', 'SecurePass123', 'Instructor','True');

--ALTER TABLE Question_Exam
--ADD CONSTRAINT DF_Question_Exam_Degree DEFAULT 5 FOR Degree;
-- Success test
EXEC AddInstructor
    @F_name = 'Khalid',
    @L_name = 'Mohamed',
    @email  = 'khalid.ins@ex.com',
    @user_id = 158; 

-- Duplicate email
EXEC AddInstructor
    @F_name = 'Ahmad',
    @L_name = 'Ali',
    @email  = 'khalid.ins@ex.com',
    @user_id = 142;

--User role wrong
EXEC AddInstructor
    @F_name = 'Sara',
    @L_name = 'Hassan',
    @email  = 'sara.ins@ex.com',
    @user_id = 138; 

--User already linked
EXEC AddInstructor
    @F_name = 'Ali',
    @L_name = 'Mostafa',
    @email  = 'ali.ins2@ex.com',
    @user_id = 141; 

-----------------------------------------
-- Success
EXEC AddStudent
    @F_name = 'Ahmed',
    @L_name = 'Khaled',
    @Email = 'ahmed.st@ex.com',
    @user_id = 155, -- st_06
    @mngr_id = 27,
    @IntakeID = 14,
    @branchID = 14,
    @track_id = 10;

--  Duplicate email
EXEC AddStudent
    @F_name = 'Ali',
    @L_name = 'Mostafa',
    @Email = 'ahmed.st@ex.com',
    @user_id = 150,
    @mngr_id = 27,
    @IntakeID = 14,
    @branchID = 14,
    @track_id = 10;

--  Wrong role
EXEC AddStudent
    @F_name = 'Sara',
    @L_name = 'Hassan',
    @Email = 'sara.st@ex.com',
    @user_id = 138, 
    @mngr_id = 27,
    @IntakeID = 14,
    @branchID = 14,
    @track_id = 10;

-- Invalid branch
EXEC AddStudent
    @F_name = 'Mona',
    @L_name = 'Kamal',
    @Email = 'mona.st@ex.com',
    @user_id = 151,
    @mngr_id = 28,
    @IntakeID = 15,
    @branchID = 999, 
    @track_id = 20;

-------------------------------------------
-- Success
EXEC AddIntake
    @intake_name = 'Intake-46-DE-Cairo',
    @start_year  = '2026-10-01',
    @end_year    = '2027-06-30',
    @training_mngr = 27,
    @branchID    = 14,
    @track_id    = 10;

--  Invalid years
EXEC AddIntake
    @intake_name = 'Intake-47-DE-Cairo',
    @start_year  = '2027-06-30',
    @end_year    = '2027-01-01',
    @training_mngr = 27,
    @branchID    = 14,
    @track_id    = 10;

--  Duplicate intake name
EXEC AddIntake
    @intake_name = 'Intake-45-DE-Cairo',
    @start_year  = '2025-10-01',
    @end_year    = '2026-06-30',
    @training_mngr = 27,
    @branchID    = 14,
    @track_id    = 10;

	--------------------------------
	--  Success
EXEC AddBranch
    @branch_name = 'Giza',
    @dept_id = 16,
    @mngr_id = 27;

--  Duplicate
EXEC AddBranch
    @branch_name = 'Cairo',
    @dept_id = 16,
    @mngr_id = 27;

--  Invalid dept
EXEC AddBranch
    @branch_name = 'Sharm',
    @dept_id = 999,
    @mngr_id = 27;
---------------------------------
-- Success
EXEC AddTrack
    @track_name = 'Cyber Security',
    @mngr_id = 28;

-- Duplicate
EXEC AddTrack
    @track_name = 'DE',
    @mngr_id = 27;

--  Invalid manager
EXEC AddTrack
    @track_name = 'Cloud Computing',
    @mngr_id = 999;
-----------------------------------
-- Random Exam Test
EXEC CreateExamRandom
    @Exam_type = 'Final',
    @Exam_date = '2026-02-25',
    @Start_time = '10:00',
    @End_time   = '12:00',
    @Total_time = 120,
    @Allowance_option = 1,
    @Year = 2026,
    @Crs_id = 29,
    @inst_id = 20,
    @intakeID = 14,
    @Num_MCQ = 2,
    @Num_TF = 1,
    @Num_Text = 1;
------------------------------------------
-- Manual Exam Test
EXEC CreateExamManual
    @Exam_type = 'Quiz',
    @Exam_date = '2026-02-28',
    @Start_time = '13:00',
    @End_time   = '14:00',
    @Total_time = 60,
    @Allowance_option = 0,
    @Year = 2026,
    @Crs_id = 30,
    @inst_id = 21,
    @intakeID = 15,
    @Question_id = 46;
------------------------------------
-- Test creating new users
EXEC sp_CreateUser @Username = 'tm_test', @Password = '12345', @Role = 'Training_Manager',@isactive = True;
EXEC sp_CreateUser @Username = 'st_test', @Password = '12345', @Role = 'Student',@isactive = True;
EXEC sp_CreateUser @Username = 'ins_test', @Password = '12345', @Role = 'Instructor',@isactive = True;
-----------------------------------------

-- Successful login
EXEC sp_Login @Username = 'tm_test', @Password = '12345';

-- Invalid login
EXEC sp_Login @Username = 'tm_test', @Password = 'wrongpass';
EXEC sp_Login @Username = 'nonexistent', @Password = '12345';













