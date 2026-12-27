package com.food.model;

public class Menu {
    private int id;
    private String name;
    private double price;
    private String description;
    private String category;
    private String image;

    public Menu() {}

    // ID is used as the Primary Key for 'food_items'
    // and as a Foreign Key (food_id) in the 'cart' table.
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public String getImage() { return image; }
    public void setImage(String image) { this.image = image; }
}