// Client-side validation for the register/login forms.
// (No server round-trip here - the server re-validates everything again anyway.)

function isBlank(v) { return !v || v.trim().length === 0; }
function isValidEmail(v) { return /^[\w.+-]+@[\w-]+\.[a-zA-Z]{2,}$/.test(v); }

function validateRegisterForm(e) {
    const username = document.getElementById('username').value;
    const password = document.getElementById('password').value;
    const confirmPassword = document.getElementById('confirmPassword').value;
    const email = document.getElementById('email').value;
    const studentName = document.getElementById('studentName').value;
    const department = document.getElementById('department').value;
    const rollNo = document.getElementById('rollNo').value;
    const errorBox = document.getElementById('formError');
    errorBox.style.display = 'none';

    let error = null;
    if (isBlank(username) || isBlank(password) || isBlank(email) || isBlank(studentName)
            || isBlank(department) || isBlank(rollNo)) {
        error = 'All required fields must be filled.';
    } else if (username.length < 4) {
        error = 'Username must be at least 4 characters.';
    } else if (password.length < 6) {
        error = 'Password must be at least 6 characters.';
    } else if (password !== confirmPassword) {
        error = 'Passwords do not match.';
    } else if (!isValidEmail(email)) {
        error = 'Please enter a valid email address.';
    }

    if (error) {
        e.preventDefault();
        errorBox.textContent = error;
        errorBox.style.display = 'block';
        return false;
    }
    return true;
}

function validateLoginForm(e) {
    const username = document.getElementById('username').value;
    const password = document.getElementById('password').value;
    const errorBox = document.getElementById('formError');
    errorBox.style.display = 'none';

    if (isBlank(username) || isBlank(password)) {
        e.preventDefault();
        errorBox.textContent = 'Username and password are required.';
        errorBox.style.display = 'block';
        return false;
    }
    return true;
}