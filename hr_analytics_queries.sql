CREATE TABLE hr_analytics (
    empid VARCHAR(10) PRIMARY KEY,
    age INT,
    agegroup VARCHAR(10),
    attrition VARCHAR(5),
    businesstravel VARCHAR(25),
    dailyrate INT,
    department VARCHAR(30),
    distancefromhome INT,
    education INT,
    educationfield VARCHAR(30),
    employeecount INT,
    employeenumber INT,
    environmentsatisfaction INT,
    gender VARCHAR(10),
    hourlyrate INT,
    jobinvolvement INT,
    joblevel INT,
    jobrole VARCHAR(40),
    jobsatisfaction INT,
    maritalstatus VARCHAR(15),
    monthlyincome INT,
    salaryslab VARCHAR(15),
    monthlyrate INT,
    numcompaniesworked INT,
    over18 CHAR(1),
    overtime VARCHAR(5),
    percentsalaryhike INT,
    performancerating INT,
    relationshipsatisfaction INT,
    standardhours INT,
    stockoptionlevel INT,
    totalworkingyears INT,
    trainingtimeslastyear INT,
    worklifebalance INT,
    yearsatcompany INT,
    yearsincurrentrole INT,
    yearssincelastpromotion INT
);

select * from public."hr_analytics" limit 10;

# Total Employees And Attrition Count

SELECT COUNT(*) AS total_employees,
SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count
FROM hr_analytics;

# Attrition Rate

SELECT ROUND(100.0 * SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),2) AS attrition_rate
FROM hr_analytics;

# Attrition By Department

SELECT department,COUNT(*) AS attrition_count
FROM hr_analytics
WHERE attrition = 'Yes'
GROUP BY department
ORDER BY attrition_count DESC;

# Attrition By Job Role

SELECT jobrole, COUNT(*) AS attrition_count
FROM hr_analytics
WHERE attrition = 'Yes'
GROUP BY jobrole
ORDER BY attrition_count DESC
LIMIT 5;

# Attrition By Age Group

SELECT agegroup, COUNT(*) AS attrition_count
FROM hr_analytics
WHERE attrition = 'Yes'
GROUP BY agegroup
ORDER BY attrition_count DESC;

# Attrition By Salary Slab

SELECT salaryslab, COUNT(*) AS attrition_count
FROM hr_analytics
WHERE attrition = 'Yes'
GROUP BY salaryslab
ORDER BY attrition_count DESC;

# Average monthly Income Of Employees Who Left

SELECT ROUND(AVG(monthlyincome), 2) AS avg_income_attrition
FROM hr_analytics
WHERE attrition = 'Yes';

# Attrition By Years At Company

SELECT yearsatcompany, COUNT(*) AS attrition_count
FROM hr_analytics
WHERE attrition = 'Yes'
GROUP BY yearsatcompany
ORDER BY yearsatcompany;

# Attrition By Overtime

SELECT overtime, COUNT(*) AS attrition_count
FROM hr_analytics
WHERE attrition = 'Yes'
GROUP BY overtime;

# High Performers Who Left

SELECT COUNT(*) AS high_perf_attrition
FROM hr_analytics
WHERE attrition = 'Yes'
AND performancerating >= 3;
