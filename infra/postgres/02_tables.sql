CREATE TABLE IF NOT EXISTS crm.accounts (
    account_id VARCHAR(30) PRIMARY KEY,
    account_name VARCHAR(150) NOT NULL,
    tax_id VARCHAR(50),
    segment VARCHAR(30) NOT NULL,
    city VARCHAR(100),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS erp.customers (
    customer_id VARCHAR(30) PRIMARY KEY,
    crm_account_id VARCHAR(30),
    customer_name VARCHAR(150) NOT NULL,
    tax_id VARCHAR(50),
    city VARCHAR(100),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS erp.products (
    product_id VARCHAR(30) PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category VARCHAR(100) NOT NULL,
    list_price NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS erp.sales_orders (
    order_id VARCHAR(30) PRIMARY KEY,
    customer_id VARCHAR(30) NOT NULL
        REFERENCES erp.customers(customer_id),
    product_id VARCHAR(30) NOT NULL
        REFERENCES erp.products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    order_date DATE NOT NULL,
    status VARCHAR(30) NOT NULL,
    delivered_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS sap.customers (
    customer_id VARCHAR(30) PRIMARY KEY,
    erp_customer_id VARCHAR(30),
    legal_name VARCHAR(150) NOT NULL,
    tax_id VARCHAR(50),
    city VARCHAR(100),
    payment_terms_days INTEGER NOT NULL DEFAULT 30,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS sap.invoices (
    invoice_id VARCHAR(30) PRIMARY KEY,
    erp_order_id VARCHAR(30) NOT NULL UNIQUE,
    customer_id VARCHAR(30) NOT NULL
        REFERENCES sap.customers(customer_id),
    amount NUMERIC(12, 2) NOT NULL,
    invoice_date DATE NOT NULL,
    due_date DATE NOT NULL,
    status VARCHAR(30) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS sap.payments (
    payment_id VARCHAR(30) PRIMARY KEY,
    invoice_id VARCHAR(30) NOT NULL
        REFERENCES sap.invoices(invoice_id),
    amount NUMERIC(12, 2) NOT NULL,
    payment_date DATE NOT NULL,
    status VARCHAR(30) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
