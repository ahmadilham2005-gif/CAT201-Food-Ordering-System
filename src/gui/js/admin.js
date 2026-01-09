// admin.js

let foods = [
    { name: 'Pizza', price: 12.99 },
    { name: 'Burger', price: 9.99 },
    { name: 'Pasta', price: 10.99 },
];

let orders = JSON.parse(localStorage.getItem('orders')) || [];

function displayFoods() {
    const foodDiv = document.getElementById('food-list');
    foodDiv.innerHTML = '';
    foods.forEach((food, index) => {
        foodDiv.innerHTML += `
      <div class="food-item">
        ${food.name} - $${food.price.toFixed(2)}
        <button onclick="editFood(${index})">Edit</button>
        <button onclick="deleteFood(${index})">Delete</button>
      </div>
    `;
    });
}

function addFood() {
    const name = prompt('Food name:');
    const price = parseFloat(prompt('Price:'));
    if (!name || isNaN(price)) return;
    foods.push({ name, price });
    displayFoods();
}

function editFood(index) {
    const name = prompt('New name:', foods[index].name);
    const price = parseFloat(prompt('New price:', foods[index].price));
    if (!name || isNaN(price)) return;
    foods[index] = { name, price };
    displayFoods();
}

function deleteFood(index) {
    foods.splice(index, 1);
    displayFoods();
}

function displayOrders() {
    const ordersDiv = document.getElementById('orders-list');
    ordersDiv.innerHTML = '';
    orders.forEach((order, idx) => {
        ordersDiv.innerHTML += `
      <div class="order-item">
        Order ${idx + 1}: ${order.items.map(i => i.name).join(', ')} - Total: $${order.total.toFixed(2)}
      </div>
    `;
    });
}

// Run on page load
if (document.getElementById('food-list')) displayFoods();
if (document.getElementById('orders-list')) displayOrders();
