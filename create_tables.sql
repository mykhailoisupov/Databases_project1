CREATE DATABASE P10;
USE P10;

# Customers table
CREATE TABLE Customers (
                           customer_id INT PRIMARY KEY,
                           first_name VARCHAR(50),
                           last_name VARCHAR(50),
                           email VARCHAR(100),
                           city VARCHAR(50),
                           country VARCHAR(50)
);

# Products table
CREATE TABLE Products (
                          product_id INT PRIMARY KEY,
                          product_name VARCHAR(100),
                          category VARCHAR(50),
                          price DECIMAL(10,2),
                          stock INT
);

# Employees table
CREATE TABLE Employees (
                           employee_id INT PRIMARY KEY,
                           first_name VARCHAR(50),
                           last_name VARCHAR(50),
                           position VARCHAR(50),
                           city VARCHAR(50)
);

# Orders table
CREATE TABLE Orders (
                        order_id INT PRIMARY KEY,
                        customer_id INT,
                        employee_id INT,
                        order_date DATE,
                        total_amount DECIMAL(10,2),
                        FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
                        FOREIGN KEY (employee_id) REFERENCES Employees(employee_id)
);

# OrderDetails table
CREATE TABLE OrderDetails (
                              order_detail_id INT PRIMARY KEY,
                              order_id INT,
                              product_id INT,
                              quantity INT,
                              subtotal DECIMAL(10,2),
                              FOREIGN KEY (order_id) REFERENCES Orders(order_id),
                              FOREIGN KEY (product_id) REFERENCES Products(product_id)
);
