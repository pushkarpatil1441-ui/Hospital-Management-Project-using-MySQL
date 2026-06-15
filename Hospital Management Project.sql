Create database HospitaL_Management;
use Hospital_Management;

create table patient(
Patient_ID int,
Name varchar(20),
Age int,
Gender varchar(50),
City varchar(50)
);

alter table patient
rename h_m_patient;

select * from h_m_patient;

select * from h_m_admission;

set sql_safe_updates= 0;

update h_m_admission
set AdmissionDate = str_to_date(AdmissionDate,'%Y-%m-%d %H:%i:%s');

alter table h_m_admission
modify AdmissionDate datetime;

desc h_m_admission;

update h_m_admission
set DischargeDate = str_to_date(DischargeDate,"%Y-%m-%d %H:%i:%s");

alter table h_m_admission
modify DischargeDate datetime;

select * from h_m_billing;
desc h_m_billing;

select * from h_m_resourses;
desc h_m_resourses;

select * from h_m_patient;
desc h_m_patient;

select * from h_m_doctors;
desc h_m_doctors;

select * from h_m_patient;
select * from h_m_admission;
select * from h_m_doctors;

# 1. find the name of patient and doctor for patient id 76
select p.Patient_ID,p.Name,d.DoctorID,d.DoctorName from h_m_patient p left join h_m_admission a
on p.Patient_ID = a.PatientID right join h_m_doctors d on d.DoctorID = a.DoctorID where p.Patient_ID = 76;

# 1. List all patients who live in City A.
select Patient_ID,Name,City from h_m_patient where City = "City A";

# 2.	Find the names of doctors who specialize in Cardiology.
select DoctorName,Specialty from h_m_doctors where Specialty = "Cardiology"; 

# 3.	Show all admissions that happened in the ICU department.
select * from h_m_admission where Department = "ICU";

# 4.	Display the billing details where the payment method is Insurance.
select * from h_m_billing where PaymentMethod = "Insurance";

# 5.	Retrieve the names of patients who are under 18 years old.
select * from h_m_patient where Age < 18;

# 6.	Find the top 5 patients by age.
select * from h_m_Patient order by Age desc limit 5;

# 7.	Show the total number of admissions per department.
select Department,count(AdmissionID) from h_m_admission group by Department;

# 8.	List patients along with their assigned doctor names using a join.
select Patient_ID,Name,DoctorName from h_m_Patient p 
join h_m_admission a on p.Patient_ID = a.PatientID 
join h_m_doctors d on d.DoctorID = a.DoctorID;

# 9.	Find the average billing amount for each payment method.
select PaymentMethod,avg(Amount) from h_m_billing group by PaymentMethod;

# 10.	Display all admissions where the discharge date is later than admission date by more than 5 days.
select * from h_m_admission where datediff(DischargeDate,AdmissionDate) > 5;

# 11.	Find the doctor who has treated the maximum number of patients.
 select DoctorID,count(PatientID) from h_m_admission group by DoctorID order by count(PatientID) desc limit 1;

# 12.	Show the total billing amount collected by each department.
select a.Department,sum(b.Amount) from h_m_admission a join h_m_billing b on a.AdmissionID = b.AdmissionID group by a.Department;

# 13.	List patients who have been admitted more than once.
select PatientID,count(AdmissionID) from h_m_admission group by PatientID having count(AdmissionID) > 1; 

# 14.	Find the most frequently used resource type in each department.
select Department,max(ResourceType) from h_m_resourses group by Department;

# 15.	Display the top 3 highest billing amounts along with patient and doctor details.
select PatientID,DoctorID,max(Amount) from h_m_admission a join h_m_billing b 
on a.AdmissionID = b.AdmissionID group by PatientID,DoctorID order by max(Amount) desc limit 3;

# 16.	Find the average length of stay (DischargeDate - AdmissionDate) for each department.
select Department,avg(datediff(DischargeDate,AdmissionDate)) from h_m_admission group by Department;

# 17.	Show the patients who were admitted under multiple doctors.
select a.PatientID,count(d.DoctorID) from h_m_admission a join h_m_doctors d on a.DoctorID = d.DoctorID group by PatientID order by count(DoctorID) desc;

select PatientID,count(DoctorID) from h_m_admission group by PatientID order by count(DoctorID) desc;

# 18.	Find the department with the highest revenue from billing.
select Department,sum(Amount) from h_m_admission a join h_m_billing b on a.AdmissionID = b.AdmissionID group by Department order by sum(Amount) desc limit 1;

# 19.	List the patients who paid via card and stayed in ICU.
select PatientID,Department,PaymentMethod from h_m_admission a join h_m_billing b on a.AdmissionID = b.AdmissionID where Department = "ICU" and PaymentMethod = "Card";

# 20.	Rank doctors by the total billing amount generated from their patients.
select DoctorID,PatientID,sum(Amount),dense_rank() over (partition by DoctorID order by sum(Amount) desc)rk
from h_m_admission a join h_m_billing b on a.AdmissionID = b.AdmissionID group by DoctorID,PatientID;
