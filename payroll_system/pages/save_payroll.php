<?php
include '../config/db.php';
session_start();

// Enable error reporting for debugging
error_reporting(E_ALL);
ini_set('display_errors', 1);

// Helper function to sanitize numeric inputs
function sanitize_numeric($value, $default = 0) {
    if (is_null($value) || $value === '') {
        return $default;
    }
    return filter_var(str_replace([',', ' '], ['', ''], $value), FILTER_VALIDATE_FLOAT) ?: $default;
}

// Check if user is logged in
if (!isset($_SESSION['user_id'])) {
    echo json_encode(['success' => false, 'message' => 'Not authorized']);
    exit;
}

// Verify if this is a form submission
if (!isset($_POST['add_payroll'])) {
    echo json_encode(['success' => false, 'message' => 'Invalid form submission']);
    exit;
}

// Verify CSRF token
if (!isset($_POST['csrf_token']) || $_POST['csrf_token'] !== $_SESSION['csrf_token']) {
    echo json_encode(['success' => false, 'message' => 'Invalid security token']);
    exit;
}

// Validate that we have the essential employee ID
if (!isset($_POST['emp_select']) || empty($_POST['emp_select'])) {
    echo json_encode(['success' => false, 'message' => 'Missing employee selection']);
    exit;
}

// Log the received POST data
error_log("Received POST data: " . print_r($_POST, true));

// Log all required fields
$required_fields = [
    'emp_select',
    'basic_pay',
    'pay_date',
    'work_hours',
    'gross_pay',
    'final_net_pay'
];

foreach ($required_fields as $field) {
    $value = isset($_POST[$field]) ? $_POST[$field] : 'NOT SET';
    error_log("Required field $field = $value");
}

// Log required fields check
error_log("Checking for emp_select: " . (isset($_POST['emp_select']) ? $_POST['emp_select'] : 'not set'));
error_log("Checking for pay_date: " . (isset($_POST['pay_date']) ? $_POST['pay_date'] : 'not set'));
error_log("Checking for basic_pay: " . (isset($_POST['basic_pay']) ? $_POST['basic_pay'] : 'not set'));
error_log("Checking for final_net_pay: " . (isset($_POST['final_net_pay']) ? $_POST['final_net_pay'] : 'not set'));
    
    // Log received data
    error_log("Received POST data for payroll: " . print_r($_POST, true));
    
    $data = [
        'emp_id' => filter_var($_POST['emp_select'], FILTER_VALIDATE_INT),
        'pay_date' => $_POST['pay_date'] ?? date('Y-m-d'),
        'basic_pay' => sanitize_numeric($_POST['basic_pay'], 0),
        'work_hours' => sanitize_numeric($_POST['work_hours'], 0),
        'absent_hours' => sanitize_numeric($_POST['absent_hours_input'] ?? 0),
        'late_minutes' => sanitize_numeric($_POST['late_minutes_input'] ?? 0),
        'overtime_hours' => sanitize_numeric($_POST['overtime_hours_input'] ?? 0),
        'gross_pay' => sanitize_numeric($_POST['gross_pay'], 0),
        'deductions' => sanitize_numeric($_POST['total_deductions'], 0),
        'net_pay' => sanitize_numeric($_POST['final_net_pay'], 0),
        'sss' => sanitize_numeric($_POST['sss_input'], 0),
        'philhealth' => sanitize_numeric($_POST['philhealth_input'], 0),
        'pagibig' => sanitize_numeric($_POST['pagibig_input'], 0),
        'tax' => sanitize_numeric($_POST['tax_input'], 0)
    ];

// Generate reference number
function generateRefNo() {
    return 'PR-' . date('Ymd') . '-' . substr(uniqid(), -4);
}

// Validate required fields
$required_fields = [
    'emp_select', 
    'pay_date', 
    'basic_pay', 
    'gross_pay', 
    'final_net_pay',
    'work_hours'
];

foreach ($required_fields as $field) {
    if (!isset($_POST[$field]) || empty($_POST[$field])) {
        error_log("Missing required field: $field");
        echo json_encode(['success' => false, 'message' => "Missing required field: $field"]);
        exit;
    }
}

try {
    // Start transaction
    $conn->begin_transaction();

    // Get employee details
    $emp_query = $conn->prepare("
        SELECT 
            e.id,
            e.salary as basic_pay,
            e.emp_name,
            e.department,
            e.position,
            e.deleted_at,
            d.name as dept_name,
            p.name as position_name
        FROM employees e
        LEFT JOIN departments d ON e.department = d.id
        LEFT JOIN positions p ON e.position = p.id
        WHERE e.id = ? AND e.deleted_at IS NULL
    ");
    
    if (!$emp_query) {
        throw new Exception("Error preparing employee query: " . $conn->error);
    }

    $emp_query->bind_param("i", $data['emp_id']);
    if (!$emp_query->execute()) {
        throw new Exception("Error executing employee query: " . $emp_query->error);
    }
    $emp_result = $emp_query->get_result()->fetch_assoc();

    if (!$emp_result) {
        throw new Exception("Employee not found");
    }

    // Generate reference number
    $ref_no = generateRefNo();

    // Insert payroll record
    $sql = "INSERT INTO payrolls (
        ref_no,
        emp_id,
        pay_date,
        rate_type,
        basic_pay,
        hours_worked,
        absent_hours,
        late_minutes,
        overtime_hours,
        gross_pay,
        tax,
        sss,
        philhealth,
        pagibig,
        deductions,
        net_pay,
        status
    ) VALUES (?, ?, ?, 'monthly', ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'approved')";

    $stmt = $conn->prepare($sql);
    
    if (!$stmt) {
        throw new Exception("Error preparing insert statement: " . $conn->error);
    }

    // Sanitize numeric inputs
    $hours_worked = isset($data['work_hours']) ? floatval($data['work_hours']) : 0;
    $absent_hours = isset($data['absent_hours']) ? floatval($data['absent_hours']) : 0;
    $late_minutes = isset($data['late_minutes']) ? floatval($data['late_minutes']) : 0;
    $overtime_hours = isset($data['overtime_hours']) ? floatval($data['overtime_hours']) : 0;
    $deductions = isset($data['deductions']) ? floatval($data['deductions']) : 0;
    $sss = isset($data['sss_input']) ? floatval($data['sss_input']) : 0;
    $philhealth = isset($data['philhealth_input']) ? floatval($data['philhealth_input']) : 0;
    $pagibig = isset($data['pagibig_input']) ? floatval($data['pagibig_input']) : 0;
    $tax = isset($data['tax_input']) ? floatval($data['tax_input']) : 0;

    // Bind parameters
    $stmt->bind_param(
        "sisdddddddddddds",
        $ref_no,
        $emp_result['id'],
        $data['pay_date'],
        $data['basic_pay'],
        $hours_worked,
        $absent_hours,
        $late_minutes,
        $overtime_hours,
        $data['gross_pay'],
        $tax,
        $sss,
        $philhealth,
        $pagibig,
        $deductions,
        $data['net_pay'],
        'approved'
    );

    // Execute the statement
    if (!$stmt->execute()) {
        throw new Exception("Error executing statement: " . $stmt->error);
    }

    // Get the inserted payroll ID
    $payroll_id = $stmt->insert_id;

    $conn->commit();
    
    // Return success with redirect URLs
    echo json_encode([
        'success' => true,
        'message' => 'Payroll submitted successfully!',
        'ref_no' => $ref_no,
        'report_url' => "reports.php",
        'employee' => [
            'name' => $emp_result['emp_name'],
            'department' => $emp_result['dept_name'],
            'position' => $emp_result['position_name']
        ],
        'payroll' => [
            'ref_no' => $ref_no,
            'pay_date' => $data['pay_date'],
            'basic_pay' => number_format($data['basic_pay'], 2),
            'net_pay' => number_format($data['net_pay'], 2)
        ]
    ]);

} catch (Exception $e) {
    $conn->rollback();
    error_log("Payroll submission error: " . $e->getMessage());
    echo json_encode([
        'success' => false,
        'message' => $e->getMessage()
    ]);
}

// Clean up
if (isset($stmt)) {
    $stmt->close();
}

if (isset($emp_query)) {
    $emp_query->close();
}
$conn->close();
?>