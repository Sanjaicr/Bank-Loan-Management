CREATE DATABASE Bank_Loan_Management;
USE Bank_loan_management;


-- 1.Manager Table			- Manager_ID-PK, Name, Phone_Number, Branch_ID-FK,

CREATE TABLE Managers (
	Manager_ID INT AUTO_INCREMENT PRIMARY KEY,
	Manager_Name VARCHAR(20) NOT NULL,
	Phone_Number VARCHAR(15),
	Branch_ID INT
);


-- 2.Branch Deails Table		- Branch_ID-PK, Manager_ID-FK, Contact, Location, Pincode

CREATE TABLE Branch(
	Branch_ID INT AUTO_INCREMENT PRIMARY KEY,
	Manager_ID INT,
	Contact_Details VARCHAR(20) NOT NULL,
	Location VARCHAR(20) NOT NULL,
	Pincode VARCHAR(20),
	FOREIGN KEY (Manager_ID) REFERENCES Managers(Manager_ID)
);


-- 3.Employee Table		- Employee_ID-PK, First_Name, Last_name, Manager_ID-FK, Phone_Number, Branch_ID-FK

CREATE TABLE Employees(
	Employee_ID INT AUTO_INCREMENT PRIMARY KEY,
	First_Name VARCHAR(20) NOT NULL,
	Last_Name VARCHAR(20),
	Manager_ID INT,
	Phone_Number VARCHAR(15) NOT NULL,
	Branch_ID INT,
	FOREIGN KEY (Manager_ID) REFERENCES Managers(Manager_ID),
	FOREIGN KEY (Branch_ID) REFERENCES Branch(Branch_ID)
);


-- 4.Customer Details Table	- Customer_ID-PK, First_name, Last_name, Dob, Address, Phone_Number, Pincode, Branch_ID-FK

CREATE TABLE Customer_Details(
	Customer_ID INT AUTO_INCREMENT PRIMARY KEY,
	First_Name VARCHAR(30) NOT NULL,
	Last_Name VARCHAR(30),
	DOB DATE,
	Address VARCHAR(50),
	Phone_Number VARCHAR(15),
	Pincode VARCHAR(10),
	Branch_ID INT,
	FOREIGN KEY (Branch_ID) REFERENCES Branch(Branch_ID)
);

-- 5.Loan Scheme Table		- Loan_ID-PK, Loan_name, Employee_ID-FK, Documents, Eligibility, Interest_Rate, Maturity_period

CREATE TABLE Loan_Schemes(
	Loan_ID INT AUTO_INCREMENT PRIMARY KEY,
	Loan_Name VARCHAR(50) NOT NULL,
	Employee_ID INT,
	Documents VARCHAR(200) NOT NULL,
	Eligibility VARCHAR(200),
	Interest_Rate Decimal(5,2) NOT NULL,
	Maturity_Period INT,
	FOREIGN KEY (Employee_ID) REFERENCES Employees(Employee_ID)
);


-- 6.Collateral Table		- Collateral_ID-PK, Loan_ID-FK, Customer_ID-FK, Asset_Type, Asset_Value, Documents

CREATE TABLE Collateral(
	Collateral_ID INT AUTO_INCREMENT PRIMARY KEY,
    Customer_ID int,
	Asset_Type VARCHAR(100),
	Asset_Value Decimal(25,2) NOT NULL,
	Documents VARCHAR(250),
    FOREIGN KEY (Customer_ID) REFERENCES Customer_Details(Customer_ID)
);

-- 7.Account Table 		- Account_ID-PK, Customer_ID-FK, Branch_ID-FK, Account_Type, Balance

CREATE TABLE Account_Details(
Account_ID INT AUTO_INCREMENT PRIMARY KEY,
Customer_ID INT,
Branch_ID INT,
Account_Type VARCHAR(30) NOT NULL,
Balance DECIMAL(20,2) NOT NULL,
FOREIGN KEY (Customer_ID) REFERENCES Customer_Details(Customer_ID),
FOREIGN KEY (Branch_ID) REFERENCES Branch(Branch_ID)
);

-- 8.Customer Loan Table		- Customer_ID-PK & Fk, Loan_ID-PK & FK, Branch_ID-FK

CREATE TABLE Customer_Loan_Details(
	Customer_ID INT,
	Loan_ID INT,
	Branch_ID INT,
	PRIMARY KEY(Customer_ID,Loan_ID),
	FOREIGN KEY (Customer_ID) REFERENCES Customer_Details(Customer_ID),
	FOREIGN KEY (Loan_ID) REFERENCES Loan_Schemes(Loan_ID),
	FOREIGN KEY (Branch_ID) REFERENCES Branch(Branch_ID)
);


-- 9.Repayment Table		- Payment_ID-PK, Customer_ID-FK, Loan_ID-FK, Branch_ID-FK, Principle_Amount, Outstanding_Amount, Mode_of_Payment, Payment_Date

CREATE TABLE REPAYMENT(
Payment_ID INT AUTO_INCREMENT PRIMARY KEY,
Customer_ID INT,
Loan_ID INT,
Branch_ID INT,
Principle_Amount DECIMAL(20,2),
Outstanding_Amount DECIMAL(20,2),
Mode_of_Payment VARCHAR(50),
Payment_Date Date,
FOREIGN KEY (Customer_ID) REFERENCES Customer_Details(Customer_ID),
FOREIGN KEY (Loan_ID) REFERENCES Loan_Schemes(Loan_ID),
FOREIGN KEY (Branch_ID) REFERENCES Branch(Branch_ID)
);



INSERT INTO Managers(Manager_Name,Phone_Number,Branch_ID) VALUES ('Raj Kumar','6374752390',2),
('Amaron Singh','8456728901',3),
('Nithin','9456239132',5),
('Priya Sharma','6346796598',1),
('Amit Patel','6489724789',1);

INSERT INTO Branch(Manager_ID,Contact_Details,Location,Pincode) VALUES (1,'044-2345678', 'Chennai', '600001'),
(4, '080-3456789', 'Bangalore', '560001'),
(3, '022-4567890', 'Mumbai', '400001'),
(2, '040-1234567', 'Hyderabad', '500001'),
(5, '033-9876543', 'Kolkata', '700001');

INSERT INTO Employees(First_Name,Last_Name,Manager_ID,Phone_Number,Branch_ID) VALUES('Ajith','Kumar',1,'9823636870',1),
('Ajay',Default,5,'9867779826',5),
('Anitha','Rajesh',3,'9823767392',3),
('Akashiya',Default,2,'6798212309',4),
('Abishek',Default,4,'8772648184',2),
('Banu','Mathi',2,'8725479274',4),
('Bala','Murugan',5,'8747482836',5),
('Bakiya','Lakshmi',1,'8464174771',1),
('Charu','Latha',1,'9853616315',1),
('Chithambaram',Default,4,'7856274657',2),
('Dinesh','Kumar',4,'8964816374',2),
('Indhu','Mathi',2,'9864826482',4),
('Fartheen',default,3,'7573724637',3),
('Faghat','Fazil',5,'8364726747',5),
('Damodharn',default,5,'9846827573',5),
('Harshan','Khan',2,'9864828391',4),
('Keerithika',default,1,'9848773734',1),
('Mathu','Mitha',4,'9827472747',2),
('Ragu','Ram',5,'6273729174',5),
('Suresh','Balaji',1,'9846828571',1),
('Sai','Sanjai',4,'8754264728',2),
('Jagathish',default,5,'9834482491',5),
('Jaganathana',default,2,'9733717373',4),
('Pavithra','Pani',5,'9838474747',5),
('Thaniska','Sham',2,'9832448281',4),
('Naveen','Naidu',2,'7759298392',4),
('Obamma',default,5,'7883981909',5),
('Vignesh','Kanth',1,'8729747191',1),
('Vamshi','Karan',1,'6097387317',1),
('Prabhu','Deva',3,'9831749183',3),
('Yuvanesh','Kumar',1,'8963173717',1);

INSERT INTO Customer_Details (First_Name, Last_Name, Dob, Address, Phone_Number, Pincode, Branch_ID) VALUES
('Ramesh', 'Kumar', NUll, 'Chennai-1', '9998887701', '600001', 1),
('Bhavana', NUll, NUll, 'Hyderabad-8', '9998887744', '500008', 4),
('Debashis', 'Chatterjee', '1989-04-05', NUll, '9998887757', '700009', 5),
('Priya', 'Sharma', '1989-09-10', 'Chennai-4', '9998887704', '600004', 1),
('Shreya', 'Mishra', '1989-12-03', 'Hyderabad-10', '9998887746', '500010', 4),
('Rekha', 'Shetty', '1991-03-27', 'Bangalore-4', NUll, '560004', 2),
('Deepak', NUll, '1991-10-22', NUll, '9998887707', NUll, 1),
('Swati', 'Mishra', '1995-02-17', 'Chennai-10', '9998887710', '600010', 1),
('Vikash', 'Reddy', NUll, 'Chennai-11', '9998887711', '600011', 1),
('Rajesh', NUll, '1988-02-12', 'Bangalore-1', '9998887713', '560001', 2),
('Payal', NUll, '1988-02-18', 'Kolkata-6', '9998887754', '700006', 5),
('Pooja', NUll, '1990-05-07', 'Mumbai-4', '9998887728', '400004', 3),
('Suresh', NUll, '1990-05-20', 'Chennai-2', '9998887702', '600002', 1),
('Keerthi', 'Naidu', '1992-05-21', NUll, NUll, '500002', 4),
('Kiran', 'Reddy', '1992-11-23', 'Bangalore-7', '9998887719', '560007', 2),
('Preeti', 'Shah', '1986-09-30', 'Bangalore-8', '9998887720', '560008', 2),
('Rakesh', 'Chandran', '1993-01-11', 'Bangalore-11', '9998887723', '560011', 2),
('Pallavi', NUll, '1995-07-06', 'Bangalore-12', '9998887724', '560012', 2),
('Sunita', 'Shah', '1987-11-18', 'Mumbai-1', '9998887725', '400001', 3),
('Anil', 'Kulkarni', '1984-05-14', 'Bangalore-5', '9998887717', '560005', 2),
('Rohit', 'Chopra', '1985-08-29', 'Mumbai-5', '9998887729', '400005', 3),
('Manoj', NUll, '1992-03-11', 'Mumbai-7', '9998887731', NUll, 3),
('Sharmila', NUll, '1990-08-17', 'Kolkata-12', '9998887760', '700012', 5),
('Sameer', 'Jadhav', NUll, 'Mumbai-9', '9998887733', '400009', 3),
('Ritika', NUll, '1992-09-14', 'Kolkata-2', NUll, '700002', 5),
('Maya', 'Purohit', '1990-11-29', 'Mumbai-12', '9998887736', '400012', 3),
('Alka', 'Patil', '1993-07-03', 'Mumbai-8', '9998887732', '400008', 3),
('Anusha', 'Varma', '1990-11-25', 'Hyderabad-4', '9998887740', '500004', 4),
('Asha', 'Verma', '1995-08-10', 'Bangalore-2', '9998887714', '560002', 2),
('Prakash', 'Yadav', NUll, 'Mumbai-11', '9998887735', '400011', 3),
('Karthik', 'Menon', '1991-08-09', 'Hyderabad-12', '9998887748', '500012', 4),
('Suman', 'Banerjee', '1987-05-11', 'Kolkata-1', '9998887749', '700001', 5),
('Ravi', NUll, '1988-08-08', 'Hyderabad-5', NUll, '500005', 4),
('Moumita', 'Das', '1994-12-02', 'Kolkata-4', '9998887752', '700004', 5),
('Subhash', 'Mukherjee',NUll, 'Kolkata-5', NUll, '700005', 5),
('Divya', 'Shekar', '1991-09-19', 'Hyderabad-6', '9998887742', '500006', 4),
('Tania', NUll, '1993-06-20', 'Kolkata-8', '9998887756', '700008', 5),
('Arjun', 'Verma', NUll, 'Chennai-5', '9998887705', '600005', 1),
('Kaushik', 'Sen', NUll, 'Kolkata-11', '9998887759', '700011', 5),
('Kavita', 'Joshi', '1992-07-25', 'Chennai-3', Null, '600003', 1);

INSERT INTO Loan_Schemes (Loan_name, Employee_ID, Documents, Eligibility, Interest_Rate, Maturity_period) VALUES
('Home Loan Basic', 1, 'ID Proof, Address Proof, Income Proof', 'Salaried individuals with min 2 years employment', 8.25, 240),
('Home Loan Premium', 2, 'ID Proof, Address Proof, Salary Slips, Property Papers', 'Salaried/Business with stable income', 7.95, 300),
('Car Loan Standard', 6, 'ID Proof, Address Proof, Vehicle Invoice', 'Salaried/Business, min income ₹20,000', 9.50, 84),
('Car Loan Premium', 4, 'ID Proof, Address Proof, Salary Proof, Vehicle Invoice', 'High income salaried or business class', 8.95, 96),
('Education Loan Domestic', 5, 'ID Proof, Address Proof, Admission Letter, Fee Structure', 'Indian students pursuing higher education', 10.25, 84),
('Education Loan Abroad', 6, 'Passport, Admission Letter, Fee Estimate, Collateral Papers', 'Students admitted to foreign universities', 11.00, 120),
('Personal Loan Basic', 7, 'ID Proof, Address Proof, Salary Slips', 'Salaried individuals with min income ₹15,000', 12.50, 60),
('Personal Loan Premium', 8, 'ID Proof, Address Proof, Income Proof', 'Professionals with high income', 11.75, 72),
('Business Loan Small', 20, 'ID Proof, Business Proof, Income Tax Returns', 'SMEs with min 3 years business track', 13.00, 120),
('Business Loan Large', 10, 'Business Registration, Financial Statements, Tax Proofs', 'Large enterprises with good credit score', 12.25, 180),
('Gold Loan Standard', 11, 'Gold Ornaments, ID Proof, Address Proof', 'Any individual pledging gold', 9.00, 36),
('Gold Loan Premium', 10, 'Gold Valuation Certificate, ID Proof', 'Individuals pledging hallmarked gold', 8.50, 48),
('Agriculture Loan Crop', 13, 'Land Ownership Proof, Aadhaar Card', 'Farmers cultivating seasonal crops', 7.25, 24),
('Agriculture Loan Equipment', 4, 'Land Ownership, Equipment Invoice', 'Farmers buying tractors/machinery', 8.00, 60),
('Two Wheeler Loan', 15, 'ID Proof, Address Proof, Vehicle Invoice', 'Salaried or self-employed', 9.75, 48),
('Travel Loan', 16, 'ID Proof, Address Proof, Travel Itinerary', 'Individuals planning international/domestic travel', 11.25, 36),
('Medical Loan', 17, 'ID Proof, Medical Bills, Hospital Estimate', 'Individuals with medical emergencies', 12.00, 60),
('Marriage Loan', 18, 'ID Proof, Address Proof, Marriage Card', 'Individuals planning marriage expenses', 11.50, 72),
('Festival Loan', 10, 'ID Proof, Address Proof', 'Individuals with festive expenses', 10.75, 24),
('Startup Loan', 20, 'Business Plan, Incorporation Certificate', 'New entrepreneurs with viable business plan', 13.50, 120),
('SME Loan', 21, 'Business License, Income Tax Proofs', 'Small and medium businesses', 12.00, 96),
('Working Capital Loan', 22, 'Business Proof, Financial Statements', 'Businesses with turnover > ₹50 Lakhs', 12.25, 60),
('Overdraft Facility', 23, 'Business Proof, Collateral Papers', 'Businesses/Individuals with existing accounts', 10.00, 12),
('Credit Card Loan', 24, 'Credit Card Statement, ID Proof', 'Individuals with active credit cards', 14.00, 24),
('Loan Against Property', 25, 'Property Papers, ID Proof, Income Proof', 'Property owners with clear titles', 9.25, 180),
('Consumer Durable Loan', 26, 'Product Invoice, ID Proof', 'Individuals buying appliances/electronics', 11.00, 36),
('Professional Loan', 15, 'Degree Certificate, Income Proof', 'Doctors, Lawyers, CAs, Architects', 12.50, 84),
('Doctor Loan', 28, 'Medical Registration, Income Proof', 'MBBS/MD Doctors with clinic/hospital', 11.75, 96),
('Engineer Loan', 12, 'Engineering Certificate, Employment Proof', 'Civil/Software Engineers with stable income', 11.25, 84),
('CA Loan', 15, 'CA Certificate, Income Proof, Practice Proof', 'Practicing Chartered Accountants', 11.00, 72);

INSERT INTO Customer_Loan_Details (Customer_ID, Loan_ID, Branch_ID) VALUES
(1, 2, 1),
(1, 4, 1),
(2, 4, 4),
(3, 5, 5),
(3, 9, 5),
(4, 7, 1),
(4, 29, 1),
(6, 23, 2),
(7, 7, 1),
(9, 12, 1),
(10, 14, 2),
(11, 11, 5),
(12, 15, 3),
(13, 2, 1),
(13, 7, 1),
(13, 29, 1),
(15, 7, 2),
(16, 8, 2),
(18, 21, 2),
(20, 20, 2),
(21, 14, 3),
(22, 14, 3),
(24, 16, 5),
(25, 19, 3),
(26, 22, 3),
(28, 8, 4),
(29, 9, 2),
(30, 12, 4),
(32, 23, 4),
(33, 1, 5),
(34, 1, 5),
(37, 14, 5),
(38, 24, 1),
(39, 25, 5);

INSERT INTO Collateral (customer_ID,Asset_Type, Asset_Value, Documents) VALUES
(1,'Apartment', 3500000.00, 'Flat Documents, ID Proof'),
(2,'Car - Honda', 950000.00, 'RC Book, Loan Papers'),
(3,'Fixed Deposit', 300000.00, 'FD Receipt, ID Proof'),
(4,'Jewellery', 600000.00, 'Gold Valuation Report'),
(6,'Office Building', 4200000.00, 'Title Deed'),
(7,'Jewellery', 600000.00, 'Gold Valuation Report'),
(9,'Hallmarked Gold', 800000.00, 'Valuation Certificate'),
(10,'Tractor', 900000.00, 'Invoice, Land Record'),
(11,'Gold Ornaments', 450000.00, 'Gold Appraisal'),
(12,'Bike - Hero', 85000.00, 'RC Book, Invoice'),
(13,'Apartment', 3500000.00, 'Flat Documents, ID Proof'),
(15,'Jewellery', 600000.00, 'Gold Valuation Report'),
(16,'Shop Property', 2000000.00, 'Shop Documents'),
(18,'Commercial Shop', 3500000.00, 'Ownership Proof'),
(20,'Business Equipment', 2000000.00, 'Bills, Tax Proof'),
(21,'Tractor', 900000.00, 'Invoice, Land Record'),
(22,'Tractor', 900000.00, 'Invoice, Land Record'),
(24,'Passport Deposit', 50000.00, 'Passport, Travel Itinerary'),
(25,'Gold Chain', 250000.00, 'Jeweller Certificate'),
(26,'Company Shares', 1200000.00, 'Share Certificates'),
(28,'Shop Property', 2000000.00, 'Shop Documents'),
(29,'Machinery', 1500000.00, 'Purchase Invoice'),
(30,'Hallmarked Gold', 800000.00, 'Valuation Certificate'),
(32,'Office Building', 4200000.00, 'Title Deed'),
(33,'House Property', 5000000.00, 'Property Papers, ID Proof'),
(34,'House Property', 7500000.00, 'Property Papers, ID Proof'),
(37,'Tractor', 850000.00, 'Invoice, Land Record'),
(38,'Credit Card Security', 50000.00, 'Statement, ID Proof'),
(39,'Apartment', 4000000.00, 'Property Documents');

INSERT INTO Account_Details (Customer_ID, Branch_ID, Account_Type, Balance) VALUES
(1, 1, 'Savings', 25000.50),
(1, 1, 'Current', 40000.00),
(2, 4, 'Current', 80500.00),
(3, 5, 'Savings', 15000.75),
(4, 1, 'Savings', 92000.10),
(5, 4, 'Current', 47000.00),
(6, 2, 'Savings', 18500.25),
(7, 1, 'Savings', 32500.90),
(8, 1, 'Current', 51000.40),
(9, 1, 'Savings', 12000.00),
(9, 1, 'Current', 16000.00),
(10, 2, 'Savings', 45000.60),
(11, 5, 'Current', 60500.10),
(12, 3, 'Savings', 22000.25),
(13, 1, 'Savings', 33000.75),
(14, 4, 'Savings', 17500.80),
(15, 2, 'Savings', 41500.30),
(16, 2, 'Current', 78500.20),
(17, 2, 'Savings', 29500.50),
(18, 2, 'Savings', 16800.75),
(19, 3, 'Savings', 92000.00),
(20, 2, 'Current', 60500.45),
(21, 3, 'Savings', 30500.60),
(22, 3, 'Savings', 20000.30),
(23, 5, 'Savings', 52000.80),
(24, 5, 'Current', 71000.25),
(25, 3, 'Savings', 25500.70),
(26, 3, 'Current', 63500.50),
(27, 3, 'Savings', 42000.10),
(28, 4, 'Savings', 18500.75),
(29, 2, 'Savings', 30500.20),
(30, 4, 'Current', 99000.00),
(31, 5, 'Savings', 27000.40),
(32, 4, 'Savings', 21500.15),
(33, 5, 'Current', 58500.90),
(34, 5, 'Savings', 34000.30),
(35, 5, 'Savings', 12500.50),
(36, 4, 'Savings', 36000.25),
(37, 5, 'Current', 46500.70),
(38, 1, 'Savings', 78500.40),
(39, 5, 'Savings', 21000.60),
(40, 1, 'Current', 61500.10);

INSERT INTO REPAYMENT (Customer_ID, Loan_ID, Branch_ID, Principle_Amount, Outstanding_Amount, Mode_of_Payment, Payment_Date) VALUES
(1, 2, 1, 500000.00, 450000.00, 'Cheque', '2023-01-15'),
(1, 2, 1, 500000.00, 450000.00, 'Online Transfer', '2023-02-10'),
(2, 4, 4, 800000.00, 720000.00, 'Online Transfer', '2023-02-10'),
(3, 5, 5, 400000.00, 360000.00, 'Cash', '2023-03-05'),
(4, 7, 1, 900000.00, 860000.00, 'Online Transfer', '2023-04-12'),
(6, 23, 2, 1200000.00, 1100000.00, 'Cash', '2023-06-20'),
(7, 7, 1, 250000.00, 200000.00, 'Online Transfer', '2023-07-22'),
(7, 7, 1, 250000.00, 200000.00, 'Cash', '2023-08-20'),
(10, 14, 2, 700000.00, 640000.00, 'Online Transfer', '2023-10-01'),
(11, 11, 5, 250000.00, 210000.00, 'Cash', '2023-11-12'),
(12, 15, 3, 350000.00, 300000.00, 'Cheque', '2023-12-07'),
(13, 2, 1, 200000.00, 150000.00, 'Online Transfer', '2024-01-15'),
(15, 7, 2, 120000.00, 100000.00, 'Cheque', '2024-03-18'),
(15, 7, 2, 120000.00, 100000.00, 'Online Transfer', '2024-04-18'),
(16, 8, 2, 180000.00, 160000.00, 'Online Transfer', '2024-04-20'),
(20, 20, 2, 750000.00, 700000.00, 'Cheque', '2024-08-23'),
(21, 14, 3, 600000.00, 540000.00, 'Cash', '2024-09-05'),
(22, 14, 3, 400000.00, 350000.00, 'Online Transfer', '2024-09-28'),
(24, 16, 5, 150000.00, 120000.00, 'Cheque', '2024-10-25'),
(25, 19, 3, 500000.00, 460000.00, 'Online Transfer', '2024-11-09'),
(28, 8, 4, 800000.00, 750000.00, 'Online Transfer', '2024-12-10'),
(30, 12, 4, 600000.00, 560000.00, 'Cheque', '2024-12-28'),
(32, 23, 4, 350000.00, 320000.00, 'Cheque', '2025-01-05'),
(33, 1, 5, 180000.00, 150000.00, 'Cash', '2025-01-10'),
(34, 1, 5, 280000.00, 240000.00, 'Cheque', '2025-01-15'),
(38, 24, 1, 400000.00, 370000.00, 'Online Transfer', '2025-01-30'),
(39, 25, 5, 250000.00, 230000.00, 'Cash', '2025-02-01');





-- Show all employees who work in the Chennai branch.
select e.Employee_ID,e.First_Name,e.Last_Name,b.Location
from employees e
join branch b
where b.Location='chennai';


-- List customers with NULL phone numbers.
select *
from customer_details
where Phone_Number is null;


-- Find all loan schemes with interest rate above 10%.
select *
from loan_schemes 
where Interest_Rate>10;


-- Show details of all accounts with balance above ₹50,000.
select c.Customer_ID,c.Last_Name,c.First_Name,a.Balance
from customer_details c
join account_details a
	on c.Customer_ID=a.Customer_ID
where a.Balance>50000;


-- List all loans with a maturity period greater than 100 months.
select *
from loan_schemes
where Maturity_Period>100;


-- Write an SQL query to display classify each loan as 'Low Interest Rate', 'Moderate Interest Rate', or 'High Interest Rate' based on the following conditions
Select Loan_ID,Loan_Name,Interest_Rate,
	case
		when Interest_Rate<9 Then 'Low Interest Rate'
		when Interest_Rate<12 Then 'Moderate Interest Rate'
		else 'High Interest Rate'
	end as Rate_Status
from loan_schemes;


-- Write an SQL query to display each customer’s Customer_ID, First_Name, Last_Name, and also show whether the customer has taken a loan or not. 
-- The status should display.
select Distinct c.Customer_ID,c.First_Name,c.Last_Name,
	case 
		when cd.Customer_ID is null then 'Loan Not Taken'
        else 'Loan Taken'
	end as Status
from customer_details c
left join customer_loan_details cd
	on c.Customer_ID=cd.Customer_ID;



-- 1.List all customers with their loan details, branch location, and assigned employee name.
select c.Customer_ID,c.First_Name,e.First_Name AS Employee_name,l.Loan_Name,l.Eligibility,l.Documents,b.Location
from customer_details c
join customer_loan_details cd
	on c.Customer_ID=cd.Customer_ID
left join loan_schemes l
	on cd.Loan_ID=l.Loan_ID
left join branch b
	on cd.Branch_ID=b.Branch_ID
left join employees e
	on l.Employee_ID=e.Employee_ID
order by c.Customer_ID;


-- 2.Show customers who pledged collateral but haven’t made any repayment yet.
create view NoRepaymentYet as
select *
from customer_details c
join collateral cl
	on c.Customer_ID=cl.Customer_ID
left join repayment r
	on c.Customer_ID=r.Customer_ID
where r.Customer_ID is null
order by Customer_ID;

select * from NoRepaymentYet;


-- 3.Find all employees who are assigned to more than one loan scheme.
Delimiter $$
create procedure CountOfEmployeesLoanScheme(counts int)
Begin
	select l.Employee_ID,e.First_Name,count(l.Loan_ID) as count_of_Loan_Scheme
	from employees e
	join loan_schemes l
		on e.Employee_ID=l.Employee_ID
	group by l.Employee_ID
	having count_of_Loan_Scheme>counts;
end$$
Delimiter ;

call CountOfEmployeesLoanScheme(1);


-- 4.List managers and the total number of employees under them (across all branches).
select e.Manager_ID,m.Manager_Name,count(m.Manager_ID) as 'Total_Number_of_Employees',count(b.Branch_ID)
from employees e
left join managers m
	on m.Manager_ID=e.Manager_ID
join branch b
	on m.Branch_ID=b.Branch_ID
group by e.Manager_ID,b.Branch_ID;


-- 5.Find the branch that has sanctioned the highest total loan principle amount.
select b.Branch_ID,b.Manager_ID,b.Location,b.Contact_Details,r.Principle_Amount
from branch b
join repayment r
	on b.Branch_ID=r.Branch_ID
where Principle_Amount=(select max(Principle_Amount) from repayment);


-- 6.Show the average outstanding amount for each loan type.
select l.Loan_Name,round(sum(r.Outstanding_Amount),3) as Average_Outstanding_Amount
from loan_schemes l
join repayment r
	on l.Loan_ID=r.Loan_ID
group by l.Loan_Name;


-- 7.Display the top 5 customers with the highest total repayments made.
delimiter \\
create procedure HighestTotalRepayment(IN limits int)
begin
	select c.Customer_ID,c.First_Name,r.Principle_Amount,r.Outstanding_Amount,sum(r.Principle_Amount-r.Outstanding_Amount) as Total_Repaid 
	from customer_details c
	join repayment r
		on c.Customer_ID=r.Customer_ID
	group by c.Customer_ID,r.Principle_Amount,r.Outstanding_Amount
	order by Total_repaid desc
	limit limits;
end\\
Delimiter ;

call HighestTotalRepayment(5);


-- 8.Find the loan scheme with the maximum number of customers.
Delimiter $$
create procedure MaxiNumberOfcustomer(limits int)
begin
	select l.Loan_ID,l.Loan_Name,count(cd.Customer_ID) as Count_of_Loan_taken
	from loan_schemes l
	left join customer_loan_details cd
		on l.Loan_ID=cd.Loan_ID
	group by l.Loan_ID,l.Loan_Name
	order by Count_of_Loan_taken desc
	limit limits;
end$$
Delimiter ;

call MaxiNumberOfcustomer(1);


-- 9.Calculate total collateral value submitted branch-wise.
create view Total_Asset_Branch_Wise as
select b.Branch_ID,b.Location,sum(distinct cl.Asset_Value) as Branch_Total_Asset_value
from collateral cl
join customer_loan_details cd
	on cl.Customer_ID=cd.Customer_ID
join branch b
	on b.Branch_ID=cd.Branch_ID
group by b.Branch_ID;

select * from Total_asset_branch_wise;


-- 10.Find customers whose account balance is higher than the maximum outstanding amount.
select a.Customer_ID,a.Balance,r.Outstanding_Amount 
from account_details a
join repayment r
	on a.Customer_ID=r.Customer_ID
where Balance>(select max(Outstanding_Amount) from repayment);


-- 11.List employees who manage customers that have never taken a loan.
select distinct e.Employee_ID,e.First_Name,e.Last_Name,e.Branch_ID
from employees e
left join customer_details c
	on c.Branch_ID=e.Branch_ID
left join customer_loan_details cd
	on cd.Customer_ID=c.Customer_ID
where cd.Customer_ID is null;


-- 12.Find all loans that have interest rates above the average rate of all loans.
select *
from loan_schemes
where Interest_Rate>(select avg(Interest_Rate)
from loan_schemes);


-- 13.Show customers who hold both a Savings and Current account.
select c.Customer_ID,c.First_Name,c.Last_Name
from customer_details c
left join account_details a
	on c.Customer_ID=a.Customer_ID
group by c.Customer_ID,c.First_Name,c.Last_Name
having count(Distinct a.Account_Type)=2;


-- 14.Retrieve customers whose collateral value is greater than their outstanding loan amount.
Delimiter $$
Create procedure CollateralGraterThanOutstandingAmt()
Begin
	select cl.Customer_ID,c.First_Name,cl.Asset_Type,cl.Asset_Value,r.Outstanding_Amount 
	from collateral cl
	join repayment r
		on r.Customer_ID=cl.Customer_ID
	join customer_details c
		on cl.Customer_ID=c.Customer_ID
	where cl.Asset_Value>r.Outstanding_Amount;
end$$
Delimiter ;

call CollateralGraterThanOutstandingAmt();


-- 15.Rank customers by their total repayment amount (highest to lowest).
select 	c.Customer_ID,
		c.First_Name,
        c.Last_Name,
		sum(r.Principle_Amount-r.Outstanding_Amount) as Total_Repaid,
        dense_rank() over (order by sum(r.Principle_Amount-r.Outstanding_Amount) desc) as Repayment_Rank
from customer_details c
join repayment r
	on c.Customer_ID=r.Customer_ID
group by c.Customer_ID,c.First_Name
Order by Total_Repaid desc;


-- 16.Find the second-highest account balance in each branch.
select a1.Branch_ID, a1.Customer_ID, a1.Balance
FROM account_details a1
where 2=(
	select count(Distinct a2.Balance)
	from account_details a2
	where a2.Branch_ID=a1.Branch_ID
	and a2.Balance>=a1.Balance
)
order by a1.Branch_ID;


-- 17.Show the top 3 loan schemes with the longest maturity period.
Delimiter \\
create procedure TopMaturityPeriod(in in_limit int)
Begin
Select Loan_ID,Loan_Name,Interest_Rate,Maturity_Period 
	from loan_schemes
	order by Maturity_Period desc
	limit in_limit;
End\\
Delimiter ;

call TopMaturityPeriod(3);


-- 18.Rank branches based on total loan disbursed.
create view Rank_of_Total_Loan_Disbursed as
select 	r.Branch_ID,
		b.Location,
		sum(Principle_Amount) As Total_Loan_Disburted,
		rank() over (Order by sum(Principle_Amount) desc) As Ranked_Total_Loan_Disbursed
from loan_schemes l
join repayment r
	on l.Loan_ID=r.Loan_ID
join branch b
	on r.Branch_ID=b.Branch_ID
group by r.Branch_ID,b.Location;

Select * from Rank_of_Total_Loan_Disbursed;


-- 19.Display the top 10 customers with the highest outstanding loan balances.
Delimiter \\
create procedure HighestOutstandingLoanBalances(in_limit int)
begin
	select 	c.Customer_ID,
			c.First_Name,
			c.Last_Name,
			sum(r.Outstanding_Amount) as Total_Outstanding,
			Rank() over (order by sum(r.Outstanding_Amount) desc) As Ranked
	from customer_details c
	join repayment r
		on c.Customer_ID=r.Customer_ID
	group by c.Customer_ID,c.First_Name,c.Last_Name
	limit in_limit;
end\\
Delimiter ;

call HighestOutstandingLoanBalances(10);


-- 20.Generate a monthly repayment report (month, total repayment amount).
select 	year(Payment_Date) as year,
		monthname(Payment_Date) as Payment_month,
		sum(Principle_Amount-Outstanding_Amount) as Total_Repayment
from repayment
group by year(Payment_Date),monthname(Payment_Date);


-- 21.Show all customers who made repayments via more than one payment mode.
select r.Customer_ID,c.First_Name,count(Mode_of_Payment) as Payment_Mode
from repayment r
join customer_details c
	on c.Customer_ID=r.Customer_ID
group by r.Customer_ID
having Payment_Mode>1;


-- 22.Find customers whose repayments are spread across more than one branch.
select Customer_ID,count(distinct Branch_ID) as 'Count'
from repayment
group by Customer_ID
having count(distinct Branch_ID)>1;


-- 23.Display employees who processed loans with different types of collateral.
select e.Employee_ID,e.First_Name,count(Distinct cl.Asset_Type) as Collateral_Type
from employees e
join loan_schemes l
	on e.Employee_ID=l.Employee_ID
join customer_loan_details cd
	on l.Loan_ID=cd.Loan_ID
join collateral cl
	on cl.Customer_ID=cd.Customer_ID
group by e.Employee_ID
Having count(Distinct cl.Asset_Type)>1;


-- 24.Find the branch with the highest loan default risk (highest outstanding-to-principle ratio).
Delimiter \\
create procedure HighestLoanDefaultRisk()
Begin 
select 	b.Branch_ID,
		b.Location,
        sum(r.principle_amount) as Total_Principle,
        sum(r.outstanding_amount) as Total_Outstanding,
		round(sum(r.outstanding_amount)/sum(r.principle_amount),2) as Loan_Default_Risk
from repayment r
join branch b
	on r.Branch_ID=b.Branch_ID
group by b.Branch_ID,b.Location
order by loan_default_risk desc
limit 1;
End\\
Delimiter ;

call HighestLoanDefaultRisk();


-- 25.Show customers who have taken more than 2 different loan types.
select cd.Customer_ID,c.First_Name,count(cd.Loan_ID) as Different_Loan_Types
from customer_loan_details cd
left join loan_schemes l
	on cd.Loan_ID=l.Loan_ID
join customer_details c
	on cd.Customer_ID=c.Customer_ID
group by cd.Customer_ID
having count(cd.Loan_ID)>2
order by cd.Customer_ID;


-- 26.Find all loan schemes that have no customers assigned yet.
select Loan_ID,Loan_Name
from loan_schemes l
where Loan_ID not in
(select distinct Loan_ID
from customer_loan_details);


-- 27.List all customers who do not have any loan.
select *
from customer_details
where Customer_ID not in
(select distinct Customer_ID
from customer_loan_details);


-- 28.Identify customers who have repaid more than 70% of their principle amount.
select 	Customer_ID,
		sum(Principle_Amount-Outstanding_Amount) as Total_Repaid,
        round(sum(Principle_Amount-Outstanding_Amount)/sum(Principle_Amount)*100,2) as Repaid_Percentage
from repayment 
group by Customer_ID
Having Repaid_Percentage>70;


-- 29.Display the loan scheme(s) that generate the highest total interest revenue (Principle * Rate).
select l.Loan_ID,l.Loan_Name,round(sum(r.Principle_Amount * l.Interest_Rate),2) as Total_Interest_Revenue
from loan_schemes l
join repayment r
	on r.Loan_ID=l.Loan_ID
group by l.Loan_ID
order by Total_Interest_Revenue desc
limit 1;


-- 30.Display employees who are not managing any loan schemes.
Create View EmployeesNotManagingLoans as
select *
from employees 
where Employee_ID not in (select Employee_ID
from loan_schemes);

select * from EmployeesNotManagingLoans;


-- 31.Display the top 3 customers with the highest account balance.
select c.Customer_ID,concat(c.First_Name,' ',c.Last_Name) as Customer_Name,a.Balance,c.Branch_ID
from account_details a
join customer_details c
	on a.Customer_ID=c.Customer_ID
order by Balance desc
limit 3;


-- 32.Find the branch that collected the maximum repayment.
Delimiter \\
create procedure MaximumRepaymentCollectedByBranch(in_rank int)
Begin 
	select *
	from 
	(select r.Branch_ID,
			b.Location,
			sum(r.Principle_Amount-r.Outstanding_Amount) as Total_Repaid,
			rank() over (order by sum(r.Principle_Amount-r.Outstanding_Amount) desc) as Ranked
	from repayment r
	join branch b
		on b.Branch_ID=r.Branch_ID
	group by r.Branch_ID,b.Location
	)Ranked
	where Ranked=in_rank;
end\\
Delimiter ;

call MaximumRepaymentCollectedByBranch(1);


-- 33.Show customers whose collateral value is greater than their loan’s principle amount.
select r.Customer_ID,c.First_Name,cl.Asset_Value,r.Principle_Amount
from collateral cl
join repayment r
	on cl.Customer_ID=r.Customer_ID
join customer_details c
	on r.Customer_ID=c.Customer_ID
group by r.Customer_ID,r.Principle_Amount,cl.Asset_Value
having cl.Asset_Value>r.Principle_Amount;


-- 34.Generate a report of (Customer Name, Branch Location, Loan Name, Outstanding Amount).
create view CustomerReport as
select cd.Customer_ID,c.First_Name,b.Location,l.Loan_Name,r.Outstanding_Amount
from customer_loan_details cd
left join customer_details c
	on cd.Customer_ID=c.Customer_ID
join branch b
	on cd.Branch_ID=b.Branch_ID
join loan_schemes l
	on cd.Loan_ID=l.Loan_ID
join repayment r
	on cd.Customer_ID=r.Customer_ID
group by cd.Customer_ID,c.First_Name,b.Location,l.Loan_Name,r.Outstanding_Amount
order by c.Customer_ID;

select * from CustomerReport;


-- 35.Generate a customer financial summary: (Customer Name, Total Balance, Total Loan Taken, Total Outstanding, Total Repayment).
create view CustomerFinancialSummary as
select  c.Customer_ID,
		c.First_Name,
        c.Last_Name,
		sum(a.Balance) as Total_Balance,
		count(distinct cd.Loan_ID) as Total_Loan_Taken,
		ifnull(sum(r.Outstanding_Amount),0) as Total_Outstanding,
		ifnull(sum(r.Principle_Amount)-sum(r.Outstanding_Amount),0) as Total_Repayment
from  customer_details c
left join customer_loan_details cd
	on cd.Customer_ID=c.Customer_ID
left join account_details a
	on c.Customer_ID=a.Customer_ID
left join repayment r
	on c.Customer_ID=r.Customer_ID
group by c.Customer_ID,c.First_Name,c.Last_Name;

select * from CustomerFinancialSummary;
