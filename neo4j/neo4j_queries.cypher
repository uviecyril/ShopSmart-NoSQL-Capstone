// ShopSmart - Smart Retail Store Analytics
// Student: Cyril Edemu
// Course: ITDS 1374
// Houston City College - Fall 2026
// Database: Neo4j AuraDB
// Individual Capstone Project

// 1. CREATE CUSTOMER NODES

MERGE (c1:Customer:ShopSmart {customer_id: 'C001'})
SET c1.name = 'Customer 1'
MERGE (c2:Customer:ShopSmart {customer_id: 'C002'})
SET c2.name = 'Customer 2'
MERGE (c3:Customer:ShopSmart {customer_id: 'C003'})
SET c3.name = 'Customer 3'
RETURN c1, c2, c3;

// 2. CREATE PRODUCT NODES

MERGE (p1:Product:ShopSmart {product_id: 'P001'})
SET p1.name = 'Wireless Mouse', p1.price = 25.99
MERGE (p2:Product:ShopSmart {product_id: 'P002'})
SET p2.name = 'Mechanical Keyboard', p2.price = 79.99
MERGE (p3:Product:ShopSmart {product_id: 'P003'})
SET p3.name = 'Ergonomic Office Chair', p3.price = 149.99
RETURN p1, p2, p3;

// 3. CREATE PURCHASE RELATIONSHIPS

UNWIND [
    {cid: 'C001', pid: 'P001', qty: 1},
    {cid: 'C001', pid: 'P002', qty: 1},
    {cid: 'C002', pid: 'P001', qty: 1},
    {cid: 'C002', pid: 'P003', qty: 1},
    {cid: 'C003', pid: 'P002', qty: 2},
    {cid: 'C003', pid: 'P003', qty: 1}
] AS purchase
MATCH (c:Customer:ShopSmart {customer_id: purchase.cid})
MATCH (p:Product:ShopSmart {product_id: purchase.pid})
MERGE (c)-[r:PURCHASED]->(p)
SET r.quantity = purchase.qty
RETURN c, r, p;

// 4. READ ALL SHOPSMART NODES

MATCH (n:ShopSmart)
RETURN n;

// 5. UPDATE PRODUCT INFORMATION

MATCH (p:Product:ShopSmart {product_id: 'P001'})
SET p.price = 25.99
RETURN p;

// 6. CREATE AND DELETE TEMPORARY TEST NODE

CREATE (:ShopSmart:Test {test_id: 'TEST001'});

MATCH (n:ShopSmart:Test {test_id: 'TEST001'})
DELETE n;

// 7. DISPLAY COMPLETE PURCHASE GRAPH

MATCH (c:Customer:ShopSmart)
-[r:PURCHASED]->(p:Product:ShopSmart)
RETURN c, r, p;

// 8. CUSTOMER PURCHASE HISTORY

MATCH (c:Customer:ShopSmart)
-[r:PURCHASED]->(p:Product:ShopSmart)
WHERE c.customer_id = 'C001'
RETURN c, r, p;

// 9. PERSONALIZED PRODUCT RECOMMENDATION

MATCH (c:Customer:ShopSmart {customer_id: 'C001'})
-[:PURCHASED]->(p:Product:ShopSmart)
<-[:PURCHASED]-(other:Customer:ShopSmart)
-[:PURCHASED]->(recommended:Product:ShopSmart)
WHERE other <> c
AND NOT EXISTS {
    MATCH (c)-[:PURCHASED]->(recommended)
}
RETURN recommended.product_id AS product_id,
       recommended.name AS recommended_product,
       count(DISTINCT other) AS recommendation_score
ORDER BY recommendation_score DESC;

// Result:
// P003 - Ergonomic Office Chair
// Recommendation score: 2

// 10. PRODUCT POPULARITY ANALYSIS

MATCH (c:Customer:ShopSmart)
-[r:PURCHASED]->(p:Product:ShopSmart)
RETURN p.product_id AS product_id,
       p.name AS product_name,
       count(DISTINCT c) AS total_customers
ORDER BY total_customers DESC;

// 11. COUNT SHOPSMART NODE TYPES

MATCH (n:ShopSmart)
RETURN labels(n) AS node_type,
       count(n) AS total;

// End of Neo4j demonstration
