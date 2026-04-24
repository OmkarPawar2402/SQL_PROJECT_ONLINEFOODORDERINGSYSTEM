create database onlinefoodsys;
use onlinefoodsys;

#Write SQL statements to create all the tables listed in the schema.
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(20),
    RegistrationDate DATE
);

CREATE TABLE Restaurants (
    RestaurantID INT PRIMARY KEY,
    RestaurantName VARCHAR(100),
    Address VARCHAR(200),
    CuisineType VARCHAR(100)
);

CREATE TABLE MenuItems (
    MenuItemID INT PRIMARY KEY,
    RestaurantID INT,
    ItemName VARCHAR(100),
    Price DECIMAL(10,2),
    Description TEXT,
    FOREIGN KEY (RestaurantID) REFERENCES Restaurants(RestaurantID)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    RestaurantID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (RestaurantID) REFERENCES Restaurants(RestaurantID)
);

CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    MenuItemID INT,
    Quantity INT,
    ItemPrice DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (MenuItemID) REFERENCES MenuItems(MenuItemID)
);

CREATE TABLE Reviews (
    ReviewID INT PRIMARY KEY,
    RestaurantID INT,
    CustomerID INT,
    ReviewDate DATE,
    Rating DECIMAL(2,1),
    Comments TEXT,
    FOREIGN KEY (RestaurantID) REFERENCES Restaurants(RestaurantID),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

#Insert at least 10 records into each of the tables to populate the database with sample data.

INSERT INTO Customers VALUES
(1, 'Rohit', 'Sharma', 'rohitsharma45@gmail.com', '9857648213', '2024-01-10'),
(2, 'Virat', 'kohli', 'viratk18@gmail.com', '9784652873', '2024-02-12'),
(3, 'Tilak', 'Verma', 'tilak72@gmail.com', '8979564813', '2024-03-15'),
(4, 'Surya', 'Kumar', 'sky63@gmail.com', '8958764123', '2024-04-20'),
(5, 'Hardik', 'Pandya', 'Hardik33@gmail.com', '8795684321', '2024-05-25'),
(6, 'Naman', 'Dhir', 'naman22@gmail.com', '8586749348', '2024-06-30'),
(7, 'Deepak', 'Chahar', 'deepak11@gmail.com', '9158674328', '2024-07-05'),
(8, 'Santner', 'Mitchell', 'mitch72@gmail.com', '8544662793', '2024-08-10'),
(9, 'Trent', 'Boult', 'Footballer01@gmail.com', '8989562345', '2024-09-15'),
(10, 'Jasprit', 'Bumrah', 'goat01@gmail.com', '8658794213', '2024-10-20');

INSERT INTO Restaurants VALUES
(1, 'Bella Italia', 'New York, USA', 'Italian'),
(2, 'Sushi World', 'Tokyo, Japan', 'Japanese'),
(3, 'Taco Fiesta', 'Mexico City, Mexico', 'Mexican'),
(4, 'Curry Palace', 'Delhi, India', 'Indian'),
(5, 'Burger Hub', 'Chicago, USA', 'American'),
(6, 'Pasta Corner', 'Rome, Italy', 'Italian'),
(7, 'Dragon Wok', 'Beijing, China', 'Chinese'),
(8, 'Steak House', 'Texas, USA', 'American'),
(9, 'Veg Delight', 'Mumbai, India', 'Vegetarian'),
(10, 'Pizza Planet', 'Paris, France', 'Italian');

INSERT INTO MenuItems VALUES
(1, 1, 'Margherita Pizza', 12.50, 'Classic cheese pizza'),
(2, 1, 'Pasta Alfredo', 18.00, 'Creamy white sauce pasta'),
(3, 2, 'Sushi Roll', 15.00, 'Fresh salmon sushi'),
(4, 2, 'Ramen Bowl', 20.00, 'Japanese ramen noodles'),
(5, 3, 'Tacos', 10.00, 'Chicken tacos'),
(6, 3, 'Nachos', 8.50, 'Cheesy nachos'),
(7, 4, 'Butter Chicken', 14.00, 'Creamy chicken curry'),
(8, 4, 'Paneer Tikka', 11.00, 'Grilled cottage cheese'),
(9, 5, 'Cheese Burger', 9.50, 'Beef burger'),
(10, 5, 'Fries', 4.00, 'Crispy fries');

INSERT INTO Orders VALUES
(1, 1, 1, '2024-03-10', 40.00),
(2, 2, 2, '2024-03-12', 55.00),
(3, 3, 3, '2024-03-15', 28.00),
(4, 4, 4, '2024-03-18', 32.00),
(5, 5, 5, '2024-03-20', 45.00),
(6, 6, 6, '2024-03-22', 60.00),
(7, 7, 7, '2024-03-25', 18.00),
(8, 8, 8, '2024-03-28', 75.00),
(9, 9, 9, '2024-03-30', 22.00),
(10, 10, 10, '2024-04-01', 50.00);

INSERT INTO OrderDetails VALUES
(1, 1, 1, 2, 12.50),
(2, 1, 2, 1, 18.00),
(3, 2, 3, 2, 15.00),
(4, 3, 5, 2, 10.00),
(5, 4, 7, 1, 14.00),
(6, 5, 9, 2, 9.50),
(7, 6, 4, 3, 20.00),
(8, 7, 6, 1, 8.50),
(9, 8, 8, 2, 11.00),
(10, 9, 10, 3, 4.00);

INSERT INTO Reviews VALUES
(1, 1, 1, '2024-03-10', 4.5, 'Great food!'),
(2, 1, 2, '2024-03-12', 4.0, 'Nice ambiance'),
(3, 2, 3, '2024-03-15', 5.0, 'Excellent'),
(4, 3, 4, '2024-03-18', 3.5, 'Good'),
(5, 4, 5, '2024-03-20', 4.2, 'Loved it'),
(6, 1, 6, '2024-03-25', 4.8, 'Amazing'),
(7, 6, 7, '2024-03-28', 4.3, 'Nice pasta'),
(8, 7, 8, '2024-03-30', 4.7, 'Delicious'),
(9, 8, 9, '2024-04-01', 3.9, 'Decent'),
(10, 10, 10, '2024-04-05', 4.6, 'Best pizza');

#Write a query to select all menu items where the price is less than $20.
Select * from MenuItems where Price < 20;

#Write a query to select all orders where the total amount is between $30 and $50 and the order date is in 2024.
Select * from Orders where TotalAmount between 30 and 50 and year(OrderDate)= 2024;

#Write a query to select all restaurants where the cuisine type contains 'Italian'.
Select * from Restaurants where CuisineType like '%I______';

#Write a query to select item names and calculate a discounted price if the original price is greater than $15.
select * from MenuItems;
select * from orders value;
select ItemName,Price,
case 
when Price > 15 then Price * 0.90
else "Price"
end "DiscountedPrice"
from MenuItems;

#Write a query to find all customers who have placed orders totaling more than $1000.
select * from Customers where CustomerID=(select CustomerID from Orders group by CustomerID having sum(TotalAmount) > 1000);

#Write a query to get the total number of orders placed at each restaurant.
select RestaurantID, count(*)"TotalOrders" from Orders group by RestaurantID;

#Write a query to get the total amount of orders for each restaurant, including only those with totals greater than $500.
select RestaurantID, sum(TotalAmount)"TotalAmount" from Orders group by RestaurantID having sum(TotalAmount) > 500;

#Write a query to select the top 5 highest-rated restaurants.
select RestaurantID, avg(Rating)"AvgRating" from Reviews group by RestaurantID order by AvgRating desc limit 5;

#Write a query to join orders with customers to get a list of all orders with customer names, order dates, and total amounts.
select b.FirstName,b.LastName,a.orderID,a.orderdate,a.TotalAmount from orders a join customers b on (a.customerID = b.customerID);

#Write a query to get a list of all menu items and any associated order details, including items that might not have been ordered.
select a.menuitemID,a.ItemName,b.orderdetailID,b.quantity,b.itemPrice from menuItems a left outer join orderdetails b on(a.menuitemID = b.menuitemID);

#Write a query to get the total number of menu items available in each restaurant.
select a.restaurantName,count(b.MenuItemID)"TotalMenuItems" from Restaurants a left outer join MenuItems b on(a.RestaurantID = b.RestaurantID) group by a.RestaurantName;

#Write a query to find all restaurants that have a rating of more than 4.0 from at least 3 different customers.
select a.restaurantID, a.restaurantName from Restaurants a join Reviews b on(a.restaurantID = b.restaurantID) where b.rating > 4.0 group by a.restaurantID, a.restaurantname having count(b.customerID) >= 3;

#Write a query to list item names, restaurant names, quantities, and item prices for all ordered items.
select b.ItemName,c.RestaurantName,a.Quantity,a.ItemPrice from OrderDetails a join MenuItems b on(a.MenuItemID = b.MenuItemID) join Restaurants c on(b.RestaurantID = c.RestaurantID);


