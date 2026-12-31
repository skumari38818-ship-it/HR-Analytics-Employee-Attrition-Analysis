USE hr_analytics;

SELECT COUNT(*) AS Total_Employees
FROM hr_employee_data;

DESCRIBE hr_employee_data;

-- Overall Employee Attrition --  

SELECT 
Attrition,
COUNT(*)AS Employee_Count
FROM hr_employee_data
GROUP BY Attrition;

SELECT 
Attrition,
COUNT(*)AS Employee_Count,
ROUND(COUNT(*)*100.0/(SELECT COUNT(*)FROM
hr_employee_data),2) AS Percentage
FROM hr_employee_data
GROUP BY Attrition;

-- Job Role-wise Employee Attrition Analysis

SELECT
    `Job Role`,
    Attrition,
    COUNT(*) AS Employee_Count
FROM hr_employee_data
GROUP BY `Job Role`, Attrition
ORDER BY `Job Role`;

-- Calculate Job Role-wise Attrition Percentage

SELECT
    `Job Role`,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Left' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Left' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Percentage
FROM hr_employee_data
GROUP BY `Job Role`
ORDER BY Attrition_Percentage DESC;

-- Overtime-wise Employee Attrition Analysis --

SELECT
    Overtime,
    COUNT(*) AS Total_Employees,
    SUM(CASE
        WHEN Attrition = 'Left' THEN 1
        ELSE 0
    END) AS Employees_Left,
    ROUND(
        SUM(CASE
            WHEN Attrition = 'Left' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Percentage
FROM hr_employee_data
GROUP BY Overtime
ORDER BY Attrition_Percentage DESC;

-- Job Level-wise Attrition Analysis

SELECT
    `Job Level`,
    COUNT(*) AS Total_Employees,
    SUM(
        CASE
            WHEN Attrition = 'Left' THEN 1
            ELSE 0
        END
    ) AS Employees_Left,
    ROUND(
        SUM(
            CASE
                WHEN Attrition = 'Left' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Percentage
FROM hr_employee_data
GROUP BY `Job Level`
ORDER BY Attrition_Percentage DESC;

-- Work-Life Balance-wise Attrition Analysis

SELECT
    `Work-Life Balance`,
    COUNT(*) AS Total_Employees,
    SUM(
        CASE
            WHEN Attrition = 'Left' THEN 1
            ELSE 0
        END
    ) AS Employees_Left,
    ROUND(
        SUM(
            CASE
                WHEN Attrition = 'Left' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Percentage
FROM hr_employee_data
GROUP BY `Work-Life Balance`
ORDER BY Attrition_Percentage DESC;

-- Gender-wise Attrition Analysis

SELECT
    Gender,
    COUNT(*) AS Total_Employees,
    SUM(
        CASE
            WHEN Attrition = 'Left' THEN 1
            ELSE 0
        END
    ) AS Employees_Left,
    ROUND(
        SUM(
            CASE
                WHEN Attrition = 'Left' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),2
    ) AS Attrition_Percentage
FROM hr_employee_data
GROUP BY Gender
ORDER BY Attrition_Percentage DESC;

-- Age Group-wise Attrition Analysis

SELECT
    CASE
        WHEN Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN Age BETWEEN 26 AND 35 THEN '26-35'
        WHEN Age BETWEEN 36 AND 45 THEN '36-45'
        WHEN Age BETWEEN 46 AND 55 THEN '46-55'
        WHEN Age BETWEEN 56 AND 59 THEN '56-59'
    END AS Age_Group,
    COUNT(*) AS Total_Employees,
    SUM(
        CASE
            WHEN Attrition = 'Left' THEN 1
            ELSE 0
        END
    ) AS Employees_Left,
    ROUND(
        SUM(
            CASE
                WHEN Attrition = 'Left' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),2
    ) AS Attrition_Percentage
FROM hr_employee_data
GROUP BY Age_Group
ORDER BY Attrition_Percentage DESC;

-- Job Satisfaction-wise Attrition Analysis

SELECT
    `Job Satisfaction`,
    COUNT(*) AS Total_Employees,
    SUM(
        CASE
            WHEN Attrition = 'Left' THEN 1
            ELSE 0
        END
    ) AS Employees_Left,
    ROUND(
        SUM(
            CASE
                WHEN Attrition = 'Left' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Percentage
FROM hr_employee_data
GROUP BY `Job Satisfaction`
ORDER BY Attrition_Percentage DESC;

-- Marital Status-wise Attrition Analysis

SELECT
    `Marital Status`,
    COUNT(*) AS Total_Employees,
    SUM(
        CASE
            WHEN Attrition = 'Left' THEN 1
            ELSE 0
        END
    ) AS Employees_Left,
    ROUND(
        SUM(
            CASE
                WHEN Attrition = 'Left' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Percentage
FROM hr_employee_data
GROUP BY `Marital Status`
ORDER BY Attrition_Percentage DESC;

-- Education Level-wise Attrition Analysis

SELECT
    `Education Level`,
    COUNT(*) AS Total_Employees,

    SUM(
        CASE
            WHEN Attrition = 'Left' THEN 1
            ELSE 0
        END
    ) AS Employees_Left,
    ROUND(
        SUM(
            CASE
                WHEN Attrition = 'Left' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Percentage
FROM hr_employee_data
GROUP BY `Education Level`
ORDER BY Attrition_Percentage DESC;

-- Years at Company-wise Attrition Analysis

SELECT
    CASE
        WHEN `Years at Company` BETWEEN 0 AND 5 THEN '0-5 Years'
        WHEN `Years at Company` BETWEEN 6 AND 10 THEN '6-10 Years'
        WHEN `Years at Company` BETWEEN 11 AND 15 THEN '11-15 Years'
        WHEN `Years at Company` BETWEEN 16 AND 20 THEN '16-20 Years'
        ELSE 'Above 20 Years'
    END AS Experience_Group,
    COUNT(*) AS Total_Employees,
    SUM(
        CASE
            WHEN Attrition = 'Left' THEN 1
            ELSE 0
        END
    ) AS Employees_Left,

    ROUND(
        SUM(
            CASE
                WHEN Attrition = 'Left' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Percentage
FROM hr_employee_data
GROUP BY Experience_Group
ORDER BY Attrition_Percentage DESC;
-- 12. Job Role-wise Employee Summary

SELECT
    `Job Role`,

    COUNT(*) AS Total_Employees,

    SUM(
        CASE
            WHEN Attrition = 'Left' THEN 1
            ELSE 0
        END
    ) AS Employees_Left,

    SUM(
        CASE
            WHEN Attrition = 'Stayed' THEN 1
            ELSE 0
        END
    ) AS Employees_Stayed
FROM hr_employee_data
GROUP BY `Job Role`
ORDER BY Total_Employees DESC;
-- 13. Promotion-wise Attrition Analysis

SELECT
    `Number of Promotions`,

    COUNT(*) AS Total_Employees,

    SUM(
        CASE
            WHEN Attrition = 'Left' THEN 1
            ELSE 0
        END
    ) AS Employees_Left,

    ROUND(
        SUM(
            CASE
                WHEN Attrition = 'Left' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Percentage
FROM hr_employee_data
GROUP BY `Number of Promotions`
ORDER BY `Number of Promotions`;

-- 14. Monthly Income-wise Attrition Analysis

SELECT
    CASE
        WHEN `Monthly Income` < 3000 THEN 'Below 3000'
        WHEN `Monthly Income` BETWEEN 3000 AND 5000 THEN '3000-5000'
        WHEN `Monthly Income` BETWEEN 5001 AND 7000 THEN '5001-7000'
        WHEN `Monthly Income` BETWEEN 7001 AND 9000 THEN '7001-9000'
        ELSE 'Above 9000'
    END AS Income_Group,

    COUNT(*) AS Total_Employees,

    SUM(CASE
        WHEN Attrition = 'Left' THEN 1
        ELSE 0
    END) AS Employees_Left,
    ROUND(
        SUM(CASE
            WHEN Attrition = 'Left' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Percentage
FROM hr_employee_data
GROUP BY Income_Group
ORDER BY Attrition_Percentage DESC;
-- 15. Distance from Home-wise Attrition Analysis

SELECT
    CASE
        WHEN `Distance from Home` BETWEEN 1 AND 5 THEN '1-5'
        WHEN `Distance from Home` BETWEEN 6 AND 10 THEN '6-10'
        WHEN `Distance from Home` BETWEEN 11 AND 15 THEN '11-15'
        WHEN `Distance from Home` BETWEEN 16 AND 20 THEN '16-20'
        ELSE 'Above 20'
    END AS Distance_Group,

    COUNT(*) AS Total_Employees,

    SUM(CASE
        WHEN Attrition = 'Left' THEN 1
        ELSE 0
    END) AS Employees_Left,

    ROUND(
        SUM(CASE
            WHEN Attrition = 'Left' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Percentage

FROM hr_employee_data

GROUP BY Distance_Group

ORDER BY Attrition_Percentage DESC;
