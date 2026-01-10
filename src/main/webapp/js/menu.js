// menu.js

let menu = [
    { name: 'Pizza', price: 12.99 },
    { name: 'Burger', price: 9.99 },
    { name: 'Pasta', price: 10.99 },
    { name: 'Salad', price: 7.99 },
];

// Initialize cart
let cart = JSON.parse(localStorage.getItem('cart')) || [];

function displayMenu() {
    const menuDiv = document.getElementById('menu-items');
    menuDiv.innerHTML = '';
    menu.forEach(item => {
        menuDiv.innerHTML += `
      <div class="menu-item">
        <h3>${item.name}</h3>
        <p>$${item.price.toFixed(2)}</p>
        <button onclick="addToCart('${item.name}', ${item.price})">Add to Cart</button>
      </div>
    `;
    });
}

function addToCart(name, price) {
    cart.push({ name, price });
    localStorage.setItem('cart', JSON.stringify(cart));
    document.getElementById('cart-count').textContent = cart.length;
    alert(`${name} added to cart!`);
}

// Run on page load
displayMenu();
document.getElementById('cart-count').textContent = cart.length;
