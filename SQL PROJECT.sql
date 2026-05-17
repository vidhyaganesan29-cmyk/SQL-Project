create database hospital_db;
use hospital_db;
#PATIENT TABLE

CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    name VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    phone VARCHAR(15),
    disease VARCHAR(100),
    admission_date DATE
);


INSERT INTO patients VALUES
(1,'Arun Kumar',34,'Male','9876543210','Fever','2026-01-10'),
(2,'Priya Sharma',28,'Female','9876543211','Diabetes','2026-01-12'),
(3,'Rahul Das',45,'Male','9876543212','Heart Issue','2026-01-15'),
(4,'Meena Devi',30,'Female','9876543213','Migraine','2026-01-18'),
(5,'Suresh Patel',52,'Male','9876543214','BP','2026-01-20'),
(6,'Anita Roy',26,'Female','9876543215','Fever','2026-01-22'),
(7,'Karan Singh',40,'Male','9876543216','Asthma','2026-01-25'),
(8,'Neha Gupta',33,'Female','9876543217','Allergy','2026-01-26'),
(9,'Ravi Verma',60,'Male','9876543218','Diabetes','2026-01-27'),
(10,'Pooja Mehta',22,'Female','9876543219','Cold','2026-01-28'),
(11,'Ajay Kumar',36,'Male','9876543220','Fever','2026-02-01'),
(12,'Sneha Reddy',29,'Female','9876543221','Skin Infection','2026-02-02'),
(13,'Vikram Rao',50,'Male','9876543222','Heart Issue','2026-02-03'),
(14,'Deepa Iyer',41,'Female','9876543223','BP','2026-02-05'),
(15,'Ramesh Gupta',55,'Male','9876543224','Diabetes','2026-02-07'),
(16,'Kavita Joshi',31,'Female','9876543225','Migraine','2026-02-09'),
(17,'Manoj Sharma',48,'Male','9876543226','Asthma','2026-02-11'),
(18,'Sunita Nair',38,'Female','9876543227','Fever','2026-02-12'),
(19,'Harish Patel',44,'Male','9876543228','Allergy','2026-02-13'),
(20,'Lakshmi Devi',35,'Female','9876543229','Cold','2026-02-14');


#DOCTOR TABLE

CREATE TABLE doctor_schedules (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100),
    specialization VARCHAR(100),
    available_day VARCHAR(20),
    available_time VARCHAR(50)
);

INSERT INTO doctor_schedules VALUES
(1,'Dr. Rajesh','Cardiologist','Monday','10AM-2PM'),
(2,'Dr. Anita','Dermatologist','Tuesday','11AM-3PM'),
(3,'Dr. Kumar','General Physician','Wednesday','9AM-1PM'),
(4,'Dr. Sneha','Neurologist','Thursday','10AM-2PM'),
(5,'Dr. Vikram','Orthopedic','Friday','12PM-4PM'),
(6,'Dr. Meera','Gynecologist','Saturday','9AM-1PM'),
(7,'Dr. Arjun','ENT','Monday','2PM-6PM'),
(8,'Dr. Pooja','Pediatrician','Tuesday','10AM-2PM'),
(9,'Dr. Ravi','Cardiologist','Wednesday','11AM-3PM'),
(10,'Dr. Nisha','Dentist','Thursday','9AM-12PM'),
(11,'Dr. Sanjay','Orthopedic','Friday','1PM-5PM'),
(12,'Dr. Deepa','Neurologist','Saturday','10AM-2PM'),
(13,'Dr. Manoj','General Physician','Monday','8AM-12PM'),
(14,'Dr. Kavita','Dermatologist','Tuesday','1PM-4PM'),
(15,'Dr. Suresh','ENT','Wednesday','2PM-6PM');


#BILLING TABLE

CREATE TABLE billing (
    bill_id INT PRIMARY KEY,
    patient_id INT,
    treatment VARCHAR(100),
    doctor_fee DECIMAL(10,2),
    medicine_cost DECIMAL(10,2),
    total_amount DECIMAL(10,2),
    payment_status VARCHAR(20),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
);


INSERT INTO billing VALUES
(1,1,'General Checkup',500,300,800,'Paid'),
(2,2,'Diabetes Test',700,400,1100,'Paid'),
(3,3,'Heart Scan',2000,800,2800,'Pending'),
(4,4,'Migraine Treatment',600,200,800,'Paid'),
(5,5,'BP Check',500,150,650,'Paid'),
(6,6,'Fever Treatment',400,200,600,'Paid'),
(7,7,'Asthma Treatment',900,350,1250,'Pending'),
(8,8,'Allergy Test',800,300,1100,'Paid'),
(9,9,'Diabetes Check',700,300,1000,'Pending'),
(10,10,'Cold Treatment',300,150,450,'Paid'),
(11,11,'Fever Check',400,200,600,'Paid'),
(12,12,'Skin Treatment',800,250,1050,'Pending'),
(13,13,'Heart Consultation',1500,500,2000,'Paid'),
(14,14,'BP Treatment',600,200,800,'Paid'),
(15,15,'Diabetes Treatment',900,300,1200,'Pending');



                                   #SECTION 1 - PATIENT ANALYSIS
# 1 Find total number of patients.
select count(*) as total_patients
from patients;

# 2 Find average age of patients.
select avg(age) as avg_age
from patients;

# 3 Find maximum patient age.
select max(age) as max_age
from patients;

# 4 Find minimum patient age.
select min(age) as min_age
from patients;

# 5 Count patients per disease.
select disease, count(*) as patient_count
from patient
group by disease;

# 6 Find diseases affecting more than 2 patients.
select disease, count(*) 
from patients
group by disease
having count(*)>2;

# 7 Find diseases affecting exactly 1 patient.
select disease 
from patients
group by disease
having count(*)=1;

# 8 Find diseases affecting the highest number of patients.
select disease, count(*) as total
from patients
group by disease
order by  total desc
limit 1;

# 9 Find diseases affecting the least number of patients.
select disease, count(*) as total
from patients
group by disease
order by total asc
limit 1;

#aggreate conditions
# 10 Find diseases where average patient age is above 40.
select disease, avg(age)
from patients
group by disease
having avg(age) > 40;	

# 11 Find diseases where maximum patient age exceeds 50.
select disease, max(age)
from patients
group by disease
having max(age)>50;

# 12 Find diseases where minimum patient age is below 30.
select disease, min(age)
from patients
group by disease
having min(age)<30;

#admission analyze
# 13 Find admission dates with more than one patient.
select admission_date ,count(*)
from patients
group by admission_date
having count(*)>1;

# 14 Find number of patients admitted each day.
select admission_date ,count(*) as total
from patients
group by admission_date;

# 15 Find number of patients admitted each month.
select month(admission_date),count(*) as total
from patients
group by month (admission_date);

# 16 Find earliest admission date.
select min(admission_date) 
from patients;

# 17 Find latest admission date.
select max(admission_date)
from patients;

#DATE FILTER
# 18 Find patients admitted before Feb 1.
select*from patients
where admission_date < '2026-02-01';

# 19 Find patients admitted after Jan 25.
select*from patients
where admission_date > '2026-01-25';

# 20 Find patients admitted between two dates.
select*from patients
where admission_date between '2026-02-15'and'2026-02-05';

#MORE GROUP CONDITIONS
# 21 Find diseases where total patient age exceeds 100.
select disease, sum(age)
from patients
group by disease
having sum(age) > 100;

# 22 Find diseases with average patient age above hospital average.
select disease, avg(age)
from patients
group by disease
having avg(age) > (select avg(age) from patients);

#SUB QUERIES
# 23 Find patients older than average patient age
select *from patients where age > (select avg(age) from patients);

# 24 Find patients younger than average patient age.
 select *from patients where age < (select avg(age) from patients);
 
# 25 Find patients with same age.
select age, count(*)
from patients
group by age
having count(*) > 1;

# 26 Find diseases shared by multiple patients.
select disease from patients
group by disease
having count(*)>1;

# 27 Find patients whose disease contains 'Heart'.
select*from patients
where disease like'%heart%';

# 28 Find patients whose disease contains 'Allergy'.
select*from patients
where disease like '%allergy%';

# 29 Find diseases starting with 'A'.
select*from patients
where disease like 'a%';

# 30 Find diseases ending with 's'.
select*from patients
where disease like 's%';

# 31 Find diseases having exactly two patients.
select disease from patients
group by disease
having count(*)=2;

# 32 Find diseases having more male patients than female patients.
select disease from patients
group by disease
having sum(gender='male')>sum(gender='female');

# 33 Find diseases having more female patients than male patients.
select disease from patients
group by disease
having sum(gender='female')>sum(gender='male');

# 34 Find diseases where male patient count equals female count.
select disease from patients
group by disease
having sum(gender='male')=sum(gender='female');

# 35 Find diseases where average patient age exceeds 35.
select disease ,avg(age)
 from patients
 group by disease
 having avg(age)>35;
 
# 36 Rank diseases based on patient count.
select disease, count(*) as total,
rank() over (order by count(*) desc) as ranking
from patients
group by disease;

# 37 Find top 3 diseases with most patients.
select disease,count(*) as total
from patients
group by disease
order by total desc
limit 3;

# 38 Find bottom 3 diseases with least patients.
select disease,count(*) as total
from patients
group by disease
order by total asc
limit 3;

# 39 Find diseases with duplicate entries.
select disease  ,count(*) as total
from patients
group by disease
having count(*)>1;

# 40 Find distinct diseases.
select distinct  disease from  patients;

# 41 Find patient names with longest length.
select name from patients
where length (name)=(select max(length(name)) from patients);

# 42 Find patient names with shortest length.
select name from patients
where length(name)=(select min(length(name)) from patients);

# 43 Find patients admitted on the same date.
select admission_date, count(*)
from patients
group by admission_date
having count(*) > 1;

# 44 Find diseases appearing only once.
select disease
from patients
group by disease
having count(*) = 1;

# 45 Find diseases appearing more than once.
select disease from patients
group by disease
having count(*)>1;

# 46 Find patients whose age equals maximum age.
select*from patients
where age=(select max(age) from patients);

# 47 Find patients whose age equals minimum age.
select*from patients
where age=(select min(age) from patients);

# 48 Find patients whose admission date equals earliest date.
select*from patients
where admission_date=(select min(admission_date)from patients);

# 49 Find patients whose admission date equals latest date.
select*from patients
where admission_date=(select max(admission_date)from patients);

# 50 Rank patients based on age.
select patient_id, name, age,
rank() over (order by age desc) as age_rank
from patients;

# 51 Find top 5 oldest patients.
select*from patients
order by age desc
limit 5;

# 52 Find top 5 youngest patients.
select*from patients
order by age asc
limit 5;

# 53 Calculate running count of patients by admission date.
select admission_date,
count(*) over (order by admission_date) as running_total
from patients;

# 54 Calculate cumulative patient count.
select patient_id, name, admission_date,
count(*) over (order by admission_date
rows between unbounded  preceding and current row) as cumulative_count
FROM patients;

# 55 Find age difference from average age.
select name,age,
age-(select avg(age) from patients)as age_difference
from patients;

# 56 Calculate percentage of patients per disease.
select disease , count(*) *100.0/(select count(*) from patients) as percentage
from patients
group by disease;

# 57 Rank patients within each disease by age.
select patient_id, name, disease, age,
rank() over (partition by disease order by age desc) as disease_rank
from patients;

# 58 Find first patient admitted for each disease.
select *
from(
    select *,
    row_number() over (partition by disease order by admission_date) as rn
    from patients
) x
where rn = 1;
# 59 Find last patient admitted for each disease.
select *
from(
    select *,
    row_number() over (partition by disease order by admission_date desc) as rn
    from patients
) x
where rn=1;

# 60 Find disease with highest average age.
select disease , avg(age) as avg_age
from patients
group by disease
order by avg_age desc
limit 1;



                                  #SECTION - 2 BILLING ANALAZYE
                                  
create database hospital;
use hospital;

CREATE TABLE patient (
    patient_id INT PRIMARY KEY,
    name VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    phone VARCHAR(15),
    disease VARCHAR(100),
    admission_date DATE
);


INSERT INTO patient VALUES
(1,'Arun Kumar',34,'Male','9876543210','Fever','2026-01-10'),
(2,'Priya Sharma',28,'Female','9876543211','Diabetes','2026-01-12'),
(3,'Rahul Das',45,'Male','9876543212','Heart Issue','2026-01-15'),
(4,'Meena Devi',30,'Female','9876543213','Migraine','2026-01-18'),
(5,'Suresh Patel',52,'Male','9876543214','BP','2026-01-20'),
(6,'Anita Roy',26,'Female','9876543215','Fever','2026-01-22'),
(7,'Karan Singh',40,'Male','9876543216','Asthma','2026-01-25'),
(8,'Neha Gupta',33,'Female','9876543217','Allergy','2026-01-26'),
(9,'Ravi Verma',60,'Male','9876543218','Diabetes','2026-01-27'),
(10,'Pooja Mehta',22,'Female','9876543219','Cold','2026-01-28'),
(11,'Ajay Kumar',36,'Male','9876543220','Fever','2026-02-01'),
(12,'Sneha Reddy',29,'Female','9876543221','Skin Infection','2026-02-02'),
(13,'Vikram Rao',50,'Male','9876543222','Heart Issue','2026-02-03'),
(14,'Deepa Iyer',41,'Female','9876543223','BP','2026-02-05'),
(15,'Ramesh Gupta',55,'Male','9876543224','Diabetes','2026-02-07'),
(16,'Kavita Joshi',31,'Female','9876543225','Migraine','2026-02-09'),
(17,'Manoj Sharma',48,'Male','9876543226','Asthma','2026-02-11'),
(18,'Sunita Nair',38,'Female','9876543227','Fever','2026-02-12'),
(19,'Harish Patel',44,'Male','9876543228','Allergy','2026-02-13'),
(20,'Lakshmi Devi',35,'Female','9876543229','Cold','2026-02-14');


#DOCTOR TABLE

CREATE TABLE doctor_schedule (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100),
    specialization VARCHAR(100),
    available_day VARCHAR(20),
    available_time VARCHAR(50)
);

INSERT INTO doctor_schedule VALUES
(1,'Dr. Rajesh','Cardiologist','Monday','10AM-2PM'),
(2,'Dr. Anita','Dermatologist','Tuesday','11AM-3PM'),
(3,'Dr. Kumar','General Physician','Wednesday','9AM-1PM'),
(4,'Dr. Sneha','Neurologist','Thursday','10AM-2PM'),
(5,'Dr. Vikram','Orthopedic','Friday','12PM-4PM'),
(6,'Dr. Meera','Gynecologist','Saturday','9AM-1PM'),
(7,'Dr. Arjun','ENT','Monday','2PM-6PM'),
(8,'Dr. Pooja','Pediatrician','Tuesday','10AM-2PM'),
(9,'Dr. Ravi','Cardiologist','Wednesday','11AM-3PM'),
(10,'Dr. Nisha','Dentist','Thursday','9AM-12PM'),
(11,'Dr. Sanjay','Orthopedic','Friday','1PM-5PM'),
(12,'Dr. Deepa','Neurologist','Saturday','10AM-2PM'),
(13,'Dr. Manoj','General Physician','Monday','8AM-12PM'),
(14,'Dr. Kavita','Dermatologist','Tuesday','1PM-4PM'),
(15,'Dr. Suresh','ENT','Wednesday','2PM-6PM');


#BILLING TABLE

CREATE TABLE billing (
    bill_id INT PRIMARY KEY,
    patient_id INT,
    treatment VARCHAR(100),
    doctor_fee DECIMAL(10,2),
    medicine_cost DECIMAL(10,2),
    total_amount DECIMAL(10,2),
    payment_status VARCHAR(20),
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id)
);


INSERT INTO billing VALUES
(1,1,'General Checkup',500,300,800,'Paid'),
(2,2,'Diabetes Test',700,400,1100,'Paid'),
(3,3,'Heart Scan',2000,800,2800,'Pending'),
(4,4,'Migraine Treatment',600,200,800,'Paid'),
(5,5,'BP Check',500,150,650,'Paid'),
(6,6,'Fever Treatment',400,200,600,'Paid'),
(7,7,'Asthma Treatment',900,350,1250,'Pending'),
(8,8,'Allergy Test',800,300,1100,'Paid'),
(9,9,'Diabetes Check',700,300,1000,'Pending'),
(10,10,'Cold Treatment',300,150,450,'Paid'),
(11,11,'Fever Check',400,200,600,'Paid'),
(12,12,'Skin Treatment',800,250,1050,'Pending'),
(13,13,'Heart Consultation',1500,500,2000,'Paid'),
(14,14,'BP Treatment',600,200,800,'Paid'),
(15,15,'Diabetes Treatment',900,300,1200,'Pending');



# 1 Find total hospital revenue.
select sum(total_amount) as total_revenue
from billing;

# 2 Find average billing amount.
select avg(total_amount) as avg_bill
from billing;

# 3 Find highest billing amount.
select max(total_amount) as highest_bill
from billing;

# 4 Find lowest billing amount.
select min(total_amount) as lowset_bill
from billing;

# 5 Count billing records.
select count(*) as total_records
from billing;

# 6 Find treatments generating total revenue.
select sum(total_amount) as total_revenue
from billing
group by treatment;

# 7 Find treatments generating highest revenue.
select max(total_amount) as revenue
from billing
group by treatment
order by revenue desc
limit 1;

# 8 Find treatments generating lowest revenue.
select min(total_amount) as revenue
from billing
group by treatment
order by revenue asc
limit 2;

# 9 Find treatments performed most frequently.
select treatment,count(*) as frequency
from billing
group by treatment
order by frequency desc
limit 1;

# 10 Find treatments performed least frequently.
select treatment,count(*) as frequency
from billing
group by treatment
order by frequency asc
limit 3;

# 11 Find treatments where average bill exceeds 1000.
select treatment, avg(total_amount) as  avg_bill
from billing
group by treatment
having avg(total_amount) > 1000;

# 12 Find treatments where total revenue exceeds 2000.
select treatment,avg(total_amount) as avg_bill
from billing
group by treatment
having avg(total_amount)>2000;

# 13 Find treatments where billing count exceeds 2.
select treatment,count(*) as total_count
from billing
group by treatment
having count(*)>2;

# 14 Find treatments where minimum bill is below 600.
select treatment,min(total_amount)
from billing
group by treatment
having min(total_amount)<600;

# 15 Find treatments where maximum bill exceeds 1500.
select treatment,max(total_amount)
from billing
group by treatment
having max(total_amount)>1500;

# 16 Find patients with billing above average.
select *from billing
where total_amount > (select avg(total_amount) from billing);

# 17 Find patients with billing below average.
select*from billing
where total_amount < (select avg(total_amount) from billing);

# 18 Find bills equal to average billing.
select*from billing
where total_amount = (select avg(total_amount) from billing);

# 19 Find bills above maximum medicine cost.
select*from billing
where total_amount>(select max(medicine_cost) from billing);

# 20 Find bills where medicine cost exceeds doctor fee.
select*from billing
where medicine_cost<doctor_fee;

# 21 Find bills where doctor fee exceeds medicine cost.
select*from billing
where doctor_fee>medicine_cost;

# 22 Find pending payment bills.
select*from billing
where payment_status='payment';

# 23 Count pending payment bills.
select count(*) as pending_count
from billing
where payment_status='payment';

# 24 Count paid bills.
select count(*) as paid_count
from billing
where payment_status='paid';

# 25 Find treatments with pending payments.
select treatment from billing
where payment_status='pending';

# 26 Find treatments with paid payments.
select treatment from billing
where payment_status='paid';

# 27 Find average medicine cost per treatment.
select treatment,avg(medicine_cost) as avg_medicine
from billing
group by treatment;

# 28 Find maximum medicine cost per treatment.
select treatment, max(medicine_cost) as max_medicine
from billing
group by treatment;

# 29 Find minimum medicine cost per treatment.
select treatment,min(medicine_cost) as min_medicine
from billing
group by treatment;

# 30 Find treatments with medicine cost above average.
select * from billing
where medicine_cost>(select avg(medicine_cost) from billing);

# 31 Find treatments with medicine cost below average.
select*from billing
where medicine_cost<(select avg(medicine_cost)from billing);

# 32 Find second highest bill.
select max(total_amount) from billing
where total_amount < (select max(total_amount) from billing);

# 33 Find third highest bill.
select distinct total_amount
from billing
order by total_amount desc
limit 1 offset 2;

# 34 Find top 3 billing amounts.
select total_amount
from billing
order by total_amount desc
limit 3;

# 35 Find top 5 medicine costs.
select medicine_cost from billing
order by medicine_cost desc
limit 5;

# 36 Find billing grouped by treatment.
select treatment from billing
group by treatment;

# 37 Find revenue per treatment.
select treatment, sum(total_amount) as revenue
from billing
group by treatment;

# 38 Find average billing per treatment.
select treatment, avg(total_amount) as avg_bill from billing
group by treatment;

# 39 Find total doctor fee collected per treatment.
select treatment,sum(doctor_fee) as total_doctor_fee from billing
group by treatment;

# 40 Find total medicine cost per treatment.
select treatment,sum(medicine_cost) as total_medicine_cost from billing
group by treatment;

# 41 Find treatments with highest doctor fee total.
select treatment, sum(doctor_fee) as total_fee
from billing
group by treatment
order by total_fee desc
limit 1;

# 42 Find treatments with highest medicine cost total.
select treatment,sum(medicine_cost) as total_fee from billing
group by treatment
order by total_fee desc
limit 2;

# 43 Find billing percentage contribution per treatment.
select treatment,sum(total_amount) as revenue,
(sum(total_amount) / (select sum(total_amount) from billing)) * 100 as percentage
from billing
group by  treatment;

# 44 Calculate running revenue total.
select bill_id, total_amount,
sum(total_amount) over (order by bill_id) as running_total
from billing;

# 45 Calculate cumulative billing.
select bill_id,total_amount,
sum(total_amount) over (order by bill_id)as cumulative_total
from billing;

# 46 Rank treatments based on revenue.
select treatment,sum(total_amount) as revenue,
rank() over (order by sum(total_amount) desc) as rank_revenue
from billing
group by treatment;

# 47 Rank treatments based on billing count.
select treatment,count(total_amount) as bill_count,
rank() over(order by count(*) desc)as rank_count
from billing
group by treatment; 

# 48 Rank bills based on amount.
select bill_id, total_amount,
rank() over (order by total_amount desc) as rank_bill
from  billing

# 49 Rank bills based on medicine cost.
SELECT bill_id, medicine_cost,
RANK() OVER (ORDER BY medicine_cost DESC) AS rank_medicine
FROM billing;

# 50 Rank bills based on doctor fee.
select bill_id,doctor_fee,
rank() over (order by doctor_fee desc)as rank_doctor_fee
from billing;

# 51 Find treatments with more than one patient.
select treatment ,count(patient_id) from billing
group by treatment
having count(patient_id)>1;

# 52 Find patients with multiple billing records.
select treatment,count(*) from billing
group by treatment
having count(*)>1;

# 53 Find treatments used by more than 2 patients.
select treatment,count(patient_id) from billing
group by treatment
having count(patient_id)>2;

# 54 Find treatments used by exactly one patient.
select treatment from billing
group by treatment
having count(patient_id)=1;

# 55 Find treatments used by exactly two patients.
select treatment from billing
group by treatment
having count(patient_id)=2;

# 56 Find bills where total equals doctor fee + medicine cost.
select*from billing
where total_amount = doctor_fee + medicine_cost;

# 57 Find incorrect billing totals.
select *from billing
where total_amount <> doctor_fee + medicine_cost;

# 58 Find patients whose billing equals maximum billing.
select *from billing
where total_amount = (select max(total_amount) from billing);

# 59 Find patients whose billing equals minimum billing.
select*from billing
where total_amount=(select min(total_amount)from billing);

# 60 Find billing above treatment average.
select *from billing b
where total_amount >
(
select avg(total_amount)
from billing
where treatment = b.treatment
);
# 61 Find billing below treatment average.
select *from billing b
where total_amount <
(
select avg(total_amount)
from billing
where treatment = b.treatment
);

# 62 Rank bills within each treatment.
select bill_id, treatment, total_amount,
rank() over (partition by treatment order by total_amount desc) as rank_treatment
from billing;

# 63 Find highest bill per treatment.
select treatment ,max(total_amount) from billing
group by treatment;

# 64 Find lowest bill per treatment.
select treatment,min(total_amount) from billing
group by treatment;

# 65 Find second highest bill per treatment.
select *from (
select bill_id, treatment, total_amount,
rank() over (partition by treatment order by total_amount desc) r
from billing
) x
where r = 2;

# 66 Find running total per treatment.
select bill_id, treatment, total_amount,
sum(total_amount) over(partition by treatment order by bill_id) as running_total
from billing;

# 67 Find revenue difference from average.
select bill_id, total_amount,
total_amount - avg(total_amount) over() as difference
from billing;

# 68 Find percentage share per bill.
select bill_id, total_amount,
(total_amount / sum(total_amount) over()) * 100 as percentage_share
from billing;

# 69 Find cumulative medicine cost.
select bill_id, medicine_cost,
sum(medicine_cost) over(order by bill_id) as cumulative_medicine
from billing;

# 70 Find cumulative doctor fee.
select bill_id, doctor_fee,
sum(doctor_fee) over(order by bill_id) as cumulative_doctor_fee
from billing;

                                         #SECTION 3 — JOIN QUERIES 
# 1 Show patient name with billing amount.
select p.name, b.total_amount
from patient p
join billing b on p.patient_id = b.patient_id;

# 2 Show patient name with treatment.
select p.name, b.treatment
from patient p
join billing b on p.patient_id = b.patient_id;

# 3 Show patient name with doctor fee.
select p.name,b.doctor_fee
from patient p
join billing b on p.patient_id=b.patient_id;

# 4 Show patient name with medicine cost.
select p.name,b.medicine_cost
from patient p
join billing b on p.patient_id=b.patient_id;

# 5 Show patient name with payment status.
select p.name,b.payment_status
from patient p
join billing b on p.patient_id=b.patient_id;

# 6 Show patient name, disease, and treatment.
select p.name,p.disease,b.treatment
from patient p
join billing b on p.patient_id=b.patient_id;

# 7 Show patient name, age, and billing amount.
select p.name, p.age, b.total_amount
from patient p
join billing b on p.patient_id = b.patient_id;

# 8 Show patient name with admission date and bill.
select p.name,p.admission_date,b.total_amount
from patient p
join billing b on p.patient_id=b.patient_id;

# 9 Show patients with pending payments.
select p.name, b.total_amount
from patient p
join billing b on p.patient_id = b.patient_id
where b.payment_status = 'pending';

# 10 Show patients with paid bills.
select p.name, b.total_amount
from patient p
join billing b on p.patient_id = b.patient_id
where b.payment_status = 'paid';

# 11 Find patients whose bill exceeds 1000.
select p.name,b.total_amount
from patient p 
join billing b on p.patient_id=b.patient_id
where b.total_amount>1000;

# 12 Find patients whose bill is below 800.
select p.name,b.total_amount
from patient p
join billing b on p.patient_id=b.patient_id
where b.total_amount<800;

# 13 Find patients with highest billing.
select p.name,b.total_amount
from patient p
join billing b on p.patient_id=b.patient_id
where b.total_amount = (select max(total_amount) from billing);

# 14 Find patients with lowest billing.
select p.name,b.total_amount
from patient p
join billing b on p.patient_id=b.patient_id
where b.total_amount = (select min(total_amount) from billing);

# 15 Find patients with billing above hospital average.
select p.name,b.total_amount
from patient p
join billing b on p.patient_id=b.patient_id
where b.total_amount >(select avg(total_amount) from billing);

# 16 Find diseases generating highest revenue.
select p.disease, sum(b.total_amount) as revenue
from patient p
join billing b on p.patient_id = b.patient_id
group by p.disease
order by revenue desc
limit 1;

# 17 Find diseases generating lowest revenue.
select p.disease, sum(b.total_amount) as revenue
from patient p
join billing b on p.patient_id = b.patient_id
group by p.disease
order by revenue asc
limit 1;
# 18 Find revenue per disease.
select p.disease, sum(b.total_amount) as revenue
from patient p
join billing b on p.patient_id = b.patient_id
group by p.disease;

# 19 Find average billing per disease.
select p.disease,avg(b.total_amount) from patient p
join billing b on p.patient_id=b.patient_id
group by p.disease;

# 20 Find maximum billing per disease.
select p.disease,max(total_amount) from patient p 
join billing b on p.patient_id=b.patient_id
group by p.disease;

# 21 Find minimum billing per disease.
select p.disease ,min(total_amount) from patient p 
join billing b on p.patient_id=b.patient_id
group by p.disease;

# 22 Find diseases with most treatments.
select p.disease, count(*) as total
from patient p
join billing b on p.patient_id = b.patient_id
group by p.disease
order by total desc
limit 1;

# 23 Find diseases with least treatments.
select p.disease, count(*) as total
from patient p
join billing b on p.patient_id = b.patient_id
group by p.disease
order by total
limit 1;

# 24 Find patients treated for heart issues.
select p.name
from patient p
where p.disease = 'heart issue';

# 25 Find patients treated for fever.
select p.name from patient p 
where p.disease='fever';

# 26 Find female patients with pending bills.
select p.name from patient p 
join billing b on p.patient_id = b.patient_id
where p.gender = 'female'
and b.payment_status = 'pending';

# 27 Find male patients with paid bills.
select p.name from patient p 
join billing b on p.patient_id = b.patient_id
where p.gender = 'male'
and b.payment_status = 'paid';

# 28 Find total billing per patient name.
select p.name, sum(b.total_amount) as total_bill
from patient p
join billing b on p.patient_id = b.patient_id
group by p.name;

# 29 Find patient with maximum medicine cost.
select p.name,b.medicine_cost from patient p 
join billing b on p.patient_id=b.patient_id
order by b.medicine_cost desc
limit 1;

# 30 Find patient with maximum doctor fee.
select p.name,b.doctor_fee from patient p 
join billing b on p.patient_id=b.patient_id
order by b.doctor_fee desc
limit 2;

# 31Find patient spending most money.
select p.name, sum(b.total_amount) as total
from patient p
join billing b on p.patient_id = b.patient_id
group by p.name
order by total desc
limit 1;

# 32 Find patient spending least money.
select p.name, sum(b.total_amount) as total
from patient p
join billing b on p.patient_id = b.patient_id
group by p.name
order by total asc
limit 1;

# 33 Find patients with multiple treatments.
select p.name, count(*) 
from patient p
join billing b on p.patient_id = b.patient_id
group by p.name
having count(*) > 1;

# 34 Find treatments used by multiple diseases.
select b.treatment, count(distinct p.disease)
from patient p
join billing b on p.patient_id = b.patient_id
group by b.treatment
having count(distinct p.disease) > 1;

# 35 Find treatments used by single disease.
select b.treatment
from patient p
join billing b on p.patient_id = b.patient_id
group by b.treatment
having count(distinct p.disease) = 1;

# 36 Find patients admitted in January with bills above 1000.
select p.name, b.total_amount
from patient p
join billing b on p.patient_id = b.patient_id
where month(p.admission_date) = 1
and b.total_amount > 1000;
# 37 Find patients admitted in February with bills below 800.
select p.name, b.total_amount
from patient p
join billing b on p.patient_id = b.patient_id
where month(p.admission_date) = 1
and b.total_amount<800;

# 38 Find patients whose disease matches treatment keyword.
select p.name, p.disease, b.treatment
from patient p
join billing b on p.patient_id = b.patient_id
where b.treatment like concat('%', p.disease, '%');

# 39 Find patients whose disease differs from treatment keyword.
select p.name, p.disease, b.treatment
from patient p
join billing b on p.patient_id = b.patient_id
where b.treatment not like concat('%', p.disease, '%');

# 40 Find patient generating highest revenue.
select p.name, sum(b.total_amount) as revenue
from patient p
join billing b on p.patient_id = b.patient_id
group by p.name
order by revenue desc
limit 1;

# 41 Rank patients by billing.
select p.name, b.total_amount,
rank() over(order by b.total_amount desc) as rnk
from patient p
join billing b on p.patient_id = b.patient_id;

# 42 Rank patients by medicine cost.
select p.name, b.medicine_cost,
rank() over(order by b.medicine_cost desc) as rnk
from patient p
join billing b on p.patient_id = b.patient_id;

# 43 Rank patients by doctor fee.
select p.name, b.doctor_fee,
rank() over(order by b.doctor_fee desc) as rnk
from patient p
join billing b on p.patient_id = b.patient_id;

# 44 Rank patients within each disease by billing.
select p.name, p.disease, b.total_amount,
rank() over(partition by p.disease order by b.total_amount desc) as rnk
from patient p
join billing b on p.patient_id = b.patient_id;

# 45 Rank patients within each treatment by billing.
select p.name, b.treatment, b.total_amount,
rank() over(partition by b.treatment order by b.total_amount desc) as rnk
from patient p
join billing b on p.patient_id = b.patient_id;

# 46 Find highest billing patient per disease.
select *
from (
select p.name, p.disease, b.total_amount,
rank() over(partition by p.disease order by b.total_amount desc) r
from patient p
join billing b on p.patient_id = b.patient_id
) x
where r = 1;

# 47 Find lowest billing patient per disease.
select *
from (
select p.name, p.disease, b.total_amount,
rank() over(partition by p.disease order by b.total_amount desc) r
from patient p
join billing b on p.patient_id = b.patient_id
) x
where r = 1;

# 48 Find second highest billing patient per disease.
select *
from (
select p.name, p.disease, b.total_amount,
rank() over(partition by p.disease order by b.total_amount desc) r
from patient p
join billing b on p.patient_id = b.patient_id
) x
where r = 2;

# 49 Calculate revenue share per patient.
select p.name, b.total_amount,
(b.total_amount / sum(b.total_amount) over()) * 100 as revenue_share
from patient p
join billing b on p.patient_id = b.patient_id;

# 50 Calculate revenue share per disease.
select p.disease,
sum(b.total_amount) as revenue,
(sum(b.total_amount) / sum(sum(b.total_amount)) over()) * 100 as share
from patient p
join billing b on p.patient_id = b.patient_id
group by p.disease;

# 51 Find cumulative revenue by patient admission date.
select p.admission_date, b.total_amount,
sum(b.total_amount) over(order by p.admission_date) as cumulative_revenue
from patient p
join billing b on p.patient_id = b.patient_id;

# 52 Find cumulative billing by disease.
select p.disease, b.total_amount,
sum(b.total_amount) over(partition by p.disease order by b.bill_id) as cumulative_bill
from patient p
join billing b on p.patient_id = b.patient_id;

# 53 Find running total per patient.
select p.name, b.total_amount,
sum(b.total_amount) over(partition by p.name order by b.bill_id) as running_total
from patient p
join billing b on p.patient_id = b.patient_id;

# 54 Find billing difference from disease average.
select p.name, p.disease, b.total_amount,
b.total_amount - avg(b.total_amount) over(partition by p.disease) as difference
from patient p
join billing b on p.patient_id = b.patient_id;

# 55 Find billing difference from hospital average.
select p.name, b.total_amount,
b.total_amount - avg(b.total_amount) over() as difference
from patient p
join billing b on p.patient_id = b.patient_id;

# 56 Find treatments whose revenue exceeds disease average revenue.
select b.treatment, sum(b.total_amount) as revenue
from patient p
join billing b on p.patient_id = b.patient_id
group by b.treatment
having revenue >
(select avg(total_amount) from billing);

# 57 Find patients whose billing exceeds disease average billing.
select p.name, b.total_amount
from patient p
join billing b on p.patient_id = b.patient_id
where b.total_amount >
(
select avg(b2.total_amount)
from patient p2
join billing b2 on p2.patient_id = b2.patient_id
where p2.disease = p.disease
);

# 58 Find diseases whose revenue exceeds hospital average revenue.
select p.disease, sum(b.total_amount) as revenue
from patient p
join billing b on p.patient_id = b.patient_id
group by p.disease
having revenue >
(select avg(total_amount) from billing);

# 59 Find patients whose billing equals second highest bill.
select p.name, b.total_amount
from patient p
join billing b on p.patient_id = b.patient_id
where b.total_amount =
(
select distinct total_amount
from billing
order by total_amount desc
limit 1 offset 1
);

# 60 Find patients whose billing equals third highest bill.
select p.name, b.total_amount
from patient p
join billing b on p.patient_id = b.patient_id
where b.total_amount =
(
select distinct total_amount
from billing
order by total_amount desc
limit 1 offset 2
);

# 61 Find diseases with revenue above 2000.
select p.disease, sum(b.total_amount) as revenue
from patient p
join billing b on p.patient_id = b.patient_id
group by p.disease
having revenue > 2000;

# 62 Find diseases with revenue below 1000.
select p.disease, sum(b.total_amount) as revenue
from patient p
join billing b on p.patient_id = b.patient_id
group by p.disease
having revenue < 1000;

# 63 Find diseases generating more than average revenue.
select p.disease, sum(b.total_amount) as revenue
from patient p
join billing b on p.patient_id = b.patient_id
group by p.disease
having revenue >
(select avg(total_amount) from billing);

# 64 Find patients generating more than average revenue.
select p.name, sum(b.total_amount) as revenue
from patient p
join billing b on p.patient_id = b.patient_id
group by p.name
having revenue >
(select avg(total_amount) from billing);

# 65 Find treatments generating more than average revenue.
select b.treatment, sum(b.total_amount) as revenue
from billing b
group by b.treatment
having revenue >
(select avg(total_amount) from billing);

# 66 Find cumulative treatment revenue.
select treatment, total_amount,
sum(total_amount) over(partition by treatment order by bill_id) as cumulative_revenue
from billing;

# 67 Find running average billing per treatment.
select treatment, total_amount,
avg(total_amount) over(partition by treatment order by bill_id) as running_avg
from billing;

# 68 Find patients contributing top 20% revenue.
select *
from (
select p.name, b.total_amount,
ntile(5) over(order by b.total_amount desc) as bucket
from patient p
join billing b on p.patient_id = b.patient_id
) x
where bucket = 1;

# 69 Find patients contributing bottom 20% revenue.
select *
from (
select p.name, b.total_amount,
ntile(5) over(order by b.total_amount) as bucket
from patient p
join billing b on p.patient_id = b.patient_id
) x
where bucket = 1;

# 70 Rank diseases based on revenue.
select p.disease,
sum(b.total_amount) as revenue,
rank() over(order by sum(b.total_amount) desc) as rnk
from patient p
join billing b on p.patient_id = b.patient_id
group by p.disease;


								#SECTION 4 — ADVANCED SQL (GROUP BY + HAVING + SUBQUERY + WINDOW) 
# 1 Find diseases with more than two patients.
select disease ,count(*) as patient_count from patient
group by disease
having count(*)>2;

#2 Find treatments generating revenue above 2000.
select treatment,sum(total_amount) as revenue
from billing
group by treatment
having sum(total_amount)>2000;

# 3 Find diseases where average billing exceeds hospital average.
select p.disease, avg(b.total_amount) as avg_bill
from patient p
join billing b on p.patient_id = b.patient_id
group by p.disease
having avg(b.total_amount) >
(select avg(total_amount) from billing);

# 4 Find treatments with billing count above average billing count.
select treatment, count(*) as bill_count
from billing
group by treatment
having count(*) >
(
select avg(cnt)
from (
select count(*) as cnt
from billing
group by treatment
) x
);

# 5 Find diseases with highest patient count.
select disease ,count(*) as total from patient
group by disease
order by total desc
limit 1;

# 6 Find diseases with lowest patient count.
select disease,count(*) as total from patient
group by disease
order by total asc 
limit 1;

# 7 Find treatments with highest revenue.
select treatment,sum(total_amount) as revenue 
from billing
group by treatment
order by revenue desc
limit 1;

# 8 Find treatments with lowest revenue.
select treatment,sum(total_amount) as revenue from billing
group by treatment
order by revenue asc
limit 1;

# 9 Find patients with billing greater than average billing.
select p.name, b.total_amount
from patient p
join billing b on p.patient_id = b.patient_id
where b.total_amount >
(select avg(total_amount) from billing);

# 10 Find patients with billing equal to maximum billing.
select p.name, b.total_amount
from patient p
join billing b on p.patient_id = b.patient_id
where b.total_amount =
(select max(total_amount) from billing);

# 11 Find patients with billing equal to minimum billing.
select p.name,b.total_amount from patient p 
join billing b on p.patient_id=b.patient_id
where b.total_amount=(select min(total_amount) from billing);

# 12 Find diseases whose revenue equals maximum disease revenue.
select disease
from (
select p.disease, sum(b.total_amount) as revenue
from patient p
join billing b on p.patient_id = b.patient_id
group by p.disease
) x
where revenue = (select max(revenue) from
(
select sum(b.total_amount) as revenue
from patient p
join billing b on p.patient_id = b.patient_id
group by p.disease
) y);

# 13 Find diseases whose revenue equals minimum disease revenue.
select disease
from (
select p.disease, sum(b.total_amount) as revenue
from patient p
join billing b on p.patient_id = b.patient_id
group by p.disease
) x
where revenue = (select min(revenue) from
(
select sum(b.total_amount) as revenue
from patient p
join billing b on p.patient_id = b.patient_id
group by p.disease
) y);

# 14 Find treatments whose revenue equals maximum treatment revenue.
select treatment
from (
select treatment, sum(total_amount) as revenue
from billing
group by treatment
) x
where revenue = (select max(revenue) from
(
select sum(total_amount) as revenue
from billing
group by treatment
) y);

# 15 Find treatments whose revenue equals minimum treatment revenue.
select treatment
from (
select treatment, sum(total_amount) as revenue
from billing
group by treatment
) x
where revenue = (select min(revenue) from
(
select sum(total_amount) as revenue
from billing
group by treatment
) y);

# 16 Rank patients by billing amount.
select p.name, b.total_amount,
rank() over(order by b.total_amount desc) as rnk
from patient p
join billing b on p.patient_id = b.patient_id;

# 17 Rank patients by doctor fee.
select p.name, b.doctor_fee,
rank() over(order by b.doctor_fee desc) as rnk
from patient p
join billing b on p.patient_id = b.patient_id;

# 18 Rank patients by medicine cost.
select p.name, b.medicine_cost,
rank() over(order by b.medicine_cost desc) as rnk
from patient p
join billing b on p.patient_id = b.patient_id;

# 19 Rank diseases by revenue.
select p.disease,
sum(b.total_amount) as revenue,
rank() over(order by sum(b.total_amount) desc) as rnk
from patient p
join billing b on p.patient_id = b.patient_id
group by p.disease;

# 20 Rank treatments by revenue.
select treatment,
sum(total_amount) as revenue,
rank() over(order by sum(total_amount) desc) as rnk
from billing
group by treatment;

# 21 Find top patient per disease using ROW_NUMBER().
select *
from (
select p.name, p.disease, b.total_amount,
row_number() over(partition by p.disease order by b.total_amount desc) as rn
from patient p
join billing b on p.patient_id = b.patient_id
) x
where rn = 1;

# 22 Find top treatment per disease using RANK().
select *
from (
select p.disease, b.treatment, sum(b.total_amount) as revenue,
rank() over(partition by p.disease order by sum(b.total_amount) desc) as rnk
from patient p
join billing b on p.patient_id = b.patient_id
group by p.disease, b.treatment
) x
where rnk = 1;

# 23 Find second highest bill per disease.
select *
from (
select p.name, p.disease, b.total_amount,
rank() over(partition by p.disease order by b.total_amount desc) r
from patient p
join billing b on p.patient_id = b.patient_id
) x
where r = 2;

# 24 Find third highest bill per disease.
select *
from (
select p.name, p.disease, b.total_amount,
rank() over(partition by p.disease order by b.total_amount desc) r
from patient p
join billing b on p.patient_id = b.patient_id
) x
where r = 3;

# 25 Calculate running revenue.
select bill_id, total_amount,
sum(total_amount) over(order by bill_id) as running_revenue
from billing;

# 26 Calculate cumulative revenue by treatment.
select treatment, total_amount,
sum(total_amount) over(partition by treatment order by bill_id) as cumulative_revenue
from billing;

# 27 Calculate cumulative revenue by disease.
select p.disease, b.total_amount,
sum(b.total_amount) over(partition by p.disease order by b.bill_id) as cumulative_revenue
from patient p
join billing b on p.patient_id = b.patient_id;

# 28 Find billing difference from average billing.
select bill_id, total_amount,
total_amount - avg(total_amount) over() as difference
from billing;

# 29 Find billing difference from disease average.
select p.name, p.disease, b.total_amount,
b.total_amount - avg(b.total_amount) over(partition by p.disease) as difference
from patient p
join billing b on p.patient_id = b.patient_id;

# 30 Calculate billing percentage contribution.
select bill_id, total_amount,
(total_amount / sum(total_amount) over()) * 100 as percentage
from billing;

# 31 Calculate percentage revenue per disease.
select p.disease,
sum(b.total_amount) as revenue,
(sum(b.total_amount) / sum(sum(b.total_amount)) over()) * 100 as percentage
from patient p
join billing b on p.patient_id = b.patient_id
group by p.disease;

# 32 Calculate percentage revenue per treatment.
select treatment,
sum(total_amount) as revenue,
(sum(total_amount) / sum(sum(total_amount)) over()) * 100 as percentage
from billing
group by treatment;

# 33 Find patients contributing highest revenue share.
select p.name, sum(b.total_amount) as revenue
from patient p
join billing b on p.patient_id = b.patient_id
group by p.name
order by revenue desc
limit 1;

# 34 Find treatments contributing highest revenue share.
select treatment, sum(total_amount) as revenue
from billing
group by treatment
order by revenue desc
limit 1;

# 35 Find diseases contributing highest revenue share.
select p.disease, sum(b.total_amount) as revenue
from patient p
join billing b on p.patient_id = b.patient_id
group by p.disease
order by revenue desc
limit 1;

# 36 Find patients above disease average billing.
select p.name, p.disease, b.total_amount
from patient p
join billing b on p.patient_id = b.patient_id
where b.total_amount >
(
select avg(b2.total_amount)
from patient p2
join billing b2 on p2.patient_id = b2.patient_id
where p2.disease = p.disease
);

# 37 Find patients below disease average billing.
select p.name, p.disease, b.total_amount
from patient p
join billing b on p.patient_id = b.patient_id
where b.total_amount <
(
select avg(b2.total_amount)
from patient p2
join billing b2 on p2.patient_id = b2.patient_id
where p2.disease = p.disease
);
# 38 Find treatments above hospital average revenue.
select treatment, sum(total_amount) as revenue
from billing
group by treatment
having revenue >
(select avg(total_amount) from billing);

# 39 Find diseases above hospital average revenue.
select p.disease, sum(b.total_amount) as revenue
from patient p
join billing b on p.patient_id = b.patient_id
group by p.disease
having revenue >
(select avg(total_amount) from billing);

# 40 Find patients whose billing exceeds treatment average.
select p.name, b.treatment, b.total_amount
from patient p
join billing b on p.patient_id = b.patient_id
where b.total_amount >
(
select avg(total_amount)
from billing
where treatment = b.treatment
);

# 41 Find patients whose billing is below treatment average.
select p.name, b.treatment, b.total_amount
from patient p
join billing b on p.patient_id = b.patient_id
where b.total_amount <
(
select avg(total_amount)
from billing
where treatment = b.treatment
);

# 42 Find diseases whose billing count exceeds hospital average billing count.
select p.name, b.treatment, b.total_amount
from patient p
join billing b on p.patient_id = b.patient_id
where b.total_amount <
(
select avg(total_amount)
from billing
where treatment = b.treatment
);

# 43 Find treatments whose billing count exceeds hospital average billing count.
select treatment, count(*) as bill_count
from billing
group by treatment
having bill_count >
(select avg(cnt)
 from (
 select count(*) cnt
 from billing
 group by treatment
 ) x);
 
# 44 Find diseases whose revenue exceeds treatment revenue of Fever.
select p.disease, sum(b.total_amount) as revenue
from patient p
join billing b on p.patient_id = b.patient_id
group by p.disease
having revenue >
(
select sum(total_amount)
from billing
where treatment like '%fever%'
);

# 45 Find treatments whose revenue exceeds treatment revenue of Cold.
select treatment, sum(total_amount) as revenue
from billing
group by treatment
having revenue >
(
select sum(total_amount)
from billing
where treatment like '%cold%'
);

# 46 Find diseases with patient count greater than median count.
select disease, count(*) as patient_count
from patient
group by disease
having patient_count >
(
select avg(cnt)
from (
select count(*) cnt
from patient
group by disease
) x
);

# 47 Find treatments with revenue greater than median revenue.
select treatment, sum(total_amount) as revenue
from billing
group by treatment
having revenue >
(
select avg(rev)
from (
select sum(total_amount) rev
from billing
group by treatment
) x
);

# 48 Rank treatments within diseases.
select p.disease, b.treatment, sum(b.total_amount) as revenue,
rank() over(partition by p.disease order by sum(b.total_amount) desc) rnk
from patient p
join billing b on p.patient_id = b.patient_id
group by p.disease, b.treatment;

# 49 Rank patients within diseases.
select p.name, p.disease, b.total_amount,
rank() over(partition by p.disease order by b.total_amount desc) rnk
from patient p
join billing b on p.patient_id = b.patient_id;

# 50 Rank diseases within gender.
select p.gender, p.disease, sum(b.total_amount) as revenue,
rank() over(partition by p.gender order by sum(b.total_amount) desc) rnk
from patient p
join billing b on p.patient_id = b.patient_id
group by p.gender, p.disease;

# 51 Find cumulative patient count per disease.
select disease, count(*) as patient_count,
sum(count(*)) over(order by disease) cumulative_count
from patient
group by disease;

# 52 Find cumulative billing per disease.
select p.disease, b.total_amount,
sum(b.total_amount) over(partition by p.disease order by b.bill_id) cumulative_bill
from patient p
join billing b on p.patient_id = b.patient_id;

# 53 Find cumulative billing per treatment.
select treatment, total_amount,
sum(total_amount) over(partition by treatment order by bill_id) cumulative_bill
from billing;

# 54 Find running average billing.
select bill_id, medicine_cost,
avg(medicine_cost) over(order by bill_id) running_avg
from billing;

# 55 Find running average medicine cost.
select bill_id, medicine_cost,
avg(medicine_cost) over(order by bill_id) running_avg
from billing;

# 56 Find running average doctor fee.
select bill_id, doctor_fee,
avg(doctor_fee) over(order by bill_id) running_avg
from billing;

# 57 Find patients whose billing exceeds running average.
select *
from (
select p.name, b.total_amount,
avg(b.total_amount) over(order by b.bill_id) running_avg
from patient p
join billing b on p.patient_id = b.patient_id
) x
where total_amount > running_avg;

# 58 Find treatments whose revenue exceeds running average.
select treatment, revenue
from (
select treatment, sum(total_amount) revenue,
avg(sum(total_amount)) over() running_avg
from billing
group by treatment
) x
where revenue > running_avg;

# 59 Find diseases whose revenue exceeds running average.
select disease, revenue
from (
select p.disease, sum(b.total_amount) revenue,
avg(sum(b.total_amount)) over() running_avg
from patient p
join billing b on p.patient_id = b.patient_id
group by p.disease
) x
where revenue > running_avg;

# 60 Find revenue difference from previous billing.
select bill_id, total_amount,
total_amount - lag(total_amount) over(order by bill_id) diff
from billing;

# 61 Find revenue difference from next billing.
select bill_id, total_amount,
lead(total_amount) over(order by bill_id) - total_amount diff
from billing;

# 62 Find billing gap between consecutive bills.
select bill_id, total_amount,
abs(total_amount - lag(total_amount) over(order by bill_id)) gap
from billing;

# 63 Find treatment revenue growth.
select treatment, total_amount,
total_amount - lag(total_amount) over(partition by treatment order by bill_id) growth
from billing;

# 64 Find revenue change from previous treatment.
select treatment, sum(total_amount) revenue,
sum(total_amount) - lag(sum(total_amount)) over(order by treatment) change
from billing
group by treatment;

# 65 Find patient billing growth.
select p.name, b.total_amount,
b.total_amount - lag(b.total_amount) over(partition by p.name order by b.bill_id) growth
from patient p
join billing b on p.patient_id = b.patient_id;

# 66 Find disease revenue growth.
select disease, revenue,
revenue - lag(revenue) over(order by disease) growth
from (
select p.disease, sum(b.total_amount) revenue
from patient p
join billing b on p.patient_id=b.patient_id
group by p.disease
) x;

# 67 Find treatments with increasing revenue trend.
select treatment, revenue
from (
select treatment,
sum(total_amount) revenue,
lag(sum(total_amount)) over(order by treatment) prev_revenue
from billing
group by treatment
) x
where revenue > prev_revenue;

# 68 Find treatments with decreasing revenue trend.
select treatment, revenue
from (
select treatment,
sum(total_amount) revenue,
lag(sum(total_amount)) over(order by treatment) prev_revenue
from billing
group by treatment
) x
where revenue > prev_revenue;

# 69 Find patients with increasing billing trend.
select name, total_amount
from (
select p.name, b.total_amount,
lag(b.total_amount) over(partition by p.name order by b.bill_id) prev
from patient p
join billing b on p.patient_id=b.patient_id
) x
where total_amount > prev;

# 70 Find patients with decreasing billing trend.
select name, total_amount
from (
select p.name, b.total_amount,
lag(b.total_amount) over(partition by p.name order by b.bill_id) prev
from patient p
join billing b on p.patient_id=b.patient_id
) x
where total_amount < prev;

# 71 Find patients with revenue above 90th percentile.
select *
from (
select p.name,sum(b.total_amount) revenue,
percent_rank() over(order by sum(b.total_amount)) pr
from patient p
join billing b on p.patient_id=b.patient_id
group by p.name
) x
where pr >= 0.9;

# 72 Find treatments above 90th percentile revenue.
select *
from (
select treatment,sum(total_amount) revenue,
percent_rank() over(order by sum(total_amount)) pr
from billing
group by treatment
) x
where pr >= 0.9;

# 73 Find diseases above 90th percentile revenue.
select *
from (
select p.disease,sum(b.total_amount) revenue,
percent_rank() over(order by sum(b.total_amount)) pr
from patient p
join billing b on p.patient_id=b.patient_id
group by p.disease
) x
where pr >= 0.9;

# 74 Find patients below 10th percentile revenue.
select *
from (
select p.name,sum(b.total_amount) revenue,
percent_rank() over(order by sum(b.total_amount)) pr
from patient p
join billing b on p.patient_id=b.patient_id
group by p.name
) x
where pr <= 0.1;

# 75 Find treatments below 10th percentile revenue.
select *
from (
select treatment,sum(total_amount) revenue,
percent_rank() over(order by sum(total_amount)) pr
from billing
group by treatment
) x
where pr <= 0.1;

# 76 Find diseases below 10th percentile revenue.
select *
from (
select p.disease,sum(b.total_amount) revenue,
percent_rank() over(order by sum(b.total_amount)) pr
from patient p
join billing b on p.patient_id=b.patient_id
group by p.disease
) x
where pr <= 0.1;

# 77 Find median billing per treatment.
select treatment,
percentile_cont(0.5) within group(order by total_amount) median
from billing
group by treatment;

# 78 Find median billing per disease.
select disease,
percentile_cont(0.5) within group(order by total_amount) median
from (
select p.disease,b.total_amount
from patient p
join billing b on p.patient_id=b.patient_id
) x
group by disease;

# 79 Find median billing per patient.
select name,
percentile_cont(0.5) within group(order by total_amount) median
from (
select p.name,b.total_amount
from patient p
join billing b on p.patient_id=b.patient_id
) x
group by name;

# 80 Find median billing across hospital.
select percentile_cont(0.5) within group(order by total_amount) median
from billing;

# 81 Find treatments above median revenue.
select treatment,sum(total_amount) revenue
from billing
group by treatment
having revenue >
(select percentile_cont(0.5) within group (order by total_amount) from billing);

# 82 Find diseases above median revenue.
select p.disease,sum(b.total_amount) revenue
from patient p
join billing b on p.patient_id=b.patient_id
group by p.disease
having revenue >
(select percentile_cont(0.5) within group(order by total_amount) from billing);

# 83 Find patients above median billing.
select p.name,b.total_amount
from patient p
join billing b on p.patient_id=b.patient_id
where b.total_amount >
(select percentile_cont(0.5) within group(order by total_amount) from billing);

# 84 Find treatments below median revenue.
select treatment,sum(total_amount) revenue
from billing
group by treatment
having revenue <
(select percentile_cont(0.5) within group(order by total_amount) from billing);

# 85 Find diseases below median revenue.
select p.disease,sum(b.total_amount) revenue
from patient p
join billing b on p.patient_id=b.patient_id
group by p.disease
having revenue <
(select percentile_cont(0.5) within group(order by total_amount) from billing);

# 86 Find top 10% revenue generating treatments.
select *
from (
select treatment,sum(total_amount) revenue,
ntile(10) over(order by sum(total_amount) desc) grp
from billing
group by treatment
) x
where grp=1;

# 87 Find top 10% revenue generating patients.
select *
from (
select p.name,sum(b.total_amount) revenue,
ntile(10) over(order by sum(b.total_amount) desc) grp
from patient p
join billing b on p.patient_id=b.patient_id
group by p.name
) x
where grp=1;

# 88 Find top 10% revenue generating diseases.
select *
from (
select p.disease,sum(b.total_amount) revenue,
ntile(10) over(order by sum(b.total_amount) desc) grp
from patient p
join billing b on p.patient_id=b.patient_id
group by p.disease
) x
where grp=1;

# 89 Find bottom 10% revenue generating treatments.
select *
from (
select treatment,sum(total_amount) revenue,
ntile(10) over(order by sum(total_amount)) grp
from billing
group by treatment
) x
where grp=1;

# 90 Find bottom 10% revenue generating patients.
select *
from (
select p.name,sum(b.total_amount) revenue,
ntile(10) over(order by sum(b.total_amount)) grp
from patient p
join billing b on p.patient_id=b.patient_id
group by p.name
) x
where grp=1;

# 91 Find bottom 10% revenue generating diseases.
select *
from (
select p.disease,sum(b.total_amount) revenue,
ntile(10) over(order by sum(b.total_amount)) grp
from patient p
join billing b on p.patient_id=b.patient_id
group by p.disease
) x
where grp=1;

# 92 Find patient revenue percentile rank.
select p.name,sum(b.total_amount) revenue,
percent_rank() over(order by sum(b.total_amount)) percentile
from patient p
join billing b on p.patient_id=b.patient_id
group by p.name;

# 93 Find treatment revenue percentile rank.
select treatment,sum(total_amount) revenue,
percent_rank() over(order by sum(total_amount)) percentile
from billing
group by treatment;

# 94 Find disease revenue percentile rank.
select p.disease,sum(b.total_amount) revenue,
percent_rank() over(order by sum(b.total_amount)) percentile
from patient p
join billing b on p.patient_id=b.patient_id
group by p.disease;

# 95 Find revenue distribution.
select total_amount,count(*) frequency
from billing
group by total_amount
order by total_amount;

# 96 Find revenue quartiles.
select total_amount,
ntile(4) over(order by total_amount) quartile
from billing;

# 97 Find revenue variance across treatments.
select treatment,variance(total_amount)
from billing
group by treatment;

# 98 Find revenue variance across diseases.
select disease,variance(total_amount)
from (
select p.disease,b.total_amount
from patient p
join billing b on p.patient_id=b.patient_id
) x
group by disease;

# 99 Find revenue variance across patients.
select name,variance(total_amount)
from (
select p.name,b.total_amount
from patient p
join billing b on p.patient_id=b.patient_id
) x
group by name;

# 100 Find overall hospital revenue ranking
select bill_id,total_amount,
rank() over(order by total_amount desc) hospital_rank
from billing;

























