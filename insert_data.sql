USE P10;

# Customers values
INSERT INTO Customers VALUES
                          (1, 'Olena', 'Kovalenko', 'olena.k@example.com', 'Kyiv', 'Ukraine'),
                          (2, 'Dmytro', 'Shevchenko', 'dmytro.s@example.com', 'Lviv', 'Ukraine'),
                          (3, 'Iryna', 'Petrenko', 'iryna.p@example.com', 'Odesa', 'Ukraine'),
                          (4, 'Maksym', 'Bondar', 'maksym.b@example.com', 'Kharkiv', 'Ukraine'),
                          (5, 'Svitlana', 'Ivanova', 'svitlana.i@example.com', 'Dnipro', 'Ukraine'),
                          (6, 'Taras', 'Melnyk', 'taras.m@example.com', 'Kyiv', 'Ukraine'),
                          (7, 'Yulia', 'Tkachenko', 'yulia.t@example.com', 'Vinnytsia', 'Ukraine'),
                          (8, 'Andriy', 'Kravets', 'andriy.k@example.com', 'Lviv', 'Ukraine');

# Products values
INSERT INTO Products VALUES
                         (1, 'Wireless Mouse', 'Electronics', 25.99, 150),
                         (2, 'Keyboard', 'Electronics', 45.50, 120),
                         (3, 'Gaming Headset', 'Electronics', 79.99, 80),
                         (4, 'Office Chair', 'Furniture', 199.00, 40),
                         (5, 'Desk Lamp', 'Home', 39.90, 60),
                         (6, 'Notebook', 'Stationery', 5.50, 300),
                         (7, 'Pen Set', 'Stationery', 8.99, 250),
                         (8, 'USB-C Cable', 'Electronics', 12.49, 200);

# Employees values
INSERT INTO Employees VALUES
                          (1, 'Kateryna', 'Hrytsenko', 'Sales Manager', 'Kyiv'),
                          (2, 'Oleksandr', 'Lysenko', 'Support Agent', 'Lviv'),
                          (3, 'Natalia', 'Mazur', 'Warehouse Worker', 'Odesa'),
                          (4, 'Bohdan', 'Koval', 'Delivery Driver', 'Kyiv'),
                          (5, 'Mariia', 'Kucherenko', 'HR Specialist', 'Dnipro'),
                          (6, 'Roman', 'Sydorenko', 'Sales Assistant', 'Lviv'),
                          (7, 'Diana', 'Yaremchuk', 'Inventory Manager', 'Kyiv'),
                          (8, 'Petro', 'Levchuk', 'Logistics Coordinator', 'Odesa');

# Orders values
INSERT INTO Orders VALUES
                       (1, 1, 1, '2025-09-10', 120.49),
                       (2, 2, 2, '2025-09-12', 350.00),
                       (3, 3, 4, '2025-09-15', 199.00),
                       (4, 4, 3, '2025-09-17', 65.49),
                       (5, 5, 6, '2025-09-20', 89.90),
                       (6, 6, 7, '2025-09-21', 249.00),
                       (7, 7, 5, '2025-09-23', 45.50),
                       (8, 8, 1, '2025-09-25', 99.99);

# OrderDetails values
INSERT INTO OrderDetails VALUES
                             (1, 1, 1, 2, 51.98),
                             (2, 1, 8, 3, 37.47),
                             (3, 2, 4, 1, 199.00),
                             (4, 2, 3, 2, 159.98),
                             (5, 3, 5, 1, 39.90),
                             (6, 4, 6, 10, 55.00),
                             (7, 5, 7, 10, 89.90),
                             (8, 6, 2, 5, 227.50);