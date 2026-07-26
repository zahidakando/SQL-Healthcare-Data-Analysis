30 Days SQL Micro Course Assignment Answer PDF
1.	Total Number of Patients
Find the total number of patients across all hospitals.

Answer:
SELECT hospital_name,
SUM(patients_count) AS Total_Patient
FROM Hospital
GROUP BY hospital_name
ORDER BY Total_Patient DESC;


2.	Average Number of Doctors per Hospital
Retrieve the average count of doctors available in each hospital.

Answer:

SELECT hospital_name,
AVG(doctors_count)AS Average_Doctors
FROM Hospital
GROUP BY hospital_name
ORDER BY Average_Doctors DESC

3.	Top 3 Departments with the Highest Number of Patients
Find the top 3 hospital departments that have the highest number of patients.

Answer:

SELECT department,
SUM(patients_count)AS Total_Patients
FROM Hospital
GROUP BY department
ORDER BY Total_Patients DESC;

4.	Hospital with the Maximum Medical Expenses
Identify the hospital that recorded the highest medical expenses.

Answer:

SELECT hospital_name,
SUM(medical_expenses)AS Total_Expense
FROM Hospital
GROUP BY hospital_name
ORDER BY Total_Expense DESC
LIMIT 1;




5.	Daily Average Medical Expenses
Calculate the average medical expenses per day for each hospital.

Answer:

SELECT AVG(
medical_expenses / NULLIF((discharge_date - admission_date), 0))
AS overall_daily_avg_expense
FROM hospital;

6.	Longest Hospital Stay
Find the patient with the longest stay by calculating the difference between Discharge Date and Admission Date.

Answer:

SELECT *,
(discharge_date - admission_date) AS stay_days
FROM hospital
ORDER BY stay_days DESC
LIMIT 1;

7.	Total Patients Treated Per City
Count the total number of patients treated in each city.

Answer:

SELECT location, SUM(patients_count) AS Total_Patients
FROM Hospital
GROUP BY location;

8.	Average Length of Stay Per Department
Calculate the average number of days patients spend in each department.

Answer:

SELECT department,AVG(discharge_date - admission_date) AS Average_Spent
FROM Hospital
GROUP BY department;


9.	Identify the Department with the Lowest Number of Patients
Find the department with the least number of patients.

Answer:

SELECT department,SUM(patients_count)AS total_patients
FROM Hospital
GROUP BY department
ORDER BY total_patients LIMIT 1;



10.	Monthly Medical Expenses Report
Group the data by month and calculate the total medical expenses for each month.

Answer:

SELECT
DATE_TRUNC('month', admission_date) AS month,
SUM(medical_expenses) AS total_medical_expenses
FROM hospital
GROUP BY DATE_TRUNC('month', admission_date)
ORDER BY month;

