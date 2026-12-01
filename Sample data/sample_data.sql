-- =====================================================================
-- HarbourView Estates - SAMPLE DATA (INSERT statements)
-- Run AFTER the CREATE TABLE script, on a FRESH database.
-- IDs are not given explicitly: SERIAL numbers rows 1, 2, 3... in the
-- order inserted, and the foreign keys below rely on that order.
-- Inserted parents first, children after (same order as the CREATEs).
-- =====================================================================

-- ---------------------------------------------------------------------
-- Branches (3)  -> Branch_ID 1..3
-- ---------------------------------------------------------------------
INSERT INTO Branches (Branch_Name, Branch_Address, Branch_Postcode, Branch_Phone_Num, Branch_Email) VALUES
('HarbourView Southsea',    '45 Palmerston Road, Southsea', 'PO5 3QE',  '023 9282 1100', 'southsea@harbourview.co.uk'),
('HarbourView Southampton', '12 Bedford Place, Southampton', 'SO15 2DB', '023 8063 4400', 'southampton@harbourview.co.uk'),
('HarbourView Brighton',    '88 Western Road, Brighton',    'BN1 2LA',  '01273 220330',  'brighton@harbourview.co.uk');

-- ---------------------------------------------------------------------
-- Property_Owners (8)  -> Owner_ID 1..8
-- ---------------------------------------------------------------------
INSERT INTO Property_Owners (Owner_Name, Owner_Surname, Owner_Phone_Num, Owner_Email) VALUES
('Robert',  'Green',  '07700 900101', 'robert.green@example.com'),
('Linda',   'Green',  '07700 900102', 'linda.green@example.com'),
('Michael', 'Shaw',   '07700 900103', 'michael.shaw@example.com'),
('Fatima',  'Khan',   '07700 900104', 'fatima.khan@example.com'),
('David',   'Lewis',  '07700 900105', 'david.lewis@example.com'),
('Helen',   'Ward',   '07700 900106', 'helen.ward@example.com'),
('Oliver',  'Price',  '07700 900107', 'oliver.price@example.com'),
('Grace',   'Turner', '07700 900108', 'grace.turner@example.com');

-- ---------------------------------------------------------------------
-- Clients (10)  -> Client_ID 1..10
-- Clients 2 and 3 are a couple (view together).
-- Client 10 has just registered: no requirements, viewings or offers.
-- ---------------------------------------------------------------------
INSERT INTO Clients (Client_Name, Client_Surname, Client_Email, Client_Phone_Num, Registration_Date) VALUES
('Aisha',     'Rahman',   'aisha.rahman@example.com',   '07700 900201', '2026-08-20'),
('Ben',       'Foster',   'ben.foster@example.com',     '07700 900202', '2026-06-01'),
('Charlotte', 'Foster',   'charlotte.foster@example.com','07700 900203', '2026-06-01'),
('Marcus',    'Lee',      'marcus.lee@example.com',     '07700 900204', '2026-09-02'),
('Sophie',    'Bennett',  'sophie.bennett@example.com', '07700 900205', '2026-09-15'),
('Kwame',     'Mensah',   'kwame.mensah@example.com',   '07700 900206', '2026-07-01'),
('Hannah',    'Morris',   'hannah.morris@example.com',  '07700 900207', '2026-09-01'),
('Lucas',     'Silva',    'lucas.silva@example.com',    '07700 900208', '2026-10-12'),
('Isabel',    'Clarke',   'isabel.clarke@example.com',  '07700 900209', '2026-10-30'),
('Ryan',      'O''Connor','ryan.oconnor@example.com',   '07700 900210', '2026-11-20');

-- ---------------------------------------------------------------------
-- Agents (7)  -> Agent_ID 1..7
-- Branch 1: agents 1-3, Branch 2: agents 4-5, Branch 3: agents 6-7
-- ---------------------------------------------------------------------
INSERT INTO Agents (Branch_ID, Agent_Name, Agent_Surname, Agent_Job_Role, Agent_Phone_Num, Agent_Email) VALUES
(1, 'Sarah',  'Mitchell', 'Branch Manager',          '07700 900301', 'sarah.mitchell@harbourview.co.uk'),
(1, 'James',  'Carter',   'Senior Sales Negotiator', '07700 900302', 'james.carter@harbourview.co.uk'),
(1, 'Priya',  'Patel',    'Lettings Negotiator',     '07700 900303', 'priya.patel@harbourview.co.uk'),
(2, 'Tom',    'Hughes',   'Branch Manager',          '07700 900304', 'tom.hughes@harbourview.co.uk'),
(2, 'Emily',  'Clarke',   'Sales Negotiator',        '07700 900305', 'emily.clarke@harbourview.co.uk'),
(3, 'Daniel', 'Brooks',   'Branch Manager',          '07700 900306', 'daniel.brooks@harbourview.co.uk'),
(3, 'Chloe',  'Evans',    'Lettings Negotiator',     '07700 900307', 'chloe.evans@harbourview.co.uk');

-- ---------------------------------------------------------------------
-- Properties (10)  -> Prop_ID 1..10
-- Property_Size in square metres. Price = sale price (Sale) or monthly rent (Let).
-- Props 1 and 3 are the SAME house listed twice (for sale and to let).
-- Props 4 and 6 have accepted offers, so Is_Active = FALSE.
-- Prop 5 has no EPC certificate yet (NULL). Prop 8 is a studio (0 bedrooms).
-- Prop 7 has no offers at all.
-- ---------------------------------------------------------------------
INSERT INTO Properties (Branch_ID, Tenancy_Type, Property_Info, Postcode, Is_Active, Listing_Date, Property_Size, Bedrooms_Count, Property_Type, Address_Line, EPC_Rating, Price) VALUES
(1, 'Sale', 'Victorian terrace close to Southsea seafront',  'PO4 0LB',  TRUE,  '2026-08-15',  95, 3, 'Terraced',      '14 Albert Road, Southsea',            'D', 285000.00),
(1, 'Let',  'Modern furnished flat with balcony',            'PO5 3AB',  TRUE,  '2026-09-01',  62, 2, 'Flat',          'Flat 6, 22 Osborne Road, Southsea',   'C',   1250.00),
(1, 'Let',  'Victorian terrace, also offered to let',        'PO4 0LB',  TRUE,  '2026-10-01',  95, 3, 'Terraced',      '14 Albert Road, Southsea',            'D',   1600.00),
(1, 'Sale', 'Detached family home with garden and garage',   'PO6 3HN',  FALSE, '2026-06-10', 160, 4, 'Detached',      '7 Highbury Grove, Cosham',            'B', 465000.00),
(2, 'Sale', 'Two-bed apartment near the city centre',        'SO14 3AE', TRUE,  '2026-09-20',  70, 2, 'Flat',          'Flat 12, 5 Ocean Way, Southampton',   NULL, 215000.00),
(2, 'Let',  'Shared house with four double rooms',           'SO17 1QA', FALSE, '2026-07-01', 120, 4, 'Terraced',      '31 Portswood Road, Southampton',      'E',   2200.00),
(2, 'Sale', 'Semi-detached house in a quiet cul-de-sac',     'SO16 7BT', TRUE,  '2026-10-15', 105, 3, 'Semi-detached', '9 Lordswood Close, Southampton',      'C', 340000.00),
(3, 'Let',  'Studio flat with sea views',                    'BN1 2FL',  TRUE,  '2026-10-05',  32, 0, 'Studio',        'Flat 3, 41 Regency Square, Brighton', 'C',    950.00),
(3, 'Sale', 'Period townhouse over four floors',             'BN2 1JB',  TRUE,  '2026-09-12', 180, 5, 'Townhouse',     '18 Sussex Square, Brighton',          'D', 875000.00),
(3, 'Let',  'Newly refurbished ground floor flat',           'BN3 3TL',  TRUE,  '2026-11-02',  58, 1, 'Flat',          'Flat 1, 66 Church Road, Hove',        'B',   1100.00);

-- ---------------------------------------------------------------------
-- Property_Ownership (13)
-- Props 1/3: joint owners 50/50. Prop 5: unequal joint owners 60/40.
-- Owner 3 is a landlord (props 2, 6) AND a seller (prop 7).
-- Owner 6 co-owns a sale (prop 5) AND lets prop 10.
-- Every owner owns at least one property, every property has an owner.
-- ---------------------------------------------------------------------
INSERT INTO Property_Ownership (Owner_ID, Prop_ID, Ownership_Pct, Ownership_Start_Date) VALUES
(1, 1,  50.00, '2015-04-01'),
(2, 1,  50.00, '2015-04-01'),
(1, 3,  50.00, '2015-04-01'),
(2, 3,  50.00, '2015-04-01'),
(3, 2, 100.00, '2019-06-20'),
(4, 4, 100.00, '2010-09-01'),
(5, 5,  60.00, '2021-03-15'),
(6, 5,  40.00, '2021-03-15'),
(3, 6, 100.00, '2018-01-10'),
(3, 7, 100.00, '2016-11-05'),
(7, 8, 100.00, '2020-02-28'),
(8, 9, 100.00, '2012-07-19'),
(6, 10, 100.00, '2022-05-30');

-- ---------------------------------------------------------------------
-- Price_Log (6)  -> Log_ID 1..6
-- The last New_Price for each property matches Properties.Price.
-- Props 1 and 9 were reduced twice.
-- ---------------------------------------------------------------------
INSERT INTO Price_Log (Prop_ID, Old_Price, New_Price, Change_Date) VALUES
(1, 310000.00, 295000.00, '2026-09-10'),
(1, 295000.00, 285000.00, '2026-10-20'),
(2,   1300.00,   1250.00, '2026-09-25'),
(5, 225000.00, 215000.00, '2026-10-28'),
(9, 925000.00, 895000.00, '2026-10-01'),
(9, 895000.00, 875000.00, '2026-11-10');

-- ---------------------------------------------------------------------
-- Requirements (8)  -> Requirement_ID 1..8
-- Client 5 is both a buyer and a tenant (two rows).
-- Clients 3, 9 and 10 have no requirements.
-- ---------------------------------------------------------------------
INSERT INTO Requirements (Client_ID, Tenancy_Type, Property_Type, Min_Bedrooms, Max_Price, Preferred_Area, Notes) VALUES
(1, 'Sale', 'Terraced',  3, 300000.00, 'Southsea',    'First-time buyer, mortgage agreed in principle'),
(2, 'Sale', 'Detached',  4, 500000.00, 'Cosham',      'Buying jointly with partner'),
(4, 'Let',  'Flat',      2,   1300.00, 'Southsea',    NULL),
(5, 'Sale', 'Flat',      2, 230000.00, 'Southampton', 'Cash buyer'),
(5, 'Let',  'Flat',      1,   1000.00, 'Southampton', 'Needs a short let until the purchase completes'),
(6, 'Let',  'Terraced',  4,   2400.00, 'Portswood',   'Group of four postgraduate students'),
(7, 'Let',  'Studio',    0,   1000.00, 'Brighton',    NULL),
(8, 'Sale', 'Townhouse', 4, 900000.00, 'Brighton',    'Relocating from London');

-- ---------------------------------------------------------------------
-- Viewings (12)  -> Booking_ID 1..12
-- Each agent belongs to the branch that manages the property.
-- Booking 5 was cancelled. Bookings 10 and 11 are in the future.
-- Prop 7 has a viewing booked but no offers.
-- ---------------------------------------------------------------------
INSERT INTO Viewings (Prop_ID, Viewing_Status, Viewing_Date, Viewing_Time, Agent_ID) VALUES
(1,  'Completed', '2026-09-05', '10:00', 2),
(1,  'Completed', '2026-10-22', '14:30', 2),
(4,  'Completed', '2026-06-20', '11:00', 1),
(2,  'Completed', '2026-09-10', '17:30', 3),
(2,  'Cancelled', '2026-09-12', '12:00', 3),
(5,  'Completed', '2026-10-30', '13:00', 5),
(6,  'Completed', '2026-07-10', '16:00', 4),
(8,  'Completed', '2026-10-15', '11:30', 7),
(9,  'Completed', '2026-11-12', '15:00', 6),
(7,  'Booked',    '2026-12-03', '10:30', 5),
(3,  'Booked',    '2026-12-05', '18:00', 3),
(10, 'Completed', '2026-11-08', '12:30', 7);

-- ---------------------------------------------------------------------
-- Clients_Viewings (14)
-- Booking 3: couple (clients 2 and 3) viewed together.
-- Booking 9: client 9 did not turn up. Future bookings: Attended = FALSE.
-- ---------------------------------------------------------------------
INSERT INTO Clients_Viewings (Client_ID, Booking_ID, Attended, Client_Feedback, Client_Follow_Up) VALUES
(1, 1,  TRUE,  'Liked the layout, worried about the kitchen size', TRUE),
(1, 2,  TRUE,  'Second viewing, ready to make an offer',           FALSE),
(2, 3,  TRUE,  'Perfect size for the family',                      FALSE),
(3, 3,  TRUE,  'Loved the garden',                                 FALSE),
(4, 4,  TRUE,  'Balcony is a big plus',                            TRUE),
(7, 5,  FALSE, NULL,                                               FALSE),
(5, 6,  TRUE,  'Good value, wants to check the service charges',   TRUE),
(6, 7,  TRUE,  'Rooms are a good size for sharing',                FALSE),
(7, 8,  TRUE,  'Great sea views but quite small',                  TRUE),
(8, 9,  TRUE,  'Impressive, needs some modernising',               TRUE),
(9, 9,  FALSE, NULL,                                               FALSE),
(9, 10, FALSE, NULL,                                               FALSE),
(4, 11, FALSE, NULL,                                               FALSE),
(7, 12, TRUE,  'Nice flat but further from work than hoped',       FALSE);

-- ---------------------------------------------------------------------
-- Offers (10)  -> Offer_ID 1..10
-- Offer 3: accepted SALE (Contract_Start = completion, Contract_End NULL).
-- Offer 6: accepted LET (start and end dates).
-- Offer 4: withdrawn. Offer 10: made without a recorded viewing.
-- ---------------------------------------------------------------------
INSERT INTO Offers (Client_ID, Offer_Date, Offer_Amount, Contract_Start, Contract_End, Offer_Status, Prop_ID, Agent_ID) VALUES
(1, '2026-09-08', 270000.00, NULL,         NULL,         'Rejected',  1,  2),
(1, '2026-10-23', 280000.00, NULL,         NULL,         'Pending',   1,  2),
(2, '2026-06-25', 455000.00, '2026-08-28', NULL,         'Accepted',  4,  1),
(4, '2026-09-11',   1200.00, NULL,         NULL,         'Withdrawn', 2,  3),
(5, '2026-10-31', 205000.00, NULL,         NULL,         'Pending',   5,  5),
(6, '2026-07-12',   2200.00, '2026-09-01', '2027-08-31', 'Accepted',  6,  4),
(7, '2026-10-16',    900.00, NULL,         NULL,         'Rejected',  8,  7),
(8, '2026-11-14', 850000.00, NULL,         NULL,         'Pending',   9,  6),
(7, '2026-11-09',   1050.00, NULL,         NULL,         'Pending',   10, 7),
(9, '2026-11-20',   1550.00, NULL,         NULL,         'Pending',   3,  3);

-- ---------------------------------------------------------------------
-- Counter_Offers (6)  -> Counter_Offer_ID 1..6
-- Offers 2 and 8 each have a chain of two counter offers.
-- ---------------------------------------------------------------------
INSERT INTO Counter_Offers (Offer_ID, Counter_Offer_Amount, Counter_Offer_Status, Counter_Offer_Date) VALUES
(2, 284000.00, 'Rejected', '2026-10-25'),
(2, 282000.00, 'Pending',  '2026-10-27'),
(3, 460000.00, 'Rejected', '2026-06-27'),
(5, 212000.00, 'Pending',  '2026-11-02'),
(8, 870000.00, 'Rejected', '2026-11-16'),
(8, 860000.00, 'Pending',  '2026-11-19');
