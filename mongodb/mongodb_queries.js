// ShopSmart - Smart Retail Store Analytics
// Student: Cyril Edemu
// Course: ITDS 1374
// Houston City College - Fall 2026
// Database: MongoDB Atlas
// Individual Capstone Project

db = db.getSiblingDB("ShopSmartDB");

// ==========================================
// 1. CREATE - Insert sample products
// ==========================================

db.products.insertMany([
    {
        product_id: "P001",
        name: "Wireless Mouse",
        category: "Electronics",
        price: 25.99,
        stock: 48
    },
    {
        product_id: "P002",
        name: "Mechanical Keyboard",
        category: "Electronics",
        price: 79.99,
        stock: 27
    },
    {
        product_id: "P003",
        name: "Ergonomic Office Chair",
        category: "Furniture",
        price: 149.99,
        stock: 8
    }
]);

// ==========================================
// 2. READ - Display all products
// ==========================================

db.products.find();

// ==========================================
// 3. UPDATE - Update product stock
// ==========================================

db.products.updateOne(
    { product_id: "P001" },
    { $set: { stock: 48 } }
);

// ==========================================
// 4. DELETE - Remove a temporary test product
// ==========================================

db.products.deleteOne(
    { product_id: "TEST001" }
);

// ==========================================
// 5. QUERY - Find electronics products
// ==========================================

db.products.find({
    category: "Electronics"
});

// ==========================================
// 6. QUERY - Find low-stock products
// ==========================================

db.products.find({
    stock: { $lt: 10 }
});

// ==========================================
// 7. AGGREGATION - Products by category
// ==========================================

db.products.aggregate([
    {
        $group: {
            _id: "$category",
            total_products: { $sum: 1 },
            average_price: { $avg: "$price" }
        }
    }
]);

// ==========================================
// 8. AGGREGATION - Inventory value
// ==========================================

db.products.aggregate([
    {
        $group: {
            _id: "$category",
            total_inventory_value: {
                $sum: {
                    $multiply: ["$price", "$stock"]
                }
            }
        }
    }
]);

// ==========================================
// 9. INDEXING
// ==========================================

db.products.createIndex({ product_id: 1 });

db.products.createIndex({ category: 1 });

// Display indexes

db.products.getIndexes();

// ==========================================
// 10. VERIFY INDEX USAGE
// ==========================================

db.products.find({
    product_id: "P001"
}).explain("executionStats");

// End of MongoDB demonstration
