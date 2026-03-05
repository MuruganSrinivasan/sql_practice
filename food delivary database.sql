create database food;
use food
CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    password VARCHAR(255),
    address TEXT,
    created_at TIMESTAMP
);
CREATE TABLE Restaurants (
    restaurant_id INT PRIMARY KEY,
    restaurant_name VARCHAR(150),
    owner_name VARCHAR(100),
    phone VARCHAR(15),
    address TEXT,
    rating DECIMAL(2,1),
    created_at TIMESTAMP
);
CREATE TABLE Menu_Categories (
    category_id INT PRIMARY KEY,
    restaurant_id INT,
    category_name VARCHAR(100),
    FOREIGN KEY (restaurant_id) REFERENCES Restaurants(restaurant_id)
);
CREATE TABLE Food_Items (
    food_id INT PRIMARY KEY,
    restaurant_id INT,
    category_id INT,
    food_name VARCHAR(150),
    price DECIMAL(10,2),
    availability BOOLEAN,
    FOREIGN KEY (restaurant_id) REFERENCES Restaurants(restaurant_id),
    FOREIGN KEY (category_id) REFERENCES Menu_Categories(category_id)
);
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    restaurant_id INT,
    order_date TIMESTAMP,
    order_status VARCHAR(50),
    total_amount DECIMAL(10,2),
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (restaurant_id) REFERENCES Restaurants(restaurant_id)
);
CREATE TABLE Order_Items (
order_item_id INT PRIMARY KEY,
order_id INT,
food_id INT,
quantity INT,
price DECIMAL(10,2)
);
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    order_id INT,
    payment_method VARCHAR(50),
    payment_status VARCHAR(50),
    amount DECIMAL(10,2),
    payment_date TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);
CREATE TABLE Delivery_Agents (
    agent_id INT PRIMARY KEY,
    name VARCHAR(100),
    phone VARCHAR(15),
    vehicle_number VARCHAR(50),
    status VARCHAR(50)
);
CREATE TABLE Deliveries (
    delivery_id INT PRIMARY KEY,
    order_id INT,
    agent_id INT,
    pickup_time TIMESTAMP,
    delivery_time TIMESTAMP,
    delivery_status VARCHAR(50),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (agent_id) REFERENCES Delivery_Agents(agent_id)
);
CREATE TABLE Reviews (
    review_id INT PRIMARY KEY,
    user_id INT,
    restaurant_id INT,
    rating INT,
    comment TEXT,
    review_date TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (restaurant_id) REFERENCES Restaurants(restaurant_id)
);
CREATE TABLE Coupons (
    coupon_id INT PRIMARY KEY,
    coupon_code VARCHAR(50),
    discount_percentage DECIMAL(5,2),
    expiry_date DATE
);
CREATE TABLE Order_Coupons (
    order_coupon_id INT PRIMARY KEY,
    order_id INT,
    coupon_id INT,
    discount_amount DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (coupon_id) REFERENCES Coupons(coupon_id)
);
CREATE TABLE Restaurant_Timings (
    timing_id INT PRIMARY KEY,
    restaurant_id INT,
    open_time TIME,
    close_time TIME,
    day_of_week VARCHAR(20),
    FOREIGN KEY (restaurant_id) REFERENCES Restaurants(restaurant_id)
);
CREATE TABLE Cart (
    cart_id INT PRIMARY KEY,
    user_id INT,
    created_at TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);
CREATE TABLE Cart_Items (
    cart_item_id INT PRIMARY KEY,
    cart_id INT,
    food_id INT,
    quantity INT,
    FOREIGN KEY (cart_id) REFERENCES Cart(cart_id),
    FOREIGN KEY (food_id) REFERENCES Food_Items(food_id)
);
INSERT INTO Users VALUES
(1,'Ajith','ajith@gmail.com','9876500001','pass1','Chennai','2026-01-01'),
(2,'Kumar','kumar@gmail.com','9876500002','pass2','Madurai','2026-01-02'),
(3,'Ravi','ravi@gmail.com','9876500003','pass3','Trichy','2026-01-03'),
(4,'Arun','arun@gmail.com','9876500004','pass4','Salem','2026-01-04'),
(5,'Vijay','vijay@gmail.com','9876500005','pass5','Coimbatore','2026-01-05'),
(6,'Siva','siva@gmail.com','9876500006','pass6','Chennai','2026-01-06'),
(7,'Mani','mani@gmail.com','9876500007','pass7','Erode','2026-01-07'),
(8,'Karthik','karthik@gmail.com','9876500008','pass8','Vellore','2026-01-08'),
(9,'Raj','raj@gmail.com','9876500009','pass9','Madurai','2026-01-09'),
(10,'Hari','hari@gmail.com','9876500010','pass10','Chennai','2026-01-10'),
(11,'Prakash','prakash@gmail.com','9876500011','pass11','Salem','2026-01-11'),
(12,'Deepak','deepak@gmail.com','9876500012','pass12','Trichy','2026-01-12'),
(13,'Anand','anand@gmail.com','9876500013','pass13','Chennai','2026-01-13'),
(14,'Vimal','vimal@gmail.com','9876500014','pass14','Coimbatore','2026-01-14'),
(15,'Naveen','naveen@gmail.com','9876500015','pass15','Madurai','2026-01-15'),
(16,'Saravanan','saravanan@gmail.com','9876500016','pass16','Erode','2026-01-16'),
(17,'Bala','bala@gmail.com','9876500017','pass17','Salem','2026-01-17'),
(18,'Ashok','ashok@gmail.com','9876500018','pass18','Chennai','2026-01-18'),
(19,'Ajay','ajay@gmail.com','9876500019','pass19','Trichy','2026-01-19'),
(20,'Ramesh','ramesh@gmail.com','9876500020','pass20','Madurai','2026-01-20'),
(21,'Sathish','sathish@gmail.com','9876500021','pass21','Chennai','2026-01-21'),
(22,'Vinoth','vinoth@gmail.com','9876500022','pass22','Salem','2026-01-22'),
(23,'Praveen','praveen@gmail.com','9876500023','pass23','Erode','2026-01-23'),
(24,'Madhan','madhan@gmail.com','9876500024','pass24','Coimbatore','2026-01-24'),
(25,'Gokul','gokul@gmail.com','9876500025','pass25','Chennai','2026-01-25'),
(26,'Senthil','senthil@gmail.com','9876500026','pass26','Vellore','2026-01-26'),
(27,'Kishore','kishore@gmail.com','9876500027','pass27','Madurai','2026-01-27'),
(28,'Dinesh','dinesh@gmail.com','9876500028','pass28','Trichy','2026-01-28'),
(29,'Rahul','rahul@gmail.com','9876500029','pass29','Chennai','2026-01-29'),
(30,'Manoj','manoj@gmail.com','9876500030','pass30','Salem','2026-01-30');
INSERT INTO Restaurants VALUES
(1,'Spicy Hub','Ramesh','9000000001','Chennai',4.3,'2026-01-01'),
(2,'Food Palace','Arun','9000000002','Madurai',4.1,'2026-01-02'),
(3,'Taste Corner','Vijay','9000000003','Trichy',4.4,'2026-01-03'),
(4,'Biryani House','Kumar','9000000004','Chennai',4.5,'2026-01-04'),
(5,'South Meals','Ravi','9000000005','Salem',4.2,'2026-01-05'),
(6,'Tasty Treat','Siva','9000000006','Erode',4.3,'2026-01-06'),
(7,'Hot Kitchen','Mani','9000000007','Vellore',4.0,'2026-01-07'),
(8,'Chennai Dine','Ajay','9000000008','Chennai',4.2,'2026-01-08'),
(9,'Food King','Raj','9000000009','Madurai',4.1,'2026-01-09'),
(10,'Meal Express','Hari','9000000010','Trichy',4.3,'2026-01-10'),
(11,'City Bites','Karthik','9000000011','Chennai',4.0,'2026-01-11'),
(12,'Royal Dine','Deepak','9000000012','Salem',4.4,'2026-01-12'),
(13,'Spice Garden','Anand','9000000013','Erode',4.3,'2026-01-13'),
(14,'Food Planet','Vimal','9000000014','Coimbatore',4.5,'2026-01-14'),
(15,'Lunch Box','Prakash','9000000015','Chennai',4.2,'2026-01-15'),
(16,'Dinner Spot','Dinesh','9000000016','Madurai',4.1,'2026-01-16'),
(17,'Veg Delight','Bala','9000000017','Trichy',4.3,'2026-01-17'),
(18,'Grill House','Saravanan','9000000018','Chennai',4.4,'2026-01-18'),
(19,'Cafe Treat','Ashok','9000000019','Salem',4.2,'2026-01-19'),
(20,'Snack Hub','Senthil','9000000020','Erode',4.0,'2026-01-20'),
(21,'Food Zone','Gokul','9000000021','Vellore',4.1,'2026-01-21'),
(22,'Taste Spot','Ajith','9000000022','Chennai',4.3,'2026-01-22'),
(23,'Biryani King','Ramesh','9000000023','Madurai',4.5,'2026-01-23'),
(24,'Kitchen Hub','Arun','9000000024','Trichy',4.2,'2026-01-24'),
(25,'City Meals','Vijay','9000000025','Chennai',4.3,'2026-01-25'),
(26,'Food Street','Kumar','9000000026','Salem',4.2,'2026-01-26'),
(27,'Veg Meals','Ravi','9000000027','Erode',4.0,'2026-01-27'),
(28,'Spicy Bowl','Siva','9000000028','Vellore',4.4,'2026-01-28'),
(29,'Meal Corner','Mani','9000000029','Chennai',4.1,'2026-01-29'),
(30,'Taste King','Ajay','9000000030','Madurai',4.3,'2026-01-30');
INSERT INTO Menu_Categories VALUES
(1,1,'Biryani'),
(2,2,'Rice'),
(3,3,'Chinese'),
(4,4,'North Indian'),
(5,5,'South Indian'),
(6,6,'Snacks'),
(7,7,'Fast Food'),
(8,8,'Pizza'),
(9,9,'Breakfast'),
(10,10,'Lunch'),
(11,11,'Soup'),
(12,12,'Sandwich'),
(13,13,'Pasta'),
(14,14,'Dessert'),
(15,15,'Salads'),
(16,16,'Grill'),
(17,17,'Veg Special'),
(18,18,'BBQ'),
(19,19,'Cafe'),
(20,20,'Snacks'),
(21,21,'Dinner'),
(22,22,'Biryani'),
(23,23,'Rice'),
(24,24,'Chinese'),
(25,25,'North Indian'),
(26,26,'South Indian'),
(27,27,'Snacks'),
(28,28,'Fast Food'),
(29,29,'Pizza'),
(30,30,'Dessert');
INSERT INTO Food_Items (food_id, restaurant_id, category_id, food_name, price, availability) VALUES
(1,1,1,'Chicken Biryani',180.00,TRUE),
(2,1,1,'Mutton Biryani',220.00,TRUE),
(3,2,2,'Veg Fried Rice',120.00,TRUE),
(4,2,2,'Chicken Fried Rice',150.00,TRUE),
(5,3,3,'Veg Noodles',110.00,TRUE),
(6,3,3,'Chicken Noodles',140.00,TRUE),
(7,4,4,'Paneer Butter Masala',160.00,TRUE),
(8,4,4,'Butter Chicken',200.00,TRUE),
(9,5,5,'South Indian Meals',100.00,TRUE),
(10,5,5,'Mini Meals',80.00,TRUE),
(11,6,6,'Chicken Roll',90.00,TRUE),
(12,6,6,'Egg Roll',70.00,TRUE),
(13,7,7,'Veg Burger',85.00,TRUE),
(14,7,7,'Chicken Burger',110.00,TRUE),
(15,8,8,'Veg Pizza',150.00,TRUE),
(16,8,8,'Chicken Pizza',180.00,TRUE),
(17,9,9,'Plain Dosa',40.00,TRUE),
(18,9,9,'Masala Dosa',60.00,TRUE),
(19,10,9,'Idli',30.00,TRUE),
(20,10,9,'Poori',50.00,TRUE),
(21,11,11,'Veg Soup',70.00,TRUE),
(22,11,11,'Chicken Soup',90.00,TRUE),
(23,12,12,'Veg Sandwich',80.00,TRUE),
(24,12,12,'Chicken Sandwich',100.00,TRUE),
(25,13,13,'Veg Pasta',120.00,TRUE),
(26,13,13,'Chicken Pasta',150.00,TRUE),
(27,14,14,'Vanilla Ice Cream',60.00,TRUE),
(28,14,14,'Chocolate Ice Cream',70.00,TRUE),
(29,15,15,'Veg Salad',75.00,TRUE),
(30,15,15,'Fruit Salad',85.00,TRUE);
INSERT INTO Orders (order_id, user_id, restaurant_id, order_date, order_status, total_amount) VALUES
(1,1,1,'2026-02-01','Delivered',360.00),
(2,2,2,'2026-02-02','Pending',120.00),
(3,3,3,'2026-02-03','Delivered',220.00),
(4,4,4,'2026-02-04','Cancelled',160.00),
(5,5,5,'2026-02-05','Delivered',180.00),
(6,6,6,'2026-02-06','Delivered',90.00),
(7,7,7,'2026-02-07','Pending',85.00),
(8,8,8,'2026-02-08','Delivered',150.00),
(9,9,9,'2026-02-09','Delivered',60.00),
(10,10,10,'2026-02-10','Delivered',50.00),
(11,11,11,'2026-02-11','Pending',90.00),
(12,12,12,'2026-02-12','Delivered',80.00),
(13,13,13,'2026-02-13','Delivered',120.00),
(14,14,14,'2026-02-14','Delivered',70.00),
(15,15,15,'2026-02-15','Cancelled',75.00),
(16,16,16,'2026-02-16','Delivered',200.00),
(17,17,17,'2026-02-17','Pending',130.00),
(18,18,18,'2026-02-18','Delivered',210.00),
(19,19,19,'2026-02-19','Delivered',95.00),
(20,20,20,'2026-02-20','Cancelled',150.00),
(21,21,21,'2026-02-21','Delivered',180.00),
(22,22,22,'2026-02-22','Pending',140.00),
(23,23,23,'2026-02-23','Delivered',170.00),
(24,24,24,'2026-02-24','Delivered',220.00),
(25,25,25,'2026-02-25','Delivered',160.00),
(26,26,26,'2026-02-26','Pending',110.00),
(27,27,27,'2026-02-27','Delivered',145.00),
(28,28,28,'2026-02-28','Delivered',190.00),
(29,29,29,'2026-03-01','Cancelled',100.00),
(30,30,30,'2026-03-02','Delivered',250.00);
INSERT INTO Order_Items (order_item_id, order_id, food_id, quantity, price) VALUES
(1,1,1,2,360.00),
(2,2,3,1,120.00),
(3,3,2,1,220.00),
(4,4,5,1,160.00),
(5,5,1,1,180.00),
(6,6,11,1,90.00),
(7,7,13,1,85.00),
(8,8,15,1,150.00),
(9,9,18,1,60.00),
(10,10,20,1,50.00),
(11,11,22,1,90.00),
(12,12,23,1,80.00),
(13,13,25,1,120.00),
(14,14,28,1,70.00),
(15,15,29,1,75.00),
(16,16,8,1,200.00),
(17,17,7,1,130.00),
(18,18,4,2,210.00),
(19,19,12,1,95.00),
(20,20,14,1,150.00),
(21,21,6,2,180.00),
(22,22,9,1,140.00),
(23,23,10,2,170.00),
(24,24,16,1,220.00),
(25,25,17,2,160.00),
(26,26,19,1,110.00),
(27,27,21,1,145.00),
(28,28,24,2,190.00),
(29,29,26,1,100.00),
(30,30,27,2,250.00);
INSERT INTO Payments (payment_id, order_id, payment_method, payment_status, amount, payment_date) VALUES
(1,1,'UPI','Success',360.00,'2026-02-01'),
(2,2,'Card','Pending',120.00,'2026-02-02'),
(3,3,'Cash','Success',220.00,'2026-02-03'),
(4,4,'UPI','Failed',160.00,'2026-02-04'),
(5,5,'Cash','Success',180.00,'2026-02-05'),
(6,6,'Card','Success',90.00,'2026-02-06'),
(7,7,'UPI','Pending',85.00,'2026-02-07'),
(8,8,'Card','Success',150.00,'2026-02-08'),
(9,9,'Cash','Success',60.00,'2026-02-09'),
(10,10,'UPI','Success',50.00,'2026-02-10'),
(11,11,'Card','Pending',90.00,'2026-02-11'),
(12,12,'UPI','Success',80.00,'2026-02-12'),
(13,13,'Cash','Success',120.00,'2026-02-13'),
(14,14,'Card','Success',70.00,'2026-02-14'),
(15,15,'UPI','Failed',75.00,'2026-02-15'),
(16,16,'Cash','Success',200.00,'2026-02-16'),
(17,17,'Card','Pending',130.00,'2026-02-17'),
(18,18,'UPI','Success',210.00,'2026-02-18'),
(19,19,'Cash','Success',95.00,'2026-02-19'),
(20,20,'Card','Failed',150.00,'2026-02-20'),
(21,21,'UPI','Success',180.00,'2026-02-21'),
(22,22,'Cash','Pending',140.00,'2026-02-22'),
(23,23,'Card','Success',170.00,'2026-02-23'),
(24,24,'UPI','Success',220.00,'2026-02-24'),
(25,25,'Cash','Success',160.00,'2026-02-25'),
(26,26,'Card','Pending',110.00,'2026-02-26'),
(27,27,'UPI','Success',145.00,'2026-02-27'),
(28,28,'Cash','Success',190.00,'2026-02-28'),
(29,29,'Card','Failed',100.00,'2026-03-01'),
(30,30,'UPI','Success',250.00,'2026-03-02');
INSERT INTO Delivery_Agents (agent_id, name, phone, vehicle_number, status) VALUES
(1,'Arun Kumar','9876543210','TN01AB1234','Available'),
(2,'Vijay Kumar','9876543211','TN02BC2345','Busy'),
(3,'Suresh Babu','9876543212','TN03CD3456','Available'),
(4,'Ramesh','9876543213','TN04DE4567','Offline'),
(5,'Karthik','9876543214','TN05EF5678','Busy'),
(6,'Prakash','9876543215','TN06FG6789','Available'),
(7,'Manoj','9876543216','TN07GH7890','Busy'),
(8,'Dinesh','9876543217','TN08HI8901','Available'),
(9,'Rajesh','9876543218','TN09IJ9012','Offline'),
(10,'Saravanan','9876543219','TN10JK0123','Available'),
(11,'Balaji','9876543220','TN11KL1234','Busy'),
(12,'Kumar','9876543221','TN12LM2345','Available'),
(13,'Hari','9876543222','TN13MN3456','Busy'),
(14,'Lokesh','9876543223','TN14NO4567','Available'),
(15,'Vinod','9876543224','TN15OP5678','Offline'),
(16,'Ajith','9876543225','TN16PQ6789','Available'),
(17,'Mohan','9876543226','TN17QR7890','Busy'),
(18,'Ravi','9876543227','TN18RS8901','Available'),
(19,'Senthil','9876543228','TN19ST9012','Busy'),
(20,'Gokul','9876543229','TN20TU0123','Available'),
(21,'Naveen','9876543230','TN21UV1234','Offline'),
(22,'Aravind','9876543231','TN22VW2345','Available'),
(23,'Kishore','9876543232','TN23WX3456','Busy'),
(24,'Sathish','9876543233','TN24XY4567','Available'),
(25,'Deepak','9876543234','TN25YZ5678','Busy'),
(26,'Praveen','9876543235','TN26AA6789','Available'),
(27,'Sanjay','9876543236','TN27BB7890','Offline'),
(28,'Mahesh','9876543237','TN28CC8901','Available'),
(29,'Rohit','9876543238','TN29DD9012','Busy'),
(30,'Kiran','9876543239','TN30EE0123','Available');
INSERT INTO Deliveries (delivery_id, order_id, agent_id, pickup_time, delivery_time, delivery_status) VALUES
(1,1,1,'2026-02-01 10:00:00','2026-02-01 10:30:00','Delivered'),
(2,2,2,'2026-02-02 11:00:00','2026-02-02 11:40:00','Pending'),
(3,3,3,'2026-02-03 12:00:00','2026-02-03 12:35:00','Delivered'),
(4,4,4,'2026-02-04 13:00:00','2026-02-04 13:25:00','Cancelled'),
(5,5,5,'2026-02-05 14:00:00','2026-02-05 14:30:00','Delivered'),
(6,6,6,'2026-02-06 15:00:00','2026-02-06 15:20:00','Delivered'),
(7,7,7,'2026-02-07 16:00:00','2026-02-07 16:45:00','Pending'),
(8,8,8,'2026-02-08 17:00:00','2026-02-08 17:30:00','Delivered'),
(9,9,9,'2026-02-09 18:00:00','2026-02-09 18:20:00','Delivered'),
(10,10,10,'2026-02-10 19:00:00','2026-02-10 19:25:00','Delivered'),
(11,11,11,'2026-02-11 20:00:00','2026-02-11 20:40:00','Pending'),
(12,12,12,'2026-02-12 21:00:00','2026-02-12 21:25:00','Delivered'),
(13,13,13,'2026-02-13 10:30:00','2026-02-13 11:00:00','Delivered'),
(14,14,14,'2026-02-14 11:30:00','2026-02-14 12:00:00','Delivered'),
(15,15,15,'2026-02-15 12:30:00','2026-02-15 12:50:00','Cancelled'),
(16,16,16,'2026-02-16 13:30:00','2026-02-16 14:00:00','Delivered'),
(17,17,17,'2026-02-17 14:30:00','2026-02-17 15:10:00','Pending'),
(18,18,18,'2026-02-18 15:30:00','2026-02-18 16:05:00','Delivered'),
(19,19,19,'2026-02-19 16:30:00','2026-02-19 17:00:00','Delivered'),
(20,20,20,'2026-02-20 17:30:00','2026-02-20 18:00:00','Cancelled'),
(21,21,21,'2026-02-21 18:30:00','2026-02-21 19:05:00','Delivered'),
(22,22,22,'2026-02-22 19:30:00','2026-02-22 20:10:00','Pending'),
(23,23,23,'2026-02-23 20:30:00','2026-02-23 21:00:00','Delivered'),
(24,24,24,'2026-02-24 10:15:00','2026-02-24 10:45:00','Delivered'),
(25,25,25,'2026-02-25 11:15:00','2026-02-25 11:50:00','Delivered'),
(26,26,26,'2026-02-26 12:15:00','2026-02-26 12:45:00','Pending'),
(27,27,27,'2026-02-27 13:15:00','2026-02-27 13:40:00','Delivered'),
(28,28,28,'2026-02-28 14:15:00','2026-02-28 14:50:00','Delivered'),
(29,29,29,'2026-03-01 15:15:00','2026-03-01 15:40:00','Cancelled'),
(30,30,30,'2026-03-02 16:15:00','2026-03-02 16:45:00','Delivered');
INSERT INTO Reviews (review_id, user_id, restaurant_id, rating, comment, review_date) VALUES
(1,1,1,5,'Excellent food and fast delivery','2026-02-01'),
(2,2,2,4,'Good taste and quality','2026-02-02'),
(3,3,3,3,'Average service','2026-02-03'),
(4,4,4,5,'Very delicious meals','2026-02-04'),
(5,5,5,4,'Nice ambience and tasty food','2026-02-05'),
(6,6,6,2,'Food was cold','2026-02-06'),
(7,7,7,5,'Best restaurant experience','2026-02-07'),
(8,8,8,4,'Good packaging and taste','2026-02-08'),
(9,9,9,3,'Okay but delivery was slow','2026-02-09'),
(10,10,10,5,'Highly recommended','2026-02-10'),
(11,11,11,4,'Fresh and tasty food','2026-02-11'),
(12,12,12,3,'Average quality','2026-02-12'),
(13,13,13,5,'Amazing dishes','2026-02-13'),
(14,14,14,4,'Good service','2026-02-14'),
(15,15,15,2,'Late delivery','2026-02-15'),
(16,16,16,5,'Loved the food','2026-02-16'),
(17,17,17,4,'Very good taste','2026-02-17'),
(18,18,18,3,'Normal experience','2026-02-18'),
(19,19,19,5,'Fantastic quality','2026-02-19'),
(20,20,20,2,'Food was not fresh','2026-02-20'),
(21,21,21,4,'Nice flavors','2026-02-21'),
(22,22,22,3,'Delivery took long time','2026-02-22'),
(23,23,23,5,'Super tasty','2026-02-23'),
(24,24,24,4,'Great food','2026-02-24'),
(25,25,25,5,'Loved it','2026-02-25'),
(26,26,26,3,'Okay experience','2026-02-26'),
(27,27,27,4,'Good service and taste','2026-02-27'),
(28,28,28,5,'Perfect food quality','2026-02-28'),
(29,29,29,2,'Not satisfied','2026-03-01'),
(30,30,30,5,'Excellent restaurant','2026-03-02');
INSERT INTO Coupons (coupon_id, coupon_code, discount_percentage, expiry_date) VALUES
(1,'WELCOME10',10,'2026-12-31'),
(2,'FOOD20',20,'2026-11-30'),
(3,'MEAL15',15,'2026-10-31'),
(4,'SNACK5',5,'2026-09-30'),
(5,'LUNCH25',25,'2026-12-15'),
(6,'DINNER30',30,'2026-12-31'),
(7,'CHEF10',10,'2026-11-15'),
(8,'TASTY20',20,'2026-10-20'),
(9,'YUMMY15',15,'2026-09-25'),
(10,'HUNGRY5',5,'2026-08-31'),
(11,'FOODIE10',10,'2026-12-05'),
(12,'MEAL30',30,'2026-12-20'),
(13,'FAST20',20,'2026-11-10'),
(14,'SNACK15',15,'2026-09-18'),
(15,'DELIGHT10',10,'2026-12-28'),
(16,'HEALTHY20',20,'2026-10-25'),
(17,'SPICY15',15,'2026-11-30'),
(18,'CRUNCHY5',5,'2026-09-15'),
(19,'HUNGER15',15,'2026-12-10'),
(20,'CHEF20',20,'2026-11-28'),
(21,'TASTE10',10,'2026-12-05'),
(22,'MEAL5',5,'2026-09-30'),
(23,'FOODLOVE25',25,'2026-12-15'),
(24,'YUM20',20,'2026-10-31'),
(25,'SNACKLOVER15',15,'2026-09-25'),
(26,'BITE10',10,'2026-12-20'),
(27,'CRAVE5',5,'2026-11-10'),
(28,'FAVMEAL30',30,'2026-12-31'),
(29,'CHEFLUV15',15,'2026-10-28'),
(30,'TASTEHUB20',20,'2026-12-31');
INSERT INTO Order_Coupons (order_coupon_id, order_id, coupon_id, discount_amount) VALUES
(1,1,1,36.00),
(2,2,2,24.00),
(3,3,3,33.00),
(4,4,4,8.00),
(5,5,5,45.00),
(6,6,6,27.00),
(7,7,7,8.50),
(8,8,8,30.00),
(9,9,9,9.00),
(10,10,10,2.50),
(11,11,11,9.00),
(12,12,12,24.00),
(13,13,13,34.00),
(14,14,14,10.50),
(15,15,15,7.50),
(16,16,16,40.00),
(17,17,17,19.50),
(18,18,18,42.00),
(19,19,19,14.25),
(20,20,20,30.00),
(21,21,21,18.00),
(22,22,22,28.00),
(23,23,23,42.50),
(24,24,24,44.00),
(25,25,25,40.00),
(26,26,26,5.50),
(27,27,27,21.75),
(28,28,28,38.00),
(29,29,29,15.00),
(30,30,30,50.00);
INSERT INTO Restaurant_Timings (timing_id, restaurant_id, open_time, close_time, day_of_week) VALUES
(1,1,'09:00:00','22:00:00','Monday'),
(2,1,'09:00:00','22:00:00','Tuesday'),
(3,1,'09:00:00','22:00:00','Wednesday'),
(4,2,'10:00:00','23:00:00','Thursday'),
(5,2,'10:00:00','23:00:00','Friday'),
(6,2,'10:00:00','23:00:00','Saturday'),
(7,3,'08:00:00','21:00:00','Sunday'),
(8,3,'08:00:00','21:00:00','Monday'),
(9,3,'08:00:00','21:00:00','Tuesday'),
(10,4,'11:00:00','23:00:00','Wednesday'),
(11,4,'11:00:00','23:00:00','Thursday'),
(12,4,'11:00:00','23:00:00','Friday'),
(13,5,'09:30:00','22:30:00','Saturday'),
(14,5,'09:30:00','22:30:00','Sunday'),
(15,5,'09:30:00','22:30:00','Monday'),
(16,6,'10:00:00','21:00:00','Tuesday'),
(17,6,'10:00:00','21:00:00','Wednesday'),
(18,6,'10:00:00','21:00:00','Thursday'),
(19,7,'08:30:00','22:00:00','Friday'),
(20,7,'08:30:00','22:00:00','Saturday'),
(21,7,'08:30:00','22:00:00','Sunday'),
(22,8,'09:00:00','23:00:00','Monday'),
(23,8,'09:00:00','23:00:00','Tuesday'),
(24,8,'09:00:00','23:00:00','Wednesday'),
(25,9,'10:00:00','22:00:00','Thursday'),
(26,9,'10:00:00','22:00:00','Friday'),
(27,9,'10:00:00','22:00:00','Saturday'),
(28,10,'08:00:00','21:00:00','Sunday'),
(29,10,'08:00:00','21:00:00','Monday'),
(30,10,'08:00:00','21:00:00','Tuesday');
INSERT INTO Cart (cart_id, user_id, created_at) VALUES
(1,1,'2026-02-01'),
(2,2,'2026-02-02'),
(3,3,'2026-02-03'),
(4,4,'2026-02-04'),
(5,5,'2026-02-05'),
(6,6,'2026-02-06'),
(7,7,'2026-02-07'),
(8,8,'2026-02-08'),
(9,9,'2026-02-09'),
(10,10,'2026-02-10'),
(11,11,'2026-02-11'),
(12,12,'2026-02-12'),
(13,13,'2026-02-13'),
(14,14,'2026-02-14'),
(15,15,'2026-02-15'),
(16,16,'2026-02-16'),
(17,17,'2026-02-17'),
(18,18,'2026-02-18'),
(19,19,'2026-02-19'),
(20,20,'2026-02-20'),
(21,21,'2026-02-21'),
(22,22,'2026-02-22'),
(23,23,'2026-02-23'),
(24,24,'2026-02-24'),
(25,25,'2026-02-25'),
(26,26,'2026-02-26'),
(27,27,'2026-02-27'),
(28,28,'2026-02-28'),
(29,29,'2026-03-01'),
(30,30,'2026-03-02');
INSERT INTO Cart_Items (cart_item_id, cart_id, food_id, quantity) VALUES
(1,1,1,2),
(2,2,2,1),
(3,3,3,1),
(4,4,4,2),
(5,5,5,1),
(6,6,6,1),
(7,7,7,2),
(8,8,8,1),
(9,9,9,1),
(10,10,10,2),
(11,11,11,1),
(12,12,12,1),
(13,13,13,2),
(14,14,14,1),
(15,15,15,1),
(16,16,16,2),
(17,17,17,1),
(18,18,18,1),
(19,19,19,2),
(20,20,20,1),
(21,21,21,1),
(22,22,22,2),
(23,23,23,1),
(24,24,24,1),
(25,25,25,2),
(26,26,26,1),
(27,27,27,1),
(28,28,28,2),
(29,29,29,1),
(30,30,30,1);
-- 1 Total orders placed by each user
SELECT user_id, COUNT(order_id) AS total_orders
FROM Orders
GROUP BY user_id;
-- 2. Users who never placed an order
SELECT user_id
FROM Users
WHERE user_id NOT IN (SELECT user_id FROM Orders);
-- 3. Average order value per user
SELECT user_id, AVG(total_amount) AS avg_order_value
FROM Orders
GROUP BY user_id;
-- 4. Users with pending or cancelled orders
SELECT DISTINCT user_id
FROM Orders
WHERE order_status IN ('Pending','Cancelled');
-- 5. Top 5 users by total spending
SELECT user_id, SUM(total_amount) AS total_spent
FROM Orders
GROUP BY user_id
ORDER BY total_spent DESC
LIMIT 5;
-- 6. Users who used coupons the most
SELECT o.user_id, COUNT(oc.coupon_id) AS coupon_usage
FROM Orders o
JOIN Order_Coupons oc ON o.order_id = oc.order_id
GROUP BY o.user_id
ORDER BY coupon_usage DESC;
-- 7. Number of orders per restaurant
SELECT restaurant_id, COUNT(order_id) AS total_orders
FROM Orders
GROUP BY restaurant_id;
-- 8. Restaurants with average rating above 4
SELECT restaurant_id, AVG(rating) AS avg_rating
FROM Reviews
GROUP BY restaurant_id
HAVING AVG(rating) > 4;
-- 9. Restaurants with no reviews
SELECT restaurant_id
FROM Restaurants
WHERE restaurant_id NOT IN
(SELECT restaurant_id FROM Reviews);
-- 10. Restaurants generating highest revenue
SELECT restaurant_id, SUM(total_amount) AS revenue
FROM Orders
GROUP BY restaurant_id
ORDER BY revenue DESC;
-- 11. Restaurants with most coupons used
SELECT o.restaurant_id, COUNT(oc.coupon_id) AS coupon_used
FROM Orders o
JOIN Order_Coupons oc ON o.order_id = oc.order_id
GROUP BY o.restaurant_id
ORDER BY coupon_used DESC;
-- 12. Restaurants open more than 12 hours
SELECT restaurant_id,
TIMEDIFF(close_time, open_time) AS open_duration
FROM Restaurant_Timings
WHERE TIMEDIFF(close_time, open_time) > '12:00:00';
-- 13. Top 5 best-selling food items
SELECT food_id, SUM(quantity) AS total_sold
FROM Order_Items
GROUP BY food_id
ORDER BY total_sold DESC
LIMIT 5;
-- 14. Food items never sold
SELECT food_id
FROM Food_Items
WHERE food_id NOT IN
(SELECT food_id FROM Order_Items);
-- 15. Average price per category
SELECT category_id, AVG(price) AS avg_price
FROM Food_Items
GROUP BY category_id;
-- 16.Categories generating highest revenue
SELECT category_id,
-- 17.Items added to cart but not ordered
SELECT food_id
FROM Cart_Items
WHERE food_id NOT IN
(SELECT food_id FROM Order_Items);
-- 18. Total revenue per payment method
SELECT payment_method,
SUM(amount) AS total_revenue
FROM Payments
WHERE payment_status = 'Success'
GROUP BY payment_method;
-- 19.Orders where discount applied
SELECT order_id, discount_amount
FROM Order_Coupons;
-- 20.Total discount given per coupon
SELECT coupon_id,
SUM(discount_amount) AS total_discount
FROM Order_Coupons
GROUP BY coupon_id;
-- 21.Average order amount per restaurant
SELECT restaurant_id,
AVG(total_amount) AS avg_order_value
FROM Orders
GROUP BY restaurant_id;
-- 22.Top 5 highest order payments
SELECT order_id, amount
FROM Payments
ORDER BY amount DESC
LIMIT 5;
-- 23.Delivery agents with most deliveries
SELECT agent_id,
COUNT(delivery_id) AS total_deliveries
FROM Deliveries
GROUP BY agent_id
ORDER BY total_deliveries DESC;
-- 24.Agents with pending deliveries
SELECT agent_id, delivery_id
FROM Deliveries
WHERE delivery_status = 'Pending';
-- 25.Average delivery time
SELECT AVG(TIMESTAMPDIFF(MINUTE,pickup_time,delivery_time))
AS avg_delivery_time
FROM Deliveries;
-- 26.Deliveries not delivered yet
SELECT delivery_id
FROM Deliveries
WHERE delivery_status <> 'Delivered';
-- 27.Restaurants with slow deliveries
SELECT o.restaurant_id,
AVG(TIMESTAMPDIFF(MINUTE,d.pickup_time,d.delivery_time)) AS avg_delivery_time
FROM Orders o
JOIN Deliveries d
ON o.order_id = d.order_id
GROUP BY o.restaurant_id
ORDER BY avg_delivery_time DESC;
-- 28.Most frequently added cart items 
SELECT food_id, COUNT(cart_item_id) AS cart_count
FROM Cart_Items
GROUP BY food_id
ORDER BY cart_count DESC;
