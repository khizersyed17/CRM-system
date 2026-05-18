INSERT INTO Customers 
    (full_name, email, phone, company_name, country)
VALUES
    ('Ahmed Khan', 'ahmed@gmail.com', '0301-1234567', 
     'Khan Traders', 'Pakistan'),
    ('Sara Ali', 'sara@outlook.com', '0312-9876543', 
     'Ali Enterprises', 'Pakistan'),
    ('Bilal Malik', 'bilal@yahoo.com', '0333-4567890', 
     'Malik & Sons', 'Pakistan');
	 
INSERT INTO Leads
    (full_name, email, phone, source, status)
VALUES
    ('Usman Sheikh', 'usman@gmail.com', '0345-1112222',
     'Facebook', 'new'),
    ('Fatima Noor', 'fatima@gmail.com', '0311-3334444',
     'Google', 'contacted'),
    ('Hamza Raza', 'hamza@yahoo.com', '0322-5556666',
     'Referral', 'new');

INSERT INTO Contacts
    (full_name, email, phone, customer_id)
VALUES
    ('Ahmed Khan', 'ahmed@gmail.com', '0301-1234567', 1),
    ('Sara Ali', 'sara@outlook.com', '0312-9876543', 2),
    ('Bilal Malik', 'bilal@yahoo.com', '0333-4567890', 3);

INSERT INTO Opportunities
    (title, amount, stage, customer_id, contact_id)
VALUES
    ('Khan Traders - Software Deal', 150000.00, 
     'proposal', 1, 1),
    ('Ali Enterprises - Yearly Contract', 300000.00, 
     'negotiation', 2, 2),
    ('Malik & Sons - Small Package', 75000.00, 
     'prospecting', 3, 3);	
