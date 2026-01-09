// order.js

function displayOrderSummary() {
    const order = JSON.parse(localStorage.getItem('lastOrder'));
    const summaryDiv = document.getElementById('order-summary');

    if (!order) {
        summaryDiv.innerHTML = '<p>No order found.</p>';
        return;
    }

    let html = '<h2>Order Summary</h2><ul>';
    order.items.forEach(item => {
        html += `<li>${item.name} - $${item.price.toFixed(2)}</li>`;
    });
    html += '</ul>';
    html += `<p>Discount: ${order.discount * 100}%</p>`;
    html += `<p><strong>Total: $${order.total.toFixed(2)}</strong></p>`;

    summaryDiv.innerHTML = html;
}

// Run on page load
displayOrderSummary();
