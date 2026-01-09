// cart.js

let cart = JSON.parse(localStorage.getItem('cart')) || [];

function displayCart() {
    const cartDiv = document.getElementById('cart-items');
    const totalDiv = document.getElementById('cart-total');
    cartDiv.innerHTML = '';
    let total = 0;

    if (cart.length === 0) {
        cartDiv.innerHTML = '<p>Your cart is empty.</p>';
    } else {
        cart.forEach((item, index) => {
            total += item.price;
            cartDiv.innerHTML += `
        <div class="cart-item">
          ${item.name} - $${item.price.toFixed(2)}
          <button onclick="removeItem(${index})">Remove</button>
        </div>
      `;
        });
    }

    totalDiv.innerHTML = `<strong>Total: $${total.toFixed(2)}</strong>`;
}

function removeItem(index) {
    cart.splice(index, 1);
    localStorage.setItem('cart', JSON.stringify(cart));
    displayCart();
}

function placeOrder() {
    if (cart.length === 0) {
        alert('Cart is empty!');
        return;
    }

    // Check for first-time user discount
    let user = JSON.parse(localStorage.getItem('currentUser'));
    let discount = 0;
    if (user && user.firstTime) {
        discount = 0.1; // 10%
        user.firstTime = false;
        localStorage.setItem('currentUser', JSON.stringify(user));
        let users = JSON.parse(localStorage.getItem('users'));
        let index = users.findIndex(u => u.email === user.email);
        users[index] = user;
        localStorage.setItem('users', JSON.stringify(users));
        alert('10% discount applied for first-time order!');
    }

    let order = { items: cart, discount, total: cart.reduce((sum, i) => sum + i.price, 0) * (1 - discount) };
    localStorage.setItem('lastOrder', JSON.stringify(order));
    cart = [];
    localStorage.setItem('cart', JSON.stringify(cart));
    window.location.href = 'order-success.html';
}

// Run on page load
displayCart();
