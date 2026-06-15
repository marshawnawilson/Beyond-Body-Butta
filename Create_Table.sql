

CREATE TABLE orders (
    order_id        INT PRIMARY KEY,
    order_date      DATE,
    customer_id     VARCHAR(10),
    customer_name   VARCHAR(50),
    customer_email  VARCHAR(50),
    customer_state  VARCHAR(2),
    product_name    VARCHAR(50),
    category        VARCHAR(20),
    quantity        INT,
    unit_price      DECIMAL(10,2),
    discount_pct    DECIMAL(5,2),
    shipping_method VARCHAR(20),
    order_status    VARCHAR(20),
    return_flag     VARCHAR(1)
  ;  