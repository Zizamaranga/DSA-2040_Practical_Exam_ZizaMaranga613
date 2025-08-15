CREATE TABLE Dim_Product (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT,
    category TEXT,
    brand TEXT,
    unit_price REAL
);

CREATE TABLE Dim_Customer (
    customer_id INTEGER PRIMARY KEY,
    first_name TEXT,
    last_name TEXT,
    gender TEXT,
    age INTEGER,
    location TEXT
);

CREATE TABLE Dim_Time (
    time_id INTEGER PRIMARY KEY,
    date_iso TEXT,
    day INTEGER,
    month INTEGER,
    quarter INTEGER,
    year INTEGER
);

CREATE TABLE Dim_Store (
    store_id INTEGER PRIMARY KEY,
    store_name TEXT,
    location TEXT,
    store_type TEXT
);

CREATE TABLE Fact_Sales (
    sale_id INTEGER PRIMARY KEY,
    product_id INTEGER,
    customer_id INTEGER,
    time_id INTEGER,
    store_id INTEGER,
    quantity_sold INTEGER,
    sales_amount REAL,
    FOREIGN KEY (product_id) REFERENCES Dim_Product(product_id),
    FOREIGN KEY (customer_id) REFERENCES Dim_Customer(customer_id),
    FOREIGN KEY (time_id) REFERENCES Dim_Time(time_id),
    FOREIGN KEY (store_id) REFERENCES Dim_Store(store_id)
);