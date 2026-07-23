USE amazon_sales;

CREATE TABLE amazon_sale_report (
    `index` BIGINT,
    order_id VARCHAR(30),
    `date` VARCHAR(20),
    status VARCHAR(50),
    fulfilment VARCHAR(30),
    sales_channel VARCHAR(30),
    ship_service_level VARCHAR(30),
    style VARCHAR(30),
    sku VARCHAR(50),
    category VARCHAR(30),
    size VARCHAR(10),
    asin VARCHAR(30),
    courier_status VARCHAR(30),
    qty INT,
    currency VARCHAR(10),
    amount DECIMAL(10,2),
    ship_city VARCHAR(100),
    ship_state VARCHAR(100),
    ship_postal_code INT,
    ship_country VARCHAR(20),
    promotion_ids VARCHAR(255),
    b2b VARCHAR(10),
    fulfilled_by VARCHAR(30)
);