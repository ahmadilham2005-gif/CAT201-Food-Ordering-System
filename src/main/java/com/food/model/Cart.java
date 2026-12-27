package com.food.model;

// Inheriting from Menu allows us to access name, price, and image
// without re-declaring them, avoiding "null" value errors.
public class Cart extends Menu {
    private int cartId;
    private int userId;
    private int quantity;

    public Cart() {}

    public int getCartId() { return cartId; }
    public void setCartId(int cartId) { this.cartId = cartId; }
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }
}