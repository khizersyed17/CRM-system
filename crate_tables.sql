-- Customers: companies or individuals we've already done business with
CREATE TABLE Customers (
    customer_id   SERIAL PRIMARY KEY,
    full_name     VARCHAR(100) NOT NULL,
    email         VARCHAR(150) UNIQUE NOT NULL,
    phone         VARCHAR(20),
    company_name  VARCHAR(100),
    country       VARCHAR(50) DEFAULT 'Pakistan',
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Leads: Wo log jo humse pehli baar contact karte hain
CREATE TABLE Leads (
    lead_id       SERIAL PRIMARY KEY,
    full_name     VARCHAR(100) NOT NULL,
    email         VARCHAR(150) UNIQUE NOT NULL,
    phone         VARCHAR(20),
    source        VARCHAR(50), -- kahan se aaya? Facebook? Google?
    status        VARCHAR(20) DEFAULT 'new',
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Contacts: Lead jo thoda aur serious ho gaya
CREATE TABLE Contacts (
    contact_id    SERIAL PRIMARY KEY,
    full_name     VARCHAR(100) NOT NULL,
    email         VARCHAR(150) UNIQUE NOT NULL,
    phone         VARCHAR(20),
    customer_id   INT REFERENCES Customers(customer_id),
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Opportunities: Actual sale ka chance
CREATE TABLE Opportunities (
    opportunity_id  SERIAL PRIMARY KEY,
    title           VARCHAR(200) NOT NULL,
    amount          DECIMAL(10,2),
    stage           VARCHAR(50) DEFAULT 'prospecting',
    customer_id     INT REFERENCES Customers(customer_id),
    contact_id      INT REFERENCES Contacts(contact_id),
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
