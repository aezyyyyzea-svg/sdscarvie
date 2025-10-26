// Function to show success popup
function showSuccessPopup(data) {
    Swal.fire({
        title: 'Success!',
        text: 'Payroll has been submitted successfully!',
        icon: 'success',
        confirmButtonText: 'View Reports',
        showConfirmButton: true,
    }).then((result) => {
        // Redirect to reports.php
        window.location.href = 'reports.php';
    });
}

// Function to show error popup
function showErrorPopup(message) {
    Swal.fire({
        title: 'Error!',
        text: message || 'Something went wrong. Please try again.',
        icon: 'error',
        confirmButtonText: 'OK'
    });
}

// Function to show loading state
function showLoading() {
    Swal.fire({
        title: 'Processing...',
        text: 'Please wait while we submit the payroll.',
        allowOutsideClick: false,
        allowEscapeKey: false,
        allowEnterKey: false,
        showConfirmButton: false,
        didOpen: () => {
            Swal.showLoading();
        }
    });
}

// Function to validate form data
function validateFormData(formData) {
    const requiredFields = [
        'emp_select',
        'pay_date',
        'basic_pay',
        'work_hours',
        'gross_pay',
        'final_net_pay'
    ];

    for (let field of requiredFields) {
        if (!formData.get(field)) {
            throw new Error(`${field.replace('_', ' ')} is required`);
        }
    }

    // Validate numeric fields
    const numericFields = [
        'basic_pay',
        'work_hours',
        'gross_pay',
        'final_net_pay'
    ];

    for (let field of numericFields) {
        const value = parseFloat(formData.get(field));
        if (isNaN(value) || value < 0) {
            throw new Error(`Invalid value for ${field.replace('_', ' ')}`);
        }
    }
}

// Function to get all calculations
function getCalculations() {
    return {
        basic_pay: document.getElementById('basic_pay')?.value || '0',
        work_hours: document.getElementById('work_hours')?.value || '0',
        overtime_hours: document.getElementById('overtime_hours_input')?.value || '0',
        absent_hours: document.getElementById('absent_hours_input')?.value || '0',
        late_minutes: document.getElementById('late_minutes_input')?.value || '0',
        gross_pay: document.getElementById('gross_pay')?.value || '0',
        net_pay: document.getElementById('final_net_pay')?.value || '0',
        tax: document.getElementById('tax_input')?.value || '0',
        sss: document.getElementById('sss_input')?.value || '0',
        philhealth: document.getElementById('philhealth_input')?.value || '0',
        pagibig: document.getElementById('pagibig_input')?.value || '0',
        total_deductions: document.getElementById('total_deductions')?.value || '0'
    };
}

// Function to format the form data
function formatFormData() {
    const form = document.querySelector('form');
    const formData = new FormData(form);

    // Set current date for pay_date if not already set
    if (!formData.get('pay_date')) {
        const today = new Date();
        const formattedDate = today.toISOString().split('T')[0];
        formData.append('pay_date', formattedDate);
    }

    // Add calculated fields to the form data
    const calculations = getCalculations();
    for (let [key, value] of Object.entries(calculations)) {
        formData.append(key, value.replace(/[^0-9.]/g, '')); // Remove any non-numeric characters except decimal point
    }

    return formData;
}

// Function to handle form submission
async function handleSubmit(event) {
    event.preventDefault();

    try {
        showLoading();

        const formData = formatFormData();
        validateFormData(formData);

        const response = await fetch('save_payroll.php', {
            method: 'POST',
            body: formData
        });

        const data = await response.json();

        if (data.success) {
            showSuccessPopup(data);
        } else {
            showErrorPopup(data.message);
        }
    } catch (error) {
        showErrorPopup(error.message);
    }
}

// Initialize form submission handling
document.addEventListener('DOMContentLoaded', () => {
    const form = document.querySelector('form');
    if (form) {
        form.addEventListener('submit', handleSubmit);
    }

    // Add CSRF token to form if not present
    if (!form.querySelector('input[name="csrf_token"]')) {
        const csrfToken = document.createElement('input');
        csrfToken.type = 'hidden';
        csrfToken.name = 'csrf_token';
        csrfToken.value = document.querySelector('meta[name="csrf-token"]')?.content || '';
        form.appendChild(csrfToken);
    }
});