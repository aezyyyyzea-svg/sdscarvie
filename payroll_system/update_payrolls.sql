-- First, drop the existing table if it exists
DROP TABLE IF EXISTS payrolls;

-- Create the updated payrolls table
CREATE TABLE payrolls (
    id INT PRIMARY KEY AUTO_INCREMENT,
    employee_id INT NOT NULL,
    pay_date DATE NOT NULL,
    basic_pay DECIMAL(10,2) NOT NULL,
    hours_worked DECIMAL(10,2) NOT NULL,
    absent_hours DECIMAL(10,2) DEFAULT 0,
    late_minutes INT DEFAULT 0,
    overtime_hours DECIMAL(10,2) DEFAULT 0,
    gross_pay DECIMAL(10,2) NOT NULL,
    tax DECIMAL(10,2) NOT NULL,
    sss DECIMAL(10,2) NOT NULL,
    philhealth DECIMAL(10,2) NOT NULL,
    pagibig DECIMAL(10,2) NOT NULL DEFAULT 100,
    total_deductions DECIMAL(10,2) NOT NULL,
    net_pay DECIMAL(10,2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (employee_id) REFERENCES employees(id) ON DELETE CASCADE,
    INDEX idx_employee_date (employee_id, pay_date),
    INDEX idx_pay_date (pay_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Add comments to explain the columns
ALTER TABLE payrolls
    MODIFY COLUMN basic_pay DECIMAL(10,2) NOT NULL COMMENT 'Monthly base salary',
    MODIFY COLUMN hours_worked DECIMAL(10,2) NOT NULL COMMENT 'Total hours worked in the period',
    MODIFY COLUMN absent_hours DECIMAL(10,2) DEFAULT 0 COMMENT 'Number of hours absent',
    MODIFY COLUMN late_minutes INT DEFAULT 0 COMMENT 'Total minutes of tardiness',
    MODIFY COLUMN overtime_hours DECIMAL(10,2) DEFAULT 0 COMMENT 'Total overtime hours',
    MODIFY COLUMN gross_pay DECIMAL(10,2) NOT NULL COMMENT 'Total pay before deductions',
    MODIFY COLUMN tax DECIMAL(10,2) NOT NULL COMMENT '10% withholding tax',
    MODIFY COLUMN sss DECIMAL(10,2) NOT NULL COMMENT '4.5% SSS contribution',
    MODIFY COLUMN philhealth DECIMAL(10,2) NOT NULL COMMENT '3% PhilHealth contribution',
    MODIFY COLUMN pagibig DECIMAL(10,2) NOT NULL DEFAULT 100 COMMENT 'Fixed Pag-IBIG contribution',
    MODIFY COLUMN total_deductions DECIMAL(10,2) NOT NULL COMMENT 'Sum of all deductions',
    MODIFY COLUMN net_pay DECIMAL(10,2) NOT NULL COMMENT 'Final take-home pay';

-- Create a view for easy reporting
CREATE OR REPLACE VIEW payroll_summary AS
SELECT 
    p.*,
    e.emp_name,
    e.department_id,
    d.name as department_name,
    pos.name as position_name
FROM payrolls p
JOIN employees e ON e.id = p.employee_id
JOIN departments d ON d.id = e.department_id
JOIN positions pos ON pos.id = e.position_id
ORDER BY p.pay_date DESC, e.emp_name;