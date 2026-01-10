// auth.js

// Mock user storage
let users = JSON.parse(localStorage.getItem('users')) || [];

// Login function
function login() {
    const email = document.getElementById('login-email').value;
    const password = document.getElementById('login-password').value;

    const user = users.find(u => u.email === email && u.password === password);
    if (user) {
        localStorage.setItem('currentUser', JSON.stringify(user));
        alert('Login successful!');
        window.location.href = 'menu.html';
    } else {
        alert('Invalid email or password!');
    }
}

// Register function
function register() {
    const name = document.getElementById('reg-name').value;
    const email = document.getElementById('reg-email').value;
    const password = document.getElementById('reg-password').value;

    if (users.some(u => u.email === email)) {
        alert('User already exists!');
        return;
    }

    const newUser = { name, email, password, firstTime: true };
    users.push(newUser);
    localStorage.setItem('users', JSON.stringify(users));
    alert('Registration successful! Please login.');
    window.location.href = 'login.html';
}
