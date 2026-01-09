package com.food.model;

public class Cart {
    private int id;
    private int userId;
    private int foodId;
    private String foodName;  // Make sure this matches your DB or logic
    private String foodImage; // Make sure this matches your DB or logic
    private double price;
    private int quantity;

    // Add these specific getters that the JSP is crying about:
    public String getFoodName() { return foodName; }
    public void setFoodName(String foodName) { this.foodName = foodName; }

    public String getFoodImage() { return foodImage; }
    public void setFoodImage(String foodImage) { this.foodImage = foodImage; }

    // Existing getters/setters...
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }
    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }
}