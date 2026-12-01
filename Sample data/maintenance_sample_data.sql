-- ---------------------------------------------------------------------
-- Maintenance (23)  -> Req_ID 1..23
-- Only 'Let' properties (managed lettings). Dates are after each Listing_Date.
-- Completed: cost and Completed_Date set. In Progress / Open: both NULL.
-- Props 6, 20 and 32 (let out, tenants in) have the most requests.
-- Several Let properties (3, 10, 16, 22, 34, 40) have no requests.
-- ---------------------------------------------------------------------
INSERT INTO Maintenance (Prop_ID, Req_Date, Req_Info, Req_Status, Req_Cost, Completed_Date) VALUES
(2,  '2026-09-18', 'Balcony door lock sticking',                       'Completed',    85.00, '2026-09-22'),
(2,  '2026-11-21', 'Extractor fan in bathroom not working',            'Open',          NULL, NULL),
(6,  '2026-09-12', 'Boiler not heating water',                         'Completed',   420.00, '2026-09-15'),
(6,  '2026-10-03', 'Broken window latch in front bedroom',             'Completed',    65.00, '2026-10-06'),
(6,  '2026-11-08', 'Damp patch on kitchen ceiling',                    'In Progress',   NULL, NULL),
(6,  '2026-11-26', 'Smoke alarm beeping on landing',                   'Open',          NULL, NULL),
(8,  '2026-10-20', 'Shower tray cracked',                              'Completed',   310.00, '2026-10-29'),
(14, '2026-08-02', 'Washing machine leaking',                          'Completed',   150.00, '2026-08-05'),
(14, '2026-11-14', 'Radiator in living room cold',                     'In Progress',   NULL, NULL),
(15, '2026-10-16', 'Front door frame swollen, door will not close',    'Completed',   240.00, '2026-10-21'),
(20, '2026-08-10', 'Dripping kitchen tap',                             'Completed',    55.00, '2026-08-11'),
(20, '2026-09-30', 'Oven element failed',                              'Completed',   135.00, '2026-10-04'),
(20, '2026-11-17', 'Mould around bedroom window',                      'In Progress',   NULL, NULL),
(21, '2026-11-02', 'Fence panel blown down in garden',                 'Completed',   180.00, '2026-11-09'),
(26, '2026-09-05', 'Toilet cistern running constantly',                'Completed',    70.00, '2026-09-07'),
(27, '2026-07-14', 'Electric socket in hallway not working',           'Completed',    95.00, '2026-07-16'),
(28, '2026-10-12', 'Gutter blocked and overflowing',                   'Completed',   120.00, '2026-10-18'),
(28, '2026-11-24', 'Loft hatch hinge broken',                          'Open',          NULL, NULL),
(32, '2026-10-15', 'Intercom not buzzing flat 8',                      'Completed',   160.00, '2026-10-20'),
(32, '2026-11-19', 'Bathroom tiles loose behind sink',                 'Open',          NULL, NULL),
(33, '2026-11-03', 'Garage door spring snapped',                       'Completed',   275.00, '2026-11-12'),
(38, '2026-09-25', 'Balcony railing loose',                            'Completed',   210.00, '2026-10-01'),
(39, '2026-10-28', 'Kitchen drain blocked',                            'Completed',    90.00, '2026-10-30');
