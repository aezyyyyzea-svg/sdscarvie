// Employee selection handling
document.addEventListener('DOMContentLoaded', function() {
    console.log('Employee selection script loaded');
    
    const deptSelect = document.getElementById('dept_select');
    const empSelect = document.getElementById('emp_select');
    
    if (!deptSelect) {
        console.error('Department select element not found!');
        return;
    }
    
    if (!empSelect) {
        console.error('Employee select element not found!');
        return;
    }
    
    console.log('Department options:', Array.from(deptSelect.options).map(opt => ({
        value: opt.value,
        text: opt.text
    })));

    function updateEmployeeDropdown(department) {
        if (!department) {
            empSelect.innerHTML = '<option value="">Select Department First</option>';
            empSelect.disabled = true;
            return;
        }

        // Clear and disable employee select
        empSelect.innerHTML = '<option value="">Loading employees...</option>';
        empSelect.disabled = true;

        // Use encodeURIComponent to handle special characters in department names
        fetch(`get_dept_pos.php?department=${encodeURIComponent(department)}`)
            .then(response => response.json())
            .then(data => {
                empSelect.innerHTML = '<option value="">Select Employee</option>';

                if (data.error) {
                    empSelect.innerHTML = `<option value="">Error: ${data.error}</option>`;
                    empSelect.disabled = true;
                    return;
                }

                if (!data.data || data.data.length === 0) {
                    empSelect.innerHTML = '<option value="">No employees found</option>';
                    empSelect.disabled = true;
                    return;
                }

                data.data.forEach(employee => {
                    const option = document.createElement('option');
                    option.value = employee.id;
                    option.textContent = `${employee.name} - ${employee.position_name}`;
                    option.dataset.salary = employee.salary;
                    option.dataset.position = employee.position_name;
                    empSelect.appendChild(option);
                });
                
                empSelect.disabled = false;

                // If there's only one employee, select them automatically
                if (data.data.length === 1) {
                    empSelect.value = data.data[0].id;
                    empSelect.dispatchEvent(new Event('change'));
                }
            })
            .catch(error => {
                console.error('Error fetching employees:', error);
                empSelect.innerHTML = '<option value="">Error loading employees</option>';
                empSelect.disabled = true;
            });
    }

    // Handle department selection
    deptSelect.addEventListener('change', function() {
        const department = this.value;
        console.log('Selected department:', department);
        updateEmployeeDropdown(department);
    });

    // Handle employee selection
    empSelect.addEventListener('change', function() {
        const selectedOption = this.options[this.selectedIndex];
        
        // Clear fields if no employee is selected
        if (!selectedOption || selectedOption.value === '') {
            if (document.getElementById('position_name')) {
                document.getElementById('position_name').value = '';
            }
            if (document.getElementById('monthly_base_salary')) {
                document.getElementById('monthly_base_salary').value = '';
            }
            return;
        }

        // Update position and salary if employee is selected
        if (selectedOption.dataset.position) {
            const positionField = document.getElementById('position_name');
            if (positionField) {
                positionField.value = selectedOption.dataset.position;
            }
        }

        if (selectedOption.dataset.salary) {
            const salaryField = document.getElementById('monthly_base_salary');
            if (salaryField) {
                salaryField.value = selectedOption.dataset.salary;
            }
        }
    });

    // Initial load if department is pre-selected
    if (deptSelect.value) {
        updateEmployeeDropdown(deptSelect.value);
    }
});