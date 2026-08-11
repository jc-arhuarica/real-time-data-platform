USE RetailDB;
GO


INSERT INTO sales.Customer
(
    FirstName,
    LastName,
    Email,
    Phone
)
VALUES
('John','Smith','john@email.com','555111111'),
('Jane','Doe','jane@email.com','555111112'),
('james','rodriguez','james@email.com','555111113'),
('Andres','Terrones','andresterr@email.com','555111114'),
('Milagros','sanchez','milagros@email.com','555111115'),
('Maria','Garcia','maria@email.com','555111116'),
('Jorge','rivera','jorger@email.com','555111117'),
('Natalia','Chavez','nataliach@email.com','555111118'),
('Gloria','Aguilar','gloria@email.com','555111119'),
('Sthepanie','Cahuana','sthepanieca@email.com','555111120'),
('Maura','Romero','mauraro@email.com','555111121'),
('Claudio','Carhuarica','claudiocar@email.com','555111122'),
('Lisset','Mendoza','lissetme@email.com','555111123'),
('Bryan','Corbachon','bryancor@email.com','555111124'),
('Gustavo','alva','gustavoalva@email.com','555111125'),
('Javier','villegas','javiervi@email.com','555111126'),
('Raul','Arias','raulari@email.com','555111127'),
('Elias','pillaca','eliaspilla@email.com','555111128'),
('Carlos','Garcia','carlosgar@email.com','555111129'),
('Gary','Reyes','garyreyes@email.com','555111130');

INSERT INTO sales.Product
(
    ProductName,
    Category,
    Price,
    StockQuantity
)
VALUES
('Laptop','Electronics',1200,50),
('Keyboard','Electronics',40,200),
('Mouse','Electronics',20,300),
('Camara','Electronics',200,100),
('Headphones','Electronics',80,200),
('TV','Electronics',300,70),
('Microwave','Electronics',150,180),
('Refrigarator','Electronics',2000,40),
('SmartWatch','Electronics',120,200),
('Playstation 5','Electronics',3000,10),
('Whole Milk','Food & Grocery',5,300),
('Greek Yogurt','Food & Grocery',8,200),
('Cheddar Cheese','Food & Grocery',7,100),
('Cage-Free Eggs','Food & Grocery',15,100),
('Organic Bananas','Food & Grocery',3,150);

PRINT 'Seed completed.';