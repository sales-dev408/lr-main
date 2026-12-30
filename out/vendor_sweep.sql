-- Vendor sweep SQL. Review carefully before executing.
BEGIN;

-- $25 Chiropractic (214 N Central Ave)
DELETE FROM discounts WHERE vendor_id = '3d743d8b-05e4-4db1-91d4-bb0f2841f86d';
DELETE FROM card_vendors WHERE vendor_id = '3d743d8b-05e4-4db1-91d4-bb0f2841f86d';
DELETE FROM vendors WHERE id = '3d743d8b-05e4-4db1-91d4-bb0f2841f86d';
-- 3Eighteen Training (no address)
DELETE FROM discounts WHERE vendor_id = '49178094-0871-4d41-ab05-00790a9face6';
DELETE FROM card_vendors WHERE vendor_id = '49178094-0871-4d41-ab05-00790a9face6';
DELETE FROM vendors WHERE id = '49178094-0871-4d41-ab05-00790a9face6';
-- 810 Entertainment (50 W Jefferson St, #240)
DELETE FROM discounts WHERE vendor_id = 'fc5a5231-c005-4e7a-a419-0bb022006b02';
DELETE FROM card_vendors WHERE vendor_id = 'fc5a5231-c005-4e7a-a419-0bb022006b02';
DELETE FROM vendors WHERE id = 'fc5a5231-c005-4e7a-a419-0bb022006b02';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Valley Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bar', 'other', 'Downtown Phx Hub / Central Ave', 33.45002872, -112.07400607, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- 810 Entertainment (50 W Jefferson St, #240)
DELETE FROM discounts WHERE vendor_id = 'e6df86dd-f5cc-4cde-9d0d-8ff5827e712d';
DELETE FROM card_vendors WHERE vendor_id = 'e6df86dd-f5cc-4cde-9d0d-8ff5827e712d';
DELETE FROM vendors WHERE id = 'e6df86dd-f5cc-4cde-9d0d-8ff5827e712d';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Valley Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bar', 'other', 'Downtown Phx Hub / Washington St', 33.45002872, -112.07400607, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- 810 Entertainment (50 W Jefferson St, #240)
DELETE FROM discounts WHERE vendor_id = '5e3a1311-cd28-4fbf-bacb-4b7c5c2d7276';
DELETE FROM card_vendors WHERE vendor_id = '5e3a1311-cd28-4fbf-bacb-4b7c5c2d7276';
DELETE FROM vendors WHERE id = '5e3a1311-cd28-4fbf-bacb-4b7c5c2d7276';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Valley Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bar', 'other', 'Downtown Phx Hub / Jefferson St', 33.45002872, -112.07400607, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- 810 Entertainment (50 W Jefferson St, #240)
DELETE FROM discounts WHERE vendor_id = '3fa8c9aa-c00e-407e-bf5c-f0d1c5c83d14';
DELETE FROM card_vendors WHERE vendor_id = '3fa8c9aa-c00e-407e-bf5c-f0d1c5c83d14';
DELETE FROM vendors WHERE id = '3fa8c9aa-c00e-407e-bf5c-f0d1c5c83d14';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Valley Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bar', 'other', 'Downtown Phx Hub / 1st Ave', 33.45002872, -112.07400607, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- A-Burrito (1127 E Main St, Mesa, AZ 85203)
DELETE FROM discounts WHERE vendor_id = '26a2ddd3-4107-4731-9e68-46058654321f';
DELETE FROM card_vendors WHERE vendor_id = '26a2ddd3-4107-4731-9e68-46058654321f';
DELETE FROM vendors WHERE id = '26a2ddd3-4107-4731-9e68-46058654321f';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mr. Pancho Mexican Food', 'Mesa, Arizona 85203, United States', 'Mesa, Arizona 85203, United States', 'Mesa', 'Mexican', 'restaurant', 'Stapley Dr / Main St', 33.41533877, -111.80809424, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Adams Table Patio & Bar @ Hyatt Place (150 W Adams St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = 'd190f35e-ac0f-4c5d-ba34-92403babfb79';
DELETE FROM card_vendors WHERE vendor_id = 'd190f35e-ac0f-4c5d-ba34-92403babfb79';
DELETE FROM vendors WHERE id = 'd190f35e-ac0f-4c5d-ba34-92403babfb79';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('The Arrogant Butcher', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bar', 'restaurant', 'Downtown Phx Hub / Washington St', 33.44735146, -112.0728346, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Adams Table Patio & Bar @ Hyatt Place (150 W Adams St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = '5ebc5747-26fb-4414-9c8d-b22ca829f44c';
DELETE FROM card_vendors WHERE vendor_id = '5ebc5747-26fb-4414-9c8d-b22ca829f44c';
DELETE FROM vendors WHERE id = '5ebc5747-26fb-4414-9c8d-b22ca829f44c';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('The Arrogant Butcher', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bar', 'restaurant', 'Downtown Phx Hub / 1st Ave', 33.44735146, -112.0728346, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Adams Table Patio & Bar @ Hyatt Place (150 W Adams St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = 'b9c6d89b-014b-493e-8984-cb8d987f8c48';
DELETE FROM card_vendors WHERE vendor_id = 'b9c6d89b-014b-493e-8984-cb8d987f8c48';
DELETE FROM vendors WHERE id = 'b9c6d89b-014b-493e-8984-cb8d987f8c48';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('The Arrogant Butcher', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bar', 'restaurant', 'Downtown Phx Hub / Central Ave', 33.44735146, -112.0728346, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Adams Table Patio & Bar @ Hyatt Place (150 W Adams St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = 'a51ee81f-ffe5-442d-a94b-1011cdad12a8';
DELETE FROM card_vendors WHERE vendor_id = 'a51ee81f-ffe5-442d-a94b-1011cdad12a8';
DELETE FROM vendors WHERE id = 'a51ee81f-ffe5-442d-a94b-1011cdad12a8';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('The Arrogant Butcher', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bar', 'restaurant', 'Downtown Phx Hub / Jefferson St', 33.44735146, -112.0728346, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- AIM Industries (260 S Hibbert St, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = '0f46f98b-fe3b-4613-8438-cbddefc49dfd';
DELETE FROM card_vendors WHERE vendor_id = '0f46f98b-fe3b-4613-8438-cbddefc49dfd';
DELETE FROM vendors WHERE id = '0f46f98b-fe3b-4613-8438-cbddefc49dfd';
-- AIM Industries (260 S Hibbert St, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = 'cf17ca30-c0e0-426b-9359-b9bd72109603';
DELETE FROM card_vendors WHERE vendor_id = 'cf17ca30-c0e0-426b-9359-b9bd72109603';
DELETE FROM vendors WHERE id = 'cf17ca30-c0e0-426b-9359-b9bd72109603';
-- Airbagit (260 S Hibbert St, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = '5be7ebf7-39c0-44d2-98b4-3984027d92a0';
DELETE FROM card_vendors WHERE vendor_id = '5be7ebf7-39c0-44d2-98b4-3984027d92a0';
DELETE FROM vendors WHERE id = '5be7ebf7-39c0-44d2-98b4-3984027d92a0';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Network Automotive Service Center', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Auto Services', 'other', 'Mesa Dr / Main St', 33.41540129, -111.82860102, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Airbagit (260 S Hibbert St, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = '02c4bb33-8e60-46a9-ad5e-4f4e5e4a6285';
DELETE FROM card_vendors WHERE vendor_id = '02c4bb33-8e60-46a9-ad5e-4f4e5e4a6285';
DELETE FROM vendors WHERE id = '02c4bb33-8e60-46a9-ad5e-4f4e5e4a6285';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Network Automotive Service Center', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Auto Services', 'other', 'Center / Main St', 33.41540129, -111.82860102, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Alibi Rooftop Lounge (108 S. University Dr., Tempe, AZ 85281)
DELETE FROM discounts WHERE vendor_id = 'ed336a95-8ea7-4d3c-aa0f-34353e259472';
DELETE FROM card_vendors WHERE vendor_id = 'ed336a95-8ea7-4d3c-aa0f-34353e259472';
DELETE FROM vendors WHERE id = 'ed336a95-8ea7-4d3c-aa0f-34353e259472';
-- All Dimensions Foam (116 W Broadway Rd, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = '1e89b597-62fc-4194-9efd-228a04e40c47';
DELETE FROM card_vendors WHERE vendor_id = '1e89b597-62fc-4194-9efd-228a04e40c47';
DELETE FROM vendors WHERE id = '1e89b597-62fc-4194-9efd-228a04e40c47';
-- Alterations & Creations (214 W Roosevelt St, Suite C3)
DELETE FROM discounts WHERE vendor_id = '4eac2381-f17a-42f8-ac70-16c6adaaaef0';
DELETE FROM card_vendors WHERE vendor_id = '4eac2381-f17a-42f8-ac70-16c6adaaaef0';
DELETE FROM vendors WHERE id = '4eac2381-f17a-42f8-ac70-16c6adaaaef0';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Imagine General Contracting and Development', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Contracted Services', 'other', 'Roosevelt / Central Ave', 33.45892123, -112.07346647, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- AMC-area entertainment (Stapley/Main vicinity)
DELETE FROM discounts WHERE vendor_id = 'e0da55db-a377-4fa1-945a-33a813526a4a';
DELETE FROM card_vendors WHERE vendor_id = 'e0da55db-a377-4fa1-945a-33a813526a4a';
DELETE FROM vendors WHERE id = 'e0da55db-a377-4fa1-945a-33a813526a4a';
-- American Furniture Warehouse (Christown Spectrum)
DELETE FROM discounts WHERE vendor_id = '85bd3279-28c3-4dce-92fa-bd84bc5f90d6';
DELETE FROM card_vendors WHERE vendor_id = '85bd3279-28c3-4dce-92fa-bd84bc5f90d6';
DELETE FROM vendors WHERE id = '85bd3279-28c3-4dce-92fa-bd84bc5f90d6';
-- Applebee's (2 E Camelback Rd, Phoenix, AZ 85012)
DELETE FROM discounts WHERE vendor_id = '754b6247-12ae-4062-8275-9a18c0b6eb15';
DELETE FROM card_vendors WHERE vendor_id = '754b6247-12ae-4062-8275-9a18c0b6eb15';
DELETE FROM vendors WHERE id = '754b6247-12ae-4062-8275-9a18c0b6eb15';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Elly''s Brunch and Cafe', 'Phoenix, Arizona 85012, United States', 'Phoenix, Arizona 85012, United States', 'Phoenix', 'Dining', 'restaurant', 'Central Ave / Camelback', 33.51041541, -112.07207499, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Arby's (9641 N Metro Pkwy W, Phoenix, AZ 85051)
DELETE FROM discounts WHERE vendor_id = '30aa5790-71c5-491e-82f9-445b44f34fa1';
DELETE FROM card_vendors WHERE vendor_id = '30aa5790-71c5-491e-82f9-445b44f34fa1';
DELETE FROM vendors WHERE id = '30aa5790-71c5-491e-82f9-445b44f34fa1';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Subway', 'Phoenix, Arizona 85051, United States', 'Phoenix, Arizona 85051, United States', 'Phoenix', 'Fast Food', 'restaurant', 'Metro Parkway', 33.57260036, -112.12116287, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Arizona Barbershop (101 N 1st Ave #16)
DELETE FROM discounts WHERE vendor_id = '780a9d9e-71ae-4ee0-aa29-643024462cfa';
DELETE FROM card_vendors WHERE vendor_id = '780a9d9e-71ae-4ee0-aa29-643024462cfa';
DELETE FROM vendors WHERE id = '780a9d9e-71ae-4ee0-aa29-643024462cfa';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('The Local Barber and Shop', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Barber', 'beauty', '3rd St / Washington', 33.45000782, -112.0740024, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Arizona Barbershop (101 N 1st Ave #16)
DELETE FROM discounts WHERE vendor_id = '19ea4a57-1584-439f-b8e3-fb7659489f3c';
DELETE FROM card_vendors WHERE vendor_id = '19ea4a57-1584-439f-b8e3-fb7659489f3c';
DELETE FROM vendors WHERE id = '19ea4a57-1584-439f-b8e3-fb7659489f3c';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('The Local Barber and Shop', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Barber', 'beauty', '3rd St / Jefferson', 33.45000782, -112.0740024, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Arizona Barbershop (101 N 1st Ave #16)
DELETE FROM discounts WHERE vendor_id = '2dc1fec7-bfba-4e28-8985-8fe48cb58232';
DELETE FROM card_vendors WHERE vendor_id = '2dc1fec7-bfba-4e28-8985-8fe48cb58232';
DELETE FROM vendors WHERE id = '2dc1fec7-bfba-4e28-8985-8fe48cb58232';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('The Local Barber and Shop', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Barber', 'beauty', 'Downtown Phx Hub / Central Ave', 33.45000782, -112.0740024, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Arizona Doulas (134 W Pepper Place, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '0cba05f7-122d-4f9c-8c20-7abea4f8ee5b';
DELETE FROM card_vendors WHERE vendor_id = '0cba05f7-122d-4f9c-8c20-7abea4f8ee5b';
DELETE FROM vendors WHERE id = '0cba05f7-122d-4f9c-8c20-7abea4f8ee5b';
-- Arizona Doulas (134 W Pepper Place, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '013a5278-5b17-449f-9703-6ab7aa0d77f8';
DELETE FROM card_vendors WHERE vendor_id = '013a5278-5b17-449f-9703-6ab7aa0d77f8';
DELETE FROM vendors WHERE id = '013a5278-5b17-449f-9703-6ab7aa0d77f8';
-- Arizona Latino Arts & Cultural Center (ALAC) (147 E Adams St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'e835b542-7109-4f31-88db-996b17ee6576';
DELETE FROM card_vendors WHERE vendor_id = 'e835b542-7109-4f31-88db-996b17ee6576';
DELETE FROM vendors WHERE id = 'e835b542-7109-4f31-88db-996b17ee6576';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Phoenix Symphony', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Arts & Culture', 'other', 'Downtown Phx Hub / Central Ave', 33.44884490966797, -112.07056427001952, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Arizona Latino Arts & Cultural Center (ALAC) (147 E Adams St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '3daed180-2c4d-4bd4-8a30-05d871f3367e';
DELETE FROM card_vendors WHERE vendor_id = '3daed180-2c4d-4bd4-8a30-05d871f3367e';
DELETE FROM vendors WHERE id = '3daed180-2c4d-4bd4-8a30-05d871f3367e';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Phoenix Symphony', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Arts & Culture', 'other', 'Downtown Phx Hub / 1st Ave', 33.44884490966797, -112.07056427001952, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Arizona Latino Arts & Cultural Center (ALAC) (147 E Adams St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '12b75dd3-4b9f-4659-9c14-11fe681c95e1';
DELETE FROM card_vendors WHERE vendor_id = '12b75dd3-4b9f-4659-9c14-11fe681c95e1';
DELETE FROM vendors WHERE id = '12b75dd3-4b9f-4659-9c14-11fe681c95e1';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Phoenix Symphony', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Arts & Culture', 'other', 'Downtown Phx Hub / Washington St', 33.44884490966797, -112.07056427001952, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Arizona Latino Arts & Cultural Center (ALAC) (147 E Adams St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '93b3d87a-e1e2-4e13-ac50-cb53202dd49f';
DELETE FROM card_vendors WHERE vendor_id = '93b3d87a-e1e2-4e13-ac50-cb53202dd49f';
DELETE FROM vendors WHERE id = '93b3d87a-e1e2-4e13-ac50-cb53202dd49f';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Phoenix Symphony', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Arts & Culture', 'other', 'Downtown Phx Hub / Jefferson St', 33.44884490966797, -112.07056427001952, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Arizona Pizza Co (400 E Rio Salado Pkwy)
DELETE FROM discounts WHERE vendor_id = '24d8fbb0-f6ae-4dad-b40e-3584915c2dbc';
DELETE FROM card_vendors WHERE vendor_id = '24d8fbb0-f6ae-4dad-b40e-3584915c2dbc';
DELETE FROM vendors WHERE id = '24d8fbb0-f6ae-4dad-b40e-3584915c2dbc';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Daily Jam - Breakfast & Brunch Restaurant', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Deli & Quick Eats / American / Mediterranean', 'restaurant', 'Mill Ave / 3rd St', 33.427202, -111.9403482, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Arizona Pizza Co (400 E Rio Salado Pkwy)
DELETE FROM discounts WHERE vendor_id = 'def136a0-7ac1-49e1-b5d3-aad428e83b68';
DELETE FROM card_vendors WHERE vendor_id = 'def136a0-7ac1-49e1-b5d3-aad428e83b68';
DELETE FROM vendors WHERE id = 'def136a0-7ac1-49e1-b5d3-aad428e83b68';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Daily Jam - Breakfast & Brunch Restaurant', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Deli & Quick Eats / American / Mediterranean', 'restaurant', 'Veterans Way / College Ave', 33.427202, -111.9403482, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Arizona State University (Tempe campus, Tempe, AZ 85281)
DELETE FROM discounts WHERE vendor_id = '8845b345-d206-4cb0-8845-71c1dd38f76a';
DELETE FROM card_vendors WHERE vendor_id = '8845b345-d206-4cb0-8845-71c1dd38f76a';
DELETE FROM vendors WHERE id = '8845b345-d206-4cb0-8845-71c1dd38f76a';
-- Aroma India (Cuisine and Bar) (801 N 3rd St)
DELETE FROM discounts WHERE vendor_id = '68b9d5a0-be03-4cc4-9cec-1a1856470258';
DELETE FROM card_vendors WHERE vendor_id = '68b9d5a0-be03-4cc4-9cec-1a1856470258';
DELETE FROM vendors WHERE id = '68b9d5a0-be03-4cc4-9cec-1a1856470258';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Topaz Mexican Kitchen and Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bar', 'restaurant', 'Downtown Phx Hub / Washington St', 33.45677043, -112.0696993, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Artistic Dental Laboratory (116 S Hibbert St, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = 'f8f35ac2-c750-4076-bd51-faea06ce4666';
DELETE FROM card_vendors WHERE vendor_id = 'f8f35ac2-c750-4076-bd51-faea06ce4666';
DELETE FROM vendors WHERE id = 'f8f35ac2-c750-4076-bd51-faea06ce4666';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('City of Mesa Health and Wellness Center', 'Mesa, Arizona 85210, United States', 'Mesa, Arizona 85210, United States', 'Mesa', 'Health & Wellness', 'beauty', 'Center / Main St', 33.41358121, -111.82537922, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Artistic Dental Laboratory (116 S Hibbert St, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = 'e8978f5e-130e-4b44-a1c7-015e02a24038';
DELETE FROM card_vendors WHERE vendor_id = 'e8978f5e-130e-4b44-a1c7-015e02a24038';
DELETE FROM vendors WHERE id = 'e8978f5e-130e-4b44-a1c7-015e02a24038';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('City of Mesa Health and Wellness Center', 'Mesa, Arizona 85210, United States', 'Mesa, Arizona 85210, United States', 'Mesa', 'Health & Wellness', 'beauty', 'Mesa Dr / Main St', 33.41358121, -111.82537922, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Asset Recovery and Towing (136 W Broadway Rd, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = 'dffa9824-75c4-4c1c-865b-ce7c22da7f08';
DELETE FROM card_vendors WHERE vendor_id = 'dffa9824-75c4-4c1c-865b-ce7c22da7f08';
DELETE FROM vendors WHERE id = 'dffa9824-75c4-4c1c-865b-ce7c22da7f08';
-- Aster Aging (45 W University Dr, Ste A, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '84d7f414-2c90-42a4-ad0b-c6236c14f027';
DELETE FROM card_vendors WHERE vendor_id = '84d7f414-2c90-42a4-ad0b-c6236c14f027';
DELETE FROM vendors WHERE id = '84d7f414-2c90-42a4-ad0b-c6236c14f027';
-- ASU Post Office (522 N Central Ave, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'f0235bde-87fe-400c-97d0-256e79b80630';
DELETE FROM card_vendors WHERE vendor_id = 'f0235bde-87fe-400c-97d0-256e79b80630';
DELETE FROM vendors WHERE id = 'f0235bde-87fe-400c-97d0-256e79b80630';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('United States Postal Service', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'university/postal services', 'other', 'Downtown Phx Hub / Washington St', 33.4544603, -112.0744793, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- ASU Post Office (522 N Central Ave, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'b9269680-f8f9-45d0-bd8b-7639e4220df7';
DELETE FROM card_vendors WHERE vendor_id = 'b9269680-f8f9-45d0-bd8b-7639e4220df7';
DELETE FROM vendors WHERE id = 'b9269680-f8f9-45d0-bd8b-7639e4220df7';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('United States Postal Service', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'university/postal services', 'other', '3rd St / Jefferson', 33.4544603, -112.0744793, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- ASU Post Office (522 N Central Ave, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '711777da-aac9-4956-a797-46c6bde7fe9a';
DELETE FROM card_vendors WHERE vendor_id = '711777da-aac9-4956-a797-46c6bde7fe9a';
DELETE FROM vendors WHERE id = '711777da-aac9-4956-a797-46c6bde7fe9a';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('United States Postal Service', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'university/postal services', 'other', '3rd St / Washington', 33.4544603, -112.0744793, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Aventura Catering (E Adams St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'b19970ea-740c-488f-a16b-e994277c162c';
DELETE FROM card_vendors WHERE vendor_id = 'b19970ea-740c-488f-a16b-e994277c162c';
DELETE FROM vendors WHERE id = 'b19970ea-740c-488f-a16b-e994277c162c';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Uppercut', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Dining', 'other', 'Downtown Phx Hub / Jefferson St', 33.4520755, -112.06931678, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- B&B Express - Hyatt (122 N 2nd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '6c8cdb4f-c0e9-4706-9564-15d0dda21483';
DELETE FROM card_vendors WHERE vendor_id = '6c8cdb4f-c0e9-4706-9564-15d0dda21483';
DELETE FROM vendors WHERE id = '6c8cdb4f-c0e9-4706-9564-15d0dda21483';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Press Coffee', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Coffee shop', 'cafe', 'Downtown Phx Hub / 1st Ave', 33.45154314, -112.07094959, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- B&B Express - Hyatt (122 N 2nd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'eef0747e-cf16-4a88-832b-a7c4ac25c7b4';
DELETE FROM card_vendors WHERE vendor_id = 'eef0747e-cf16-4a88-832b-a7c4ac25c7b4';
DELETE FROM vendors WHERE id = 'eef0747e-cf16-4a88-832b-a7c4ac25c7b4';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Press Coffee', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Coffee shop', 'cafe', 'Downtown Phx Hub / Washington St', 33.45154314, -112.07094959, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- B&B Express - Hyatt (122 N 2nd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '8ede8afa-4072-4b3e-807d-058ffc98efce';
DELETE FROM card_vendors WHERE vendor_id = '8ede8afa-4072-4b3e-807d-058ffc98efce';
DELETE FROM vendors WHERE id = '8ede8afa-4072-4b3e-807d-058ffc98efce';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Press Coffee', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Coffee shop', 'cafe', 'Downtown Phx Hub / Jefferson St', 33.45154314, -112.07094959, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- B&B Express - Hyatt (122 N 2nd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '42d97a32-25ad-4733-98e5-142b6c66b5ab';
DELETE FROM card_vendors WHERE vendor_id = '42d97a32-25ad-4733-98e5-142b6c66b5ab';
DELETE FROM vendors WHERE id = '42d97a32-25ad-4733-98e5-142b6c66b5ab';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Press Coffee', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Coffee shop', 'cafe', 'Downtown Phx Hub / Central Ave', 33.45154314, -112.07094959, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Backyard Taco (1205 E Main St, Mesa, AZ 85203)
DELETE FROM discounts WHERE vendor_id = '398a6b80-cfcd-409c-b0ee-02ab1c65ffda';
DELETE FROM card_vendors WHERE vendor_id = '398a6b80-cfcd-409c-b0ee-02ab1c65ffda';
DELETE FROM vendors WHERE id = '398a6b80-cfcd-409c-b0ee-02ab1c65ffda';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Filiberto''s Mexican Food', 'Mesa, Arizona 85203, United States', 'Mesa, Arizona 85203, United States', 'Mesa', 'Mexican', 'restaurant', 'Stapley Dr / Main St', 33.4154545, -111.79907147, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Bad Habits Superstore (235 N Country Club Dr, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '27617e6f-72b1-4136-acb7-2dd9b9ba0e10';
DELETE FROM card_vendors WHERE vendor_id = '27617e6f-72b1-4136-acb7-2dd9b9ba0e10';
DELETE FROM vendors WHERE id = '27617e6f-72b1-4136-acb7-2dd9b9ba0e10';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Taco Bell', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Quick Service', 'other', 'Country Club / Main St', 33.415415189217626, -111.83961425723282, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Bahia De Kino (1040 W Broadway Rd, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = '3640cc26-a6e1-44c9-a83e-0bd1aea98284';
DELETE FROM card_vendors WHERE vendor_id = '3640cc26-a6e1-44c9-a83e-0bd1aea98284';
DELETE FROM vendors WHERE id = '3640cc26-a6e1-44c9-a83e-0bd1aea98284';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Guasave Mexican Kitchen', 'Mesa, Arizona 85210, United States', 'Mesa, Arizona 85210, United States', 'Mesa', 'Mexican seafood', 'restaurant', 'Alma School / Main St', 33.40143513, -111.856213, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Bank of America (Christown Spectrum)
DELETE FROM discounts WHERE vendor_id = '75a981b1-817c-4e28-8fc0-ea372794f0a4';
DELETE FROM card_vendors WHERE vendor_id = '75a981b1-817c-4e28-8fc0-ea372794f0a4';
DELETE FROM vendors WHERE id = '75a981b1-817c-4e28-8fc0-ea372794f0a4';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Chase Bank', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'banking/ATM', 'other', 'Montebello / 19th Ave', 33.4481727, -112.0722674, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Bank of America Arizona (63 W Main St, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = 'cbb7b48c-1bb1-4ccc-9682-469f2b311a1b';
DELETE FROM card_vendors WHERE vendor_id = 'cbb7b48c-1bb1-4ccc-9682-469f2b311a1b';
DELETE FROM vendors WHERE id = 'cbb7b48c-1bb1-4ccc-9682-469f2b311a1b';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('US Bank', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Banks', 'other', 'Center / Main St', 33.4152807, -111.83377691, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Bank of America Arizona (63 W Main St, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '345aa739-1ef0-4f64-9c3e-4f99a5cdb720';
DELETE FROM card_vendors WHERE vendor_id = '345aa739-1ef0-4f64-9c3e-4f99a5cdb720';
DELETE FROM vendors WHERE id = '345aa739-1ef0-4f64-9c3e-4f99a5cdb720';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('US Bank', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Banks', 'other', 'Country Club / Main St', 33.4152807, -111.83377691, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Bar Smith (130 E Washington St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'fe6da3d8-1195-4a0a-b793-8183cf9b668a';
DELETE FROM card_vendors WHERE vendor_id = 'fe6da3d8-1195-4a0a-b793-8183cf9b668a';
DELETE FROM vendors WHERE id = 'fe6da3d8-1195-4a0a-b793-8183cf9b668a';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Valley Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bar', 'bar', 'Downtown Phx Hub / 1st Ave', 33.45002872, -112.07400607, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Bar Smith (130 E Washington St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '7f8a2617-c18a-414a-bd70-584d911e7064';
DELETE FROM card_vendors WHERE vendor_id = '7f8a2617-c18a-414a-bd70-584d911e7064';
DELETE FROM vendors WHERE id = '7f8a2617-c18a-414a-bd70-584d911e7064';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Valley Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bar', 'bar', '3rd St / Washington', 33.45002872, -112.07400607, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Bar Smith (130 E Washington St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'c9cea52f-6ccc-491b-b388-a2f096956ade';
DELETE FROM card_vendors WHERE vendor_id = 'c9cea52f-6ccc-491b-b388-a2f096956ade';
DELETE FROM vendors WHERE id = 'c9cea52f-6ccc-491b-b388-a2f096956ade';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Valley Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bar', 'bar', '3rd St / Jefferson', 33.45002872, -112.07400607, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Barro's Pizza – 19th Ave & Northern (7019 N 19th Ave, Phoenix, AZ 85021)
DELETE FROM discounts WHERE vendor_id = '6b9a0b32-65e2-40cf-b3cc-8067cf7127c0';
DELETE FROM card_vendors WHERE vendor_id = '6b9a0b32-65e2-40cf-b3cc-8067cf7127c0';
DELETE FROM vendors WHERE id = '6b9a0b32-65e2-40cf-b3cc-8067cf7127c0';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Pizza Patron North 19th Avenue', 'Phoenix, Arizona 85015, United States', 'Phoenix, Arizona 85015, United States', 'Phoenix', 'Pizza', 'restaurant', 'Northern / 19th Ave', 33.53729175, -112.09921858, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Basilic Vietnamese Kitchen (1335 N 7th St, Phoenix, AZ 85006)
DELETE FROM discounts WHERE vendor_id = '35482491-34d5-4f44-ab78-5fbfc5a8881c';
DELETE FROM card_vendors WHERE vendor_id = '35482491-34d5-4f44-ab78-5fbfc5a8881c';
DELETE FROM vendors WHERE id = '35482491-34d5-4f44-ab78-5fbfc5a8881c';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('McDonald''s', 'Phoenix, Arizona 85007, United States', 'Phoenix, Arizona 85007, United States', 'Phoenix', 'Vietnamese', 'restaurant', 'McDowell / Central Ave', 33.46509552001953, -112.06558227539062, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Beacon Building Products (235 S Hibbert St, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = 'c726379a-75df-42b4-bd2b-60c1c495cda1';
DELETE FROM card_vendors WHERE vendor_id = 'c726379a-75df-42b4-bd2b-60c1c495cda1';
DELETE FROM vendors WHERE id = 'c726379a-75df-42b4-bd2b-60c1c495cda1';
-- Beacon Building Products (235 S Hibbert St, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = '9d6efd55-f135-4cd9-8768-60450ad47932';
DELETE FROM card_vendors WHERE vendor_id = '9d6efd55-f135-4cd9-8768-60450ad47932';
DELETE FROM vendors WHERE id = '9d6efd55-f135-4cd9-8768-60450ad47932';
-- BiohAK IV Bar (825 N 7th St)
DELETE FROM discounts WHERE vendor_id = '0a15c9fc-bfa1-4671-9dd6-ccd3befaba4f';
DELETE FROM card_vendors WHERE vendor_id = '0a15c9fc-bfa1-4671-9dd6-ccd3befaba4f';
DELETE FROM vendors WHERE id = '0a15c9fc-bfa1-4671-9dd6-ccd3befaba4f';
-- Black Angus Steakhouse (10021 N Metro Pkwy E, Phoenix, AZ 85051)
DELETE FROM discounts WHERE vendor_id = '088999c1-274b-421e-ba8b-166d28f410aa';
DELETE FROM card_vendors WHERE vendor_id = '088999c1-274b-421e-ba8b-166d28f410aa';
DELETE FROM vendors WHERE id = '088999c1-274b-421e-ba8b-166d28f410aa';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('LongHorn Steakhouse', 'Phoenix, Arizona 85051, United States', 'Phoenix, Arizona 85051, United States', 'Phoenix', 'Steakhouse', 'restaurant', 'Metro Parkway', 33.57803551, -112.11818602, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Blend Café (1 E Adams St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '42348166-c4e8-4b06-b7ec-356dd7a254ae';
DELETE FROM card_vendors WHERE vendor_id = '42348166-c4e8-4b06-b7ec-356dd7a254ae';
DELETE FROM vendors WHERE id = '42348166-c4e8-4b06-b7ec-356dd7a254ae';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Maleta Cafe', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Cafe, Coffee, & Tea', 'cafe', 'Downtown Phx Hub / 1st Ave', 33.4491965, -112.0716609, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Blend Café (1 E Adams St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '2c8f13dc-57f8-4c3f-876f-e72b0ff84fcc';
DELETE FROM card_vendors WHERE vendor_id = '2c8f13dc-57f8-4c3f-876f-e72b0ff84fcc';
DELETE FROM vendors WHERE id = '2c8f13dc-57f8-4c3f-876f-e72b0ff84fcc';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Maleta Cafe', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Cafe, Coffee, & Tea', 'cafe', 'Downtown Phx Hub / Central Ave', 33.4491965, -112.0716609, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Blend Café (1 E Adams St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '6c6931b0-2bcb-4046-92f6-41e98a11b2ef';
DELETE FROM card_vendors WHERE vendor_id = '6c6931b0-2bcb-4046-92f6-41e98a11b2ef';
DELETE FROM vendors WHERE id = '6c6931b0-2bcb-4046-92f6-41e98a11b2ef';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Maleta Cafe', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Cafe, Coffee, & Tea', 'cafe', 'Downtown Phx Hub / Jefferson St', 33.4491965, -112.0716609, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Blend Café (1 E Adams St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'd1cc4dd0-f855-42c4-a741-c2b1d31afc83';
DELETE FROM card_vendors WHERE vendor_id = 'd1cc4dd0-f855-42c4-a741-c2b1d31afc83';
DELETE FROM vendors WHERE id = 'd1cc4dd0-f855-42c4-a741-c2b1d31afc83';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Maleta Cafe', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Cafe, Coffee, & Tea', 'cafe', 'Downtown Phx Hub / Washington St', 33.4491965, -112.0716609, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Blue Hound Kitchen & Cocktails @ Hotel Palomar (2 E Jefferson St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'fee08824-7a49-4f91-8b19-d8d43b4b320e';
DELETE FROM card_vendors WHERE vendor_id = 'fee08824-7a49-4f91-8b19-d8d43b4b320e';
DELETE FROM vendors WHERE id = 'fee08824-7a49-4f91-8b19-d8d43b4b320e';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mancuso''s Restaurant', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Restaurant', 'restaurant', 'Downtown Phx Hub / 1st Ave', 33.44800627, -112.07051868, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Blue Hound Kitchen & Cocktails @ Hotel Palomar (2 E Jefferson St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'd7518c94-75d6-43cf-96bb-b9c6e241db4d';
DELETE FROM card_vendors WHERE vendor_id = 'd7518c94-75d6-43cf-96bb-b9c6e241db4d';
DELETE FROM vendors WHERE id = 'd7518c94-75d6-43cf-96bb-b9c6e241db4d';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mancuso''s Restaurant', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Restaurant', 'restaurant', 'Downtown Phx Hub / Jefferson St', 33.44800627, -112.07051868, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Blue Hound Kitchen & Cocktails @ Hotel Palomar (2 E Jefferson St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'c2cb95e9-d0e6-4fa6-a138-f09ac71ffdc6';
DELETE FROM card_vendors WHERE vendor_id = 'c2cb95e9-d0e6-4fa6-a138-f09ac71ffdc6';
DELETE FROM vendors WHERE id = 'c2cb95e9-d0e6-4fa6-a138-f09ac71ffdc6';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mancuso''s Restaurant', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Restaurant', 'restaurant', 'Downtown Phx Hub / Washington St', 33.44800627, -112.07051868, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Bombolino (233 E Main St)
DELETE FROM discounts WHERE vendor_id = '5cade85c-1e68-4236-b471-bce1bed90553';
DELETE FROM card_vendors WHERE vendor_id = '5cade85c-1e68-4236-b471-bce1bed90553';
DELETE FROM vendors WHERE id = '5cade85c-1e68-4236-b471-bce1bed90553';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Blue Corn Cafe & Bakery - Mesa', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Dessert/Bakery / Breakfast', 'cafe', 'Mesa Dr / Main St', 33.4148661, -111.83225041, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Bombolino (233 E Main St)
DELETE FROM discounts WHERE vendor_id = '68f778d8-76b6-4091-97c1-26efd5f56e8e';
DELETE FROM card_vendors WHERE vendor_id = '68f778d8-76b6-4091-97c1-26efd5f56e8e';
DELETE FROM vendors WHERE id = '68f778d8-76b6-4091-97c1-26efd5f56e8e';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Blue Corn Cafe & Bakery - Mesa', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Dessert/Bakery / Breakfast', 'cafe', 'Center / Main St', 33.4148661, -111.83225041, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Bosa Donuts - 101 North (101 N 1st Ave, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = '1293e708-eff9-4171-8cad-b57dd904f9e5';
DELETE FROM card_vendors WHERE vendor_id = '1293e708-eff9-4171-8cad-b57dd904f9e5';
DELETE FROM vendors WHERE id = '1293e708-eff9-4171-8cad-b57dd904f9e5';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Breakfast Club', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Breakfast & Brunch', 'restaurant', 'Downtown Phx Hub / 1st Ave', 33.44761363, -112.07347728, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Bosa Donuts - 101 North (101 N 1st Ave, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = 'c8a77f0a-51c6-42f0-b9b7-baf904391238';
DELETE FROM card_vendors WHERE vendor_id = 'c8a77f0a-51c6-42f0-b9b7-baf904391238';
DELETE FROM vendors WHERE id = 'c8a77f0a-51c6-42f0-b9b7-baf904391238';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Breakfast Club', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Breakfast & Brunch', 'restaurant', 'Downtown Phx Hub / Jefferson St', 33.44761363, -112.07347728, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Bosa Donuts - 101 North (101 N 1st Ave, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = '71c5b03f-1fe3-422b-b93d-c3290936d56a';
DELETE FROM card_vendors WHERE vendor_id = '71c5b03f-1fe3-422b-b93d-c3290936d56a';
DELETE FROM vendors WHERE id = '71c5b03f-1fe3-422b-b93d-c3290936d56a';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Breakfast Club', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Breakfast & Brunch', 'restaurant', 'Downtown Phx Hub / Washington St', 33.44761363, -112.07347728, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Bosa Donuts - 101 North (101 N 1st Ave, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = 'e1a21172-1d3e-41f7-bf6a-4d87196a0f37';
DELETE FROM card_vendors WHERE vendor_id = 'e1a21172-1d3e-41f7-bf6a-4d87196a0f37';
DELETE FROM vendors WHERE id = 'e1a21172-1d3e-41f7-bf6a-4d87196a0f37';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Breakfast Club', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Breakfast & Brunch', 'restaurant', 'Downtown Phx Hub / Central Ave', 33.44761363, -112.07347728, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Bosa Donuts - Summit at Copper Square (310 S 4th St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'e1b1a1e0-0844-4f0a-93ab-0487793ea765';
DELETE FROM card_vendors WHERE vendor_id = 'e1b1a1e0-0844-4f0a-93ab-0487793ea765';
DELETE FROM vendors WHERE id = 'e1b1a1e0-0844-4f0a-93ab-0487793ea765';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Breakfast Club', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Breakfast & Brunch', 'restaurant', 'Downtown Phx Hub / 1st Ave', 33.44761363, -112.07347728, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Bosa Donuts - Summit at Copper Square (310 S 4th St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '2344cb38-d30b-4d96-9073-420d12b747c3';
DELETE FROM card_vendors WHERE vendor_id = '2344cb38-d30b-4d96-9073-420d12b747c3';
DELETE FROM vendors WHERE id = '2344cb38-d30b-4d96-9073-420d12b747c3';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Breakfast Club', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Breakfast & Brunch', 'restaurant', 'Downtown Phx Hub / Central Ave', 33.44761363, -112.07347728, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Bosa Donuts - Summit at Copper Square (310 S 4th St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '726f06dc-52eb-4b13-ac13-0dc8c0d19b18';
DELETE FROM card_vendors WHERE vendor_id = '726f06dc-52eb-4b13-ac13-0dc8c0d19b18';
DELETE FROM vendors WHERE id = '726f06dc-52eb-4b13-ac13-0dc8c0d19b18';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Breakfast Club', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Breakfast & Brunch', 'restaurant', 'Downtown Phx Hub / Jefferson St', 33.44761363, -112.07347728, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Bosa Donuts - Summit at Copper Square (310 S 4th St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'e08be3c8-e538-4c94-9a46-946cee6064a4';
DELETE FROM card_vendors WHERE vendor_id = 'e08be3c8-e538-4c94-9a46-946cee6064a4';
DELETE FROM vendors WHERE id = 'e08be3c8-e538-4c94-9a46-946cee6064a4';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Breakfast Club', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Breakfast & Brunch', 'restaurant', 'Downtown Phx Hub / Washington St', 33.44761363, -112.07347728, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Brio Jewelry (414 S Mill Ave)
DELETE FROM discounts WHERE vendor_id = 'f6c67375-8b9b-4eb6-bd4c-a9d27fb7f399';
DELETE FROM card_vendors WHERE vendor_id = 'f6c67375-8b9b-4eb6-bd4c-a9d27fb7f399';
DELETE FROM vendors WHERE id = 'f6c67375-8b9b-4eb6-bd4c-a9d27fb7f399';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Venus Halo Jewelry Boutique', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Jewelry & Eyewear', 'boutique', 'Veterans Way / College Ave', 33.42981983, -111.94757192, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Brio Jewelry (414 S Mill Ave)
DELETE FROM discounts WHERE vendor_id = 'b8b7d38b-493c-4af2-9d31-e298377ab2cf';
DELETE FROM card_vendors WHERE vendor_id = 'b8b7d38b-493c-4af2-9d31-e298377ab2cf';
DELETE FROM vendors WHERE id = 'b8b7d38b-493c-4af2-9d31-e298377ab2cf';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Venus Halo Jewelry Boutique', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'jewelry', 'boutique', 'Mill Ave / 3rd St', 33.42981983, -111.94757192, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- C.A.S.A Cantina (5 E 6th St)
DELETE FROM discounts WHERE vendor_id = '5c7654a8-8fa4-4923-8d49-7045fa915f0a';
DELETE FROM card_vendors WHERE vendor_id = '5c7654a8-8fa4-4923-8d49-7045fa915f0a';
DELETE FROM vendors WHERE id = '5c7654a8-8fa4-4923-8d49-7045fa915f0a';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Loco Patron', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Mexican / Southwestern / Nightlife', 'bar', 'Veterans Way / College Ave', 33.42766170000001, -111.9402792, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- C.A.S.A Cantina (5 E 6th St)
DELETE FROM discounts WHERE vendor_id = '19f0aee4-d4d1-4bb7-9259-00de9e6a9a5e';
DELETE FROM card_vendors WHERE vendor_id = '19f0aee4-d4d1-4bb7-9259-00de9e6a9a5e';
DELETE FROM vendors WHERE id = '19f0aee4-d4d1-4bb7-9259-00de9e6a9a5e';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Loco Patron', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Mexican / Southwestern / Nightlife', 'bar', 'Mill Ave / 3rd St', 33.42766170000001, -111.9402792, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- C.A.S.A Tempe (15 E 6th St)
DELETE FROM discounts WHERE vendor_id = '63109b70-841a-42c1-8bd5-58a4dc4c9b17';
DELETE FROM card_vendors WHERE vendor_id = '63109b70-841a-42c1-8bd5-58a4dc4c9b17';
DELETE FROM vendors WHERE id = '63109b70-841a-42c1-8bd5-58a4dc4c9b17';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Chipotle Mexican Grill', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Bar & Grill / Mexican / Southwestern', 'bar', 'Mill Ave / 3rd St', 33.41790879, -111.94041241, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- C.A.S.A Tempe (15 E 6th St)
DELETE FROM discounts WHERE vendor_id = '17428f82-d1a0-4201-aa40-06026067587e';
DELETE FROM card_vendors WHERE vendor_id = '17428f82-d1a0-4201-aa40-06026067587e';
DELETE FROM vendors WHERE id = '17428f82-d1a0-4201-aa40-06026067587e';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Chipotle Mexican Grill', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Bar & Grill / Mexican / Southwestern', 'bar', 'Veterans Way / College Ave', 33.41790879, -111.94041241, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Café 36 (333 E Osborn Rd, Phoenix, AZ 85012)
DELETE FROM discounts WHERE vendor_id = '4598ed19-b616-45ef-848a-323f1628c311';
DELETE FROM card_vendors WHERE vendor_id = '4598ed19-b616-45ef-848a-323f1628c311';
DELETE FROM vendors WHERE id = '4598ed19-b616-45ef-848a-323f1628c311';
-- Caffe Boa Bistro and Wine Bar (398 S Mill Ave)
DELETE FROM discounts WHERE vendor_id = '15e95828-a590-4d2a-a682-694148718c62';
DELETE FROM card_vendors WHERE vendor_id = '15e95828-a590-4d2a-a682-694148718c62';
DELETE FROM vendors WHERE id = '15e95828-a590-4d2a-a682-694148718c62';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Daily Jam - Breakfast & Brunch Restaurant', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Italian / Fine Dining / Breakfast', 'restaurant', 'Veterans Way / College Ave', 33.427202, -111.9403482, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Callahan Automotive (255 W Main St, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = 'b179fd0b-2d76-48a9-9ddf-80d664ef2617';
DELETE FROM card_vendors WHERE vendor_id = 'b179fd0b-2d76-48a9-9ddf-80d664ef2617';
DELETE FROM vendors WHERE id = 'b179fd0b-2d76-48a9-9ddf-80d664ef2617';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Gil’s Auto Service Llc', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Auto Services', 'other', 'Country Club / Main St', 33.41366858, -111.84586768, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Callahan Automotive (255 W Main St, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '0aa9decb-e9e6-4950-a69b-8d2f1538b5bb';
DELETE FROM card_vendors WHERE vendor_id = '0aa9decb-e9e6-4950-a69b-8d2f1538b5bb';
DELETE FROM vendors WHERE id = '0aa9decb-e9e6-4950-a69b-8d2f1538b5bb';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Gil’s Auto Service Llc', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Auto Services', 'other', 'Center / Main St', 33.41366858, -111.84586768, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Camelback PHỞ (702 W Camelback Rd, Suite A1, Phoenix, AZ 85013)
DELETE FROM discounts WHERE vendor_id = 'f3772d94-cb37-4021-9d8e-494644cb0bad';
DELETE FROM card_vendors WHERE vendor_id = 'f3772d94-cb37-4021-9d8e-494644cb0bad';
DELETE FROM vendors WHERE id = 'f3772d94-cb37-4021-9d8e-494644cb0bad';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('PT PHO Express', 'Phoenix, Arizona 85013, United States', 'Phoenix, Arizona 85013, United States', 'Phoenix', 'Vietnamese', 'restaurant', '7th Ave / Camelback', 33.50984898, -112.08352998, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Carl's Jr. (10 N 24th St, Phoenix, AZ 85034)
DELETE FROM discounts WHERE vendor_id = '3bbfcddb-7c7e-4ef2-8e82-fee370f7b3b9';
DELETE FROM card_vendors WHERE vendor_id = '3bbfcddb-7c7e-4ef2-8e82-fee370f7b3b9';
DELETE FROM vendors WHERE id = '3bbfcddb-7c7e-4ef2-8e82-fee370f7b3b9';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('McDonald''s', 'Phoenix, Arizona 85034, United States', 'Phoenix, Arizona 85034, United States', 'Phoenix', 'Fast Food', 'restaurant', '24th St / Jefferson', 33.450111389160156, -112.02972412109376, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Carmen (640 S Mill Avenue)
DELETE FROM discounts WHERE vendor_id = '60930c90-3507-44ac-8eb4-cccd3af2145f';
DELETE FROM card_vendors WHERE vendor_id = '60930c90-3507-44ac-8eb4-cccd3af2145f';
DELETE FROM vendors WHERE id = '60930c90-3507-44ac-8eb4-cccd3af2145f';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Chipotle Mexican Grill', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Mexican / Southwestern / Nightlife', 'restaurant', 'Veterans Way / College Ave', 33.41790879, -111.94041241, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Carmen (640 S Mill Avenue)
DELETE FROM discounts WHERE vendor_id = '8eafbc8c-9f4a-4e06-829b-879803e62328';
DELETE FROM card_vendors WHERE vendor_id = '8eafbc8c-9f4a-4e06-829b-879803e62328';
DELETE FROM vendors WHERE id = '8eafbc8c-9f4a-4e06-829b-879803e62328';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Chipotle Mexican Grill', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Mexican / Southwestern / Nightlife', 'restaurant', 'Mill Ave / 3rd St', 33.41790879, -111.94041241, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Carnival of Illusion Theatre (100 N 1st St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '15293592-f088-4d33-ab00-c0a07bad4131';
DELETE FROM card_vendors WHERE vendor_id = '15293592-f088-4d33-ab00-c0a07bad4131';
DELETE FROM vendors WHERE id = '15293592-f088-4d33-ab00-c0a07bad4131';
-- Cartel Coffee Lab (1 N 1st St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'b0b87ad8-39f6-48f4-83db-18676569c100';
DELETE FROM card_vendors WHERE vendor_id = 'b0b87ad8-39f6-48f4-83db-18676569c100';
DELETE FROM vendors WHERE id = 'b0b87ad8-39f6-48f4-83db-18676569c100';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Press Coffee', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Coffee', 'cafe', '3rd St / Jefferson', 33.45154314, -112.07094959, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Cartel Coffee Lab (1 N 1st St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '82528f65-4e15-472a-b775-68dcbc8dacb7';
DELETE FROM card_vendors WHERE vendor_id = '82528f65-4e15-472a-b775-68dcbc8dacb7';
DELETE FROM vendors WHERE id = '82528f65-4e15-472a-b775-68dcbc8dacb7';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Press Coffee', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Coffee', 'cafe', 'Downtown Phx Hub / Central Ave', 33.45154314, -112.07094959, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Cartel Coffee Lab (1 N 1st St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'b365b8a5-decf-4948-ac2c-8e01ff80ef98';
DELETE FROM card_vendors WHERE vendor_id = 'b365b8a5-decf-4948-ac2c-8e01ff80ef98';
DELETE FROM vendors WHERE id = 'b365b8a5-decf-4948-ac2c-8e01ff80ef98';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Press Coffee', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Coffee', 'cafe', 'Lincoln / 1st Ave', 33.45154314, -112.07094959, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Cartel Coffee Lab (1 N 1st St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '5d6a8aab-8364-45fa-a465-ae6c7a0eaefa';
DELETE FROM card_vendors WHERE vendor_id = '5d6a8aab-8364-45fa-a465-ae6c7a0eaefa';
DELETE FROM vendors WHERE id = '5d6a8aab-8364-45fa-a465-ae6c7a0eaefa';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Press Coffee', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Coffee', 'cafe', '3rd St / Washington', 33.45154314, -112.07094959, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Cartel Roasting Co. (1 N 1st St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '5c923842-8077-4e05-9f45-2ef2da09e0e5';
DELETE FROM card_vendors WHERE vendor_id = '5c923842-8077-4e05-9f45-2ef2da09e0e5';
DELETE FROM vendors WHERE id = '5c923842-8077-4e05-9f45-2ef2da09e0e5';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Maleta Cafe', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Cafe, Coffee, & Tea', 'cafe', 'Downtown Phx Hub / Jefferson St', 33.4491965, -112.0716609, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Cartel Roasting Co. (1 N 1st St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'fd3b8fd5-a0f2-4762-b0e8-f42f9e628ead';
DELETE FROM card_vendors WHERE vendor_id = 'fd3b8fd5-a0f2-4762-b0e8-f42f9e628ead';
DELETE FROM vendors WHERE id = 'fd3b8fd5-a0f2-4762-b0e8-f42f9e628ead';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Maleta Cafe', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Cafe, Coffee, & Tea', 'cafe', 'Downtown Phx Hub / Washington St', 33.4491965, -112.0716609, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Cartel Roasting Co. (1 N 1st St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'a265982e-d893-43b6-ab04-dc6a70da507c';
DELETE FROM card_vendors WHERE vendor_id = 'a265982e-d893-43b6-ab04-dc6a70da507c';
DELETE FROM vendors WHERE id = 'a265982e-d893-43b6-ab04-dc6a70da507c';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Maleta Cafe', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Cafe, Coffee, & Tea', 'cafe', 'Downtown Phx Hub / Central Ave', 33.4491965, -112.0716609, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Cartel Roasting Co. (1 N 1st St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'b2c7b47a-4a0f-4664-83ee-19af6e09a11f';
DELETE FROM card_vendors WHERE vendor_id = 'b2c7b47a-4a0f-4664-83ee-19af6e09a11f';
DELETE FROM vendors WHERE id = 'b2c7b47a-4a0f-4664-83ee-19af6e09a11f';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Maleta Cafe', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Cafe, Coffee, & Tea', 'cafe', 'Downtown Phx Hub / 1st Ave', 33.4491965, -112.0716609, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Casa Rivas Mexican Food & Mariscos (1352 E Broadway Rd, Mesa, AZ 85204)
DELETE FROM discounts WHERE vendor_id = 'f4b41d40-d9ae-46e1-b0b4-3ed981b2c106';
DELETE FROM card_vendors WHERE vendor_id = 'f4b41d40-d9ae-46e1-b0b4-3ed981b2c106';
DELETE FROM vendors WHERE id = 'f4b41d40-d9ae-46e1-b0b4-3ed981b2c106';
-- Cellular's Alexander (60 S Mesa Dr, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = '4bf78626-7c55-4c6f-a7ce-548f1ef398bf';
DELETE FROM card_vendors WHERE vendor_id = '4bf78626-7c55-4c6f-a7ce-548f1ef398bf';
DELETE FROM vendors WHERE id = '4bf78626-7c55-4c6f-a7ce-548f1ef398bf';
-- Cellular's Alexander (60 S Mesa Dr, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = 'a2ccc3d7-e583-44a2-83d2-3e3a692b99b7';
DELETE FROM card_vendors WHERE vendor_id = 'a2ccc3d7-e583-44a2-83d2-3e3a692b99b7';
DELETE FROM vendors WHERE id = 'a2ccc3d7-e583-44a2-83d2-3e3a692b99b7';
-- Central Barber Shop (5026 N Central Ave)
DELETE FROM discounts WHERE vendor_id = 'e13a05eb-93cc-48cf-a8a4-5853ecf5b42e';
DELETE FROM card_vendors WHERE vendor_id = 'e13a05eb-93cc-48cf-a8a4-5853ecf5b42e';
DELETE FROM vendors WHERE id = 'e13a05eb-93cc-48cf-a8a4-5853ecf5b42e';
-- Central Records Hi-Fi Cafe (824 N Central Ave, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '996946d9-173a-47f1-8312-dab1814e92e6';
DELETE FROM card_vendors WHERE vendor_id = '996946d9-173a-47f1-8312-dab1814e92e6';
DELETE FROM vendors WHERE id = '996946d9-173a-47f1-8312-dab1814e92e6';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('PHX Cat Cafe- Online Reservations Required', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Cafe', 'cafe', 'Downtown Phx Hub / Washington St', 33.4575432, -112.071597, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Céntrico (101 N 1st Ave, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = 'f5fe8dfe-4213-4d03-8d0b-65ddb50d8ff5';
DELETE FROM card_vendors WHERE vendor_id = 'f5fe8dfe-4213-4d03-8d0b-65ddb50d8ff5';
DELETE FROM vendors WHERE id = 'f5fe8dfe-4213-4d03-8d0b-65ddb50d8ff5';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Chipotle Mexican Grill', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Mexican', 'restaurant', 'Jefferson / 1st Ave', 33.44805482, -112.07469111, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Céntrico (202 N Central Ave, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '6f543204-0197-46bb-8c0f-67d648bb0b96';
DELETE FROM card_vendors WHERE vendor_id = '6f543204-0197-46bb-8c0f-67d648bb0b96';
DELETE FROM vendors WHERE id = '6f543204-0197-46bb-8c0f-67d648bb0b96';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Chipotle Mexican Grill', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Mexican', 'restaurant', 'Van Buren / 1st Ave', 33.44805482, -112.07469111, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Céntrico (101 N 1st Ave, Suite 110)
DELETE FROM discounts WHERE vendor_id = 'c838d4a6-4d9f-4413-90c9-bcee1c44a0d7';
DELETE FROM card_vendors WHERE vendor_id = 'c838d4a6-4d9f-4413-90c9-bcee1c44a0d7';
DELETE FROM vendors WHERE id = 'c838d4a6-4d9f-4413-90c9-bcee1c44a0d7';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Chipotle Mexican Grill', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Mexican', 'restaurant', 'Downtown Phx Hub / Central Ave', 33.44805482, -112.07469111, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Céntrico (101 N 1st Ave, Suite 110)
DELETE FROM discounts WHERE vendor_id = 'a139f5f5-e193-4345-af67-378f7710e96f';
DELETE FROM card_vendors WHERE vendor_id = 'a139f5f5-e193-4345-af67-378f7710e96f';
DELETE FROM vendors WHERE id = 'a139f5f5-e193-4345-af67-378f7710e96f';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Chipotle Mexican Grill', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Mexican', 'restaurant', 'Downtown Phx Hub / 1st Ave', 33.44805482, -112.07469111, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Céntrico (101 N 1st Ave, Suite 110)
DELETE FROM discounts WHERE vendor_id = 'dc2755c2-e9ae-4dcd-8b99-2b1570ad5541';
DELETE FROM card_vendors WHERE vendor_id = 'dc2755c2-e9ae-4dcd-8b99-2b1570ad5541';
DELETE FROM vendors WHERE id = 'dc2755c2-e9ae-4dcd-8b99-2b1570ad5541';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Chipotle Mexican Grill', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Mexican', 'restaurant', 'Downtown Phx Hub / Jefferson St', 33.44805482, -112.07469111, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Céntrico (101 N 1st Ave, Suite 110)
DELETE FROM discounts WHERE vendor_id = 'b3d2039d-5450-4af0-90ba-3f01d021e7c5';
DELETE FROM card_vendors WHERE vendor_id = 'b3d2039d-5450-4af0-90ba-3f01d021e7c5';
DELETE FROM vendors WHERE id = 'b3d2039d-5450-4af0-90ba-3f01d021e7c5';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Chipotle Mexican Grill', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Mexican', 'restaurant', 'Downtown Phx Hub / Washington St', 33.44805482, -112.07469111, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Century Link (25 W Pepper Place, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '41864d15-0d0a-4e80-a356-37fdd6e89308';
DELETE FROM card_vendors WHERE vendor_id = '41864d15-0d0a-4e80-a356-37fdd6e89308';
DELETE FROM vendors WHERE id = '41864d15-0d0a-4e80-a356-37fdd6e89308';
-- Century Link (25 W Pepper Place, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = 'f45d532e-2753-4c26-80cc-2c7e8969cf78';
DELETE FROM card_vendors WHERE vendor_id = 'f45d532e-2753-4c26-80cc-2c7e8969cf78';
DELETE FROM vendors WHERE id = 'f45d532e-2753-4c26-80cc-2c7e8969cf78';
-- Chambers (705 N 1st St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'a216869f-7fd4-431d-9cfb-586f1076eb1b';
DELETE FROM card_vendors WHERE vendor_id = 'a216869f-7fd4-431d-9cfb-586f1076eb1b';
DELETE FROM vendors WHERE id = 'a216869f-7fd4-431d-9cfb-586f1076eb1b';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Red Light District Bar & Lounge', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bar / whiskey lounge', 'bar', 'Van Buren / 1st Ave', 33.44951648, -112.07406969, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Chambers Bohemian Whiskey Lounge & Kitchen (705 N 1st St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'b3b31b81-3ed8-440e-94ad-fa18287929da';
DELETE FROM card_vendors WHERE vendor_id = 'b3b31b81-3ed8-440e-94ad-fa18287929da';
DELETE FROM vendors WHERE id = 'b3b31b81-3ed8-440e-94ad-fa18287929da';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Cobra Arcade Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bars & Breweries', 'bar', 'Downtown Phx Hub / Washington St', 33.45683558, -112.07100936, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Chau Bella Nails (960 W University Dr #112)
DELETE FROM discounts WHERE vendor_id = '4507acff-bda9-4022-8bc0-b8a41a490463';
DELETE FROM card_vendors WHERE vendor_id = '4507acff-bda9-4022-8bc0-b8a41a490463';
DELETE FROM vendors WHERE id = '4507acff-bda9-4022-8bc0-b8a41a490463';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Glowvia Nails', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Phoenix', 'Nails', 'beauty', 'University Dr / Rural Rd', 33.42261783, -111.95133612, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Chipotle - CityScape (11 W Washington St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = 'f46e33b4-801d-4b11-8549-ab9549ce84d8';
DELETE FROM card_vendors WHERE vendor_id = 'f46e33b4-801d-4b11-8549-ab9549ce84d8';
DELETE FROM vendors WHERE id = 'f46e33b4-801d-4b11-8549-ab9549ce84d8';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mancuso''s Restaurant', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Fast-Casual', 'restaurant', 'Downtown Phx Hub / Central Ave', 33.44800627, -112.07051868, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Chipotle - CityScape (11 W Washington St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = 'f45e9ef6-9c59-469c-ab41-b5f2bb179d3e';
DELETE FROM card_vendors WHERE vendor_id = 'f45e9ef6-9c59-469c-ab41-b5f2bb179d3e';
DELETE FROM vendors WHERE id = 'f45e9ef6-9c59-469c-ab41-b5f2bb179d3e';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mancuso''s Restaurant', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Fast-Casual', 'restaurant', 'Downtown Phx Hub / Jefferson St', 33.44800627, -112.07051868, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Chipotle - CityScape (11 W Washington St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = '87a977a3-a401-4d54-a014-9e5a6c04e005';
DELETE FROM card_vendors WHERE vendor_id = '87a977a3-a401-4d54-a014-9e5a6c04e005';
DELETE FROM vendors WHERE id = '87a977a3-a401-4d54-a014-9e5a6c04e005';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mancuso''s Restaurant', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Fast-Casual', 'restaurant', 'Downtown Phx Hub / Washington St', 33.44800627, -112.07051868, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Chipotle - CityScape (11 W Washington St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = 'f7beaf9d-4eb5-4132-b6fc-909009846b69';
DELETE FROM card_vendors WHERE vendor_id = 'f7beaf9d-4eb5-4132-b6fc-909009846b69';
DELETE FROM vendors WHERE id = 'f7beaf9d-4eb5-4132-b6fc-909009846b69';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mancuso''s Restaurant', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Fast-Casual', 'restaurant', 'Downtown Phx Hub / 1st Ave', 33.44800627, -112.07051868, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Chocolate Bash (455 N 3rd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'c33aa840-7e09-4922-894b-3e8da8775c1b';
DELETE FROM card_vendors WHERE vendor_id = 'c33aa840-7e09-4922-894b-3e8da8775c1b';
DELETE FROM vendors WHERE id = 'c33aa840-7e09-4922-894b-3e8da8775c1b';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Insomnia Cookies', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Dessert', 'cafe', 'Downtown Phx Hub / Washington St', 33.44809109, -112.07274793, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Chocolate Bash (455 N 3rd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'bf15d49f-3acf-4f9c-9b52-9b1d25c43c9a';
DELETE FROM card_vendors WHERE vendor_id = 'bf15d49f-3acf-4f9c-9b52-9b1d25c43c9a';
DELETE FROM vendors WHERE id = 'bf15d49f-3acf-4f9c-9b52-9b1d25c43c9a';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Insomnia Cookies', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Dessert', 'cafe', 'Downtown Phx Hub / Central Ave', 33.44809109, -112.07274793, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Chocolate Bash (455 N 3rd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '7fd4123d-61c4-433e-abd4-cc4a8a0bd44a';
DELETE FROM card_vendors WHERE vendor_id = '7fd4123d-61c4-433e-abd4-cc4a8a0bd44a';
DELETE FROM vendors WHERE id = '7fd4123d-61c4-433e-abd4-cc4a8a0bd44a';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Insomnia Cookies', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Dessert', 'cafe', 'Downtown Phx Hub / 1st Ave', 33.44809109, -112.07274793, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Chocolate Bash (455 N 3rd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'd46b8efc-9d0a-4097-a16a-b9d2f822a4c9';
DELETE FROM card_vendors WHERE vendor_id = 'd46b8efc-9d0a-4097-a16a-b9d2f822a4c9';
DELETE FROM vendors WHERE id = 'd46b8efc-9d0a-4097-a16a-b9d2f822a4c9';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Insomnia Cookies', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Dessert', 'cafe', 'Downtown Phx Hub / Jefferson St', 33.44809109, -112.07274793, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Chuck Box (202 E University Dr, Tempe, AZ 85281)
DELETE FROM discounts WHERE vendor_id = '8e80f8bf-8fac-43b6-b984-54e0588a975a';
DELETE FROM card_vendors WHERE vendor_id = '8e80f8bf-8fac-43b6-b984-54e0588a975a';
DELETE FROM vendors WHERE id = '8e80f8bf-8fac-43b6-b984-54e0588a975a';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Low Key Piano Bar', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Bar & Grill / American', 'bar', 'Mill Ave / 3rd St', 33.42528744, -111.93985307, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Chuck Box (202 E University Dr, Tempe, AZ 85281)
DELETE FROM discounts WHERE vendor_id = '4ef820ff-1bfb-4401-8afb-6bd2b5c28cf3';
DELETE FROM card_vendors WHERE vendor_id = '4ef820ff-1bfb-4401-8afb-6bd2b5c28cf3';
DELETE FROM vendors WHERE id = '4ef820ff-1bfb-4401-8afb-6bd2b5c28cf3';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Low Key Piano Bar', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Bar & Grill / American', 'bar', 'Veterans Way / College Ave', 33.42528744, -111.93985307, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Cirino’s Pizza (144 S Mesa Dr, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '73da727b-42a2-4d7a-a1b1-a38b07e23c74';
DELETE FROM card_vendors WHERE vendor_id = '73da727b-42a2-4d7a-a1b1-a38b07e23c74';
DELETE FROM vendors WHERE id = '73da727b-42a2-4d7a-a1b1-a38b07e23c74';
-- Cirino’s Pizza (144 S Mesa Dr, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '21cbb774-1dc8-4a23-883b-9a2c394933db';
DELETE FROM card_vendors WHERE vendor_id = '21cbb774-1dc8-4a23-883b-9a2c394933db';
DELETE FROM vendors WHERE id = '21cbb774-1dc8-4a23-883b-9a2c394933db';
-- City Cafe - ASU Downtown (411 N Central Ave, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '2a96afca-a842-4349-a853-7cc1f0dd5627';
DELETE FROM card_vendors WHERE vendor_id = '2a96afca-a842-4349-a853-7cc1f0dd5627';
DELETE FROM vendors WHERE id = '2a96afca-a842-4349-a853-7cc1f0dd5627';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Songbird Coffee & Tea House', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Cafe, Coffee, & Tea', 'cafe', 'Downtown Phx Hub / 1st Ave', 33.45706205, -112.07014774, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- City Cafe - ASU Downtown (411 N Central Ave, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'cb660d23-32ec-4dc8-b7d3-ea612cceceb7';
DELETE FROM card_vendors WHERE vendor_id = 'cb660d23-32ec-4dc8-b7d3-ea612cceceb7';
DELETE FROM vendors WHERE id = 'cb660d23-32ec-4dc8-b7d3-ea612cceceb7';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Songbird Coffee & Tea House', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Cafe, Coffee, & Tea', 'cafe', 'Downtown Phx Hub / Central Ave', 33.45706205, -112.07014774, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- City Cafe - ASU Downtown (411 N Central Ave, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'b8159600-4765-4394-bb79-48327a5c7f63';
DELETE FROM card_vendors WHERE vendor_id = 'b8159600-4765-4394-bb79-48327a5c7f63';
DELETE FROM vendors WHERE id = 'b8159600-4765-4394-bb79-48327a5c7f63';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Songbird Coffee & Tea House', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Cafe, Coffee, & Tea', 'cafe', 'Downtown Phx Hub / Washington St', 33.45706205, -112.07014774, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- City Cafe - ASU Downtown (411 N Central Ave, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '602196f4-3ff7-4313-aafa-4568f8763105';
DELETE FROM card_vendors WHERE vendor_id = '602196f4-3ff7-4313-aafa-4568f8763105';
DELETE FROM vendors WHERE id = '602196f4-3ff7-4313-aafa-4568f8763105';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Songbird Coffee & Tea House', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Cafe, Coffee, & Tea', 'cafe', 'Downtown Phx Hub / Jefferson St', 33.45706205, -112.07014774, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Claw Zone (Mekong Plaza)
DELETE FROM discounts WHERE vendor_id = 'f7859be8-cb43-4f27-8c63-9610e65d4a09';
DELETE FROM card_vendors WHERE vendor_id = 'f7859be8-cb43-4f27-8c63-9610e65d4a09';
DELETE FROM vendors WHERE id = 'f7859be8-cb43-4f27-8c63-9610e65d4a09';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Level 1 Arcade Bar', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'arcade/claw machines/collectibles', 'other', 'Sycamore / Main St', 33.41545014, -111.83333541, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Cloud Studio (Mekong Plaza)
DELETE FROM discounts WHERE vendor_id = '4232f9f5-05c5-4046-b793-95be7a72c6fc';
DELETE FROM card_vendors WHERE vendor_id = '4232f9f5-05c5-4046-b793-95be7a72c6fc';
DELETE FROM vendors WHERE id = '4232f9f5-05c5-4046-b793-95be7a72c6fc';
-- Cocina 10 (308 N 2nd Ave, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '1e454261-d506-43f6-a423-dfe57100b875';
DELETE FROM card_vendors WHERE vendor_id = '1e454261-d506-43f6-a423-dfe57100b875';
DELETE FROM vendors WHERE id = '1e454261-d506-43f6-a423-dfe57100b875';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Chipotle Mexican Grill', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Mexican', 'restaurant', 'Van Buren / Central Ave', 33.44805482, -112.07469111, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Cocina 10 (308 N 2nd Ave, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = '6ac88e6f-b8d5-41ac-bfb1-7695d6b89648';
DELETE FROM card_vendors WHERE vendor_id = '6ac88e6f-b8d5-41ac-bfb1-7695d6b89648';
DELETE FROM vendors WHERE id = '6ac88e6f-b8d5-41ac-bfb1-7695d6b89648';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Chipotle Mexican Grill', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Mexican', 'restaurant', 'Van Buren / 1st Ave', 33.44805482, -112.07469111, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Cold Beer & Cheeseburgers (401 E Jefferson St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '324b62fa-d7b7-44aa-97d2-ff9b1fc879f8';
DELETE FROM card_vendors WHERE vendor_id = '324b62fa-d7b7-44aa-97d2-ff9b1fc879f8';
DELETE FROM vendors WHERE id = '324b62fa-d7b7-44aa-97d2-ff9b1fc879f8';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Huss Brewing Downtown PHX Brewpub TOGO', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bars & Breweries', 'bar', 'Downtown Phx Hub / Central Ave', 33.45031639, -112.07040116, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Cold Beer & Cheeseburgers (401 E Jefferson St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '1d1290fc-09c9-494f-b88f-81a59da3f547';
DELETE FROM card_vendors WHERE vendor_id = '1d1290fc-09c9-494f-b88f-81a59da3f547';
DELETE FROM vendors WHERE id = '1d1290fc-09c9-494f-b88f-81a59da3f547';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Huss Brewing Downtown PHX Brewpub TOGO', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bars & Breweries', 'bar', 'Downtown Phx Hub / Washington St', 33.45031639, -112.07040116, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Cold Beer & Cheeseburgers (401 E Jefferson St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'efc47519-4168-4566-aef8-7137c7666d93';
DELETE FROM card_vendors WHERE vendor_id = 'efc47519-4168-4566-aef8-7137c7666d93';
DELETE FROM vendors WHERE id = 'efc47519-4168-4566-aef8-7137c7666d93';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Huss Brewing Downtown PHX Brewpub TOGO', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bars & Breweries', 'bar', 'Downtown Phx Hub / Jefferson St', 33.45031639, -112.07040116, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Cold Beers & Cheeseburgers (401 E Jefferson St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'd533f6dc-ac1b-4826-8de7-5f069689109f';
DELETE FROM card_vendors WHERE vendor_id = 'd533f6dc-ac1b-4826-8de7-5f069689109f';
DELETE FROM vendors WHERE id = 'd533f6dc-ac1b-4826-8de7-5f069689109f';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('The Arrogant Butcher', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'American / burgers', 'restaurant', 'Lincoln / 1st Ave', 33.44735146, -112.0728346, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Comerica Bank (1 N Central Ave, Suite 110)
DELETE FROM discounts WHERE vendor_id = 'cc93dd60-8577-4148-827f-b7f117dbf1ae';
DELETE FROM card_vendors WHERE vendor_id = 'cc93dd60-8577-4148-827f-b7f117dbf1ae';
DELETE FROM vendors WHERE id = 'cc93dd60-8577-4148-827f-b7f117dbf1ae';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Chase Bank', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Banks', 'other', 'Washington / Central Ave', 33.4481727, -112.0722674, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Compass Arizona Grill (122 N 2nd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '76178804-27c9-42c5-9dd0-dd88c6e405a9';
DELETE FROM card_vendors WHERE vendor_id = '76178804-27c9-42c5-9dd0-dd88c6e405a9';
DELETE FROM vendors WHERE id = '76178804-27c9-42c5-9dd0-dd88c6e405a9';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('The Arrogant Butcher', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'American / revolving rooftop', 'restaurant', '3rd St / Washington', 33.44735146, -112.0728346, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Compass Arizona Grill (122 N 2nd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'a808627f-a79a-4afe-ac69-3dac0cae48c0';
DELETE FROM card_vendors WHERE vendor_id = 'a808627f-a79a-4afe-ac69-3dac0cae48c0';
DELETE FROM vendors WHERE id = 'a808627f-a79a-4afe-ac69-3dac0cae48c0';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('The Arrogant Butcher', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'American / revolving rooftop', 'restaurant', '3rd St / Jefferson', 33.44735146, -112.0728346, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Compass Arizona Grill (122 N 2nd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '2b180463-5d87-43cd-9578-f7beaff9a58c';
DELETE FROM card_vendors WHERE vendor_id = '2b180463-5d87-43cd-9578-f7beaff9a58c';
DELETE FROM vendors WHERE id = '2b180463-5d87-43cd-9578-f7beaff9a58c';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('The Arrogant Butcher', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'American / revolving rooftop', 'restaurant', 'Downtown Phx Hub / Central Ave', 33.44735146, -112.0728346, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Conceptually Social Catering (917 E Jackson St, Phoenix, AZ 85034)
DELETE FROM discounts WHERE vendor_id = 'c5b8429c-cdca-46ca-9953-8f010d761b33';
DELETE FROM card_vendors WHERE vendor_id = 'c5b8429c-cdca-46ca-9953-8f010d761b33';
DELETE FROM vendors WHERE id = 'c5b8429c-cdca-46ca-9953-8f010d761b33';
-- Cornerstone (920–970 S Rural Rd, Tempe)
DELETE FROM discounts WHERE vendor_id = 'af163b7d-5a78-479e-a830-7d0290ed9768';
DELETE FROM card_vendors WHERE vendor_id = 'af163b7d-5a78-479e-a830-7d0290ed9768';
DELETE FROM vendors WHERE id = 'af163b7d-5a78-479e-a830-7d0290ed9768';
-- Cornish Pasty Co. (7 W Monroe St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = 'b666c39c-7956-4b17-9260-39924f562a52';
DELETE FROM card_vendors WHERE vendor_id = 'b666c39c-7956-4b17-9260-39924f562a52';
DELETE FROM vendors WHERE id = 'b666c39c-7956-4b17-9260-39924f562a52';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('The Kettle Black Kitchen & Pub', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'British', 'restaurant', 'Van Buren / Central Ave', 33.44859852, -112.07233212, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Cornish Pasty Co. (7 W Monroe St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = '25930909-c75a-455d-b1fa-03531af91556';
DELETE FROM card_vendors WHERE vendor_id = '25930909-c75a-455d-b1fa-03531af91556';
DELETE FROM vendors WHERE id = '25930909-c75a-455d-b1fa-03531af91556';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('The Kettle Black Kitchen & Pub', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bar', 'restaurant', 'Downtown Phx Hub / 1st Ave', 33.44859852, -112.07233212, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Cornish Pasty Co. (425 S Mill Ave #111, Tempe, AZ 85281)
DELETE FROM discounts WHERE vendor_id = '5d3ae717-1db4-48a5-8037-04e60caad63b';
DELETE FROM card_vendors WHERE vendor_id = '5d3ae717-1db4-48a5-8037-04e60caad63b';
DELETE FROM vendors WHERE id = '5d3ae717-1db4-48a5-8037-04e60caad63b';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Culinary Dropout', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'British pub / pasties / full bar', 'restaurant', 'Mill Ave / 3rd St', 33.42869353, -111.94402648, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Cornish Pasty Co. (425 S Mill Avenue)
DELETE FROM discounts WHERE vendor_id = 'e1efe529-823a-4f19-a9ba-6512d785d684';
DELETE FROM card_vendors WHERE vendor_id = 'e1efe529-823a-4f19-a9ba-6512d785d684';
DELETE FROM vendors WHERE id = 'e1efe529-823a-4f19-a9ba-6512d785d684';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Culinary Dropout', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'American', 'restaurant', 'Veterans Way / College Ave', 33.42869353, -111.94402648, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Cornish Pasty Co. (7 W Monroe St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = '5c4672ca-2851-4ddd-ba10-1c593c5ed5e2';
DELETE FROM card_vendors WHERE vendor_id = '5c4672ca-2851-4ddd-ba10-1c593c5ed5e2';
DELETE FROM vendors WHERE id = '5c4672ca-2851-4ddd-ba10-1c593c5ed5e2';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('The Kettle Black Kitchen & Pub', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'British / pub', 'restaurant', 'Downtown Phx Hub / Washington St', 33.44859852, -112.07233212, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Cornish Pasty Co. (7 W Monroe St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = 'ed4c6111-a88c-4b11-b11b-69d883b7d7af';
DELETE FROM card_vendors WHERE vendor_id = 'ed4c6111-a88c-4b11-b11b-69d883b7d7af';
DELETE FROM vendors WHERE id = 'ed4c6111-a88c-4b11-b11b-69d883b7d7af';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('The Kettle Black Kitchen & Pub', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'British / pub', 'restaurant', '3rd St / Jefferson', 33.44859852, -112.07233212, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Cornish Pasty Co. (7 W Monroe St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = 'ab56d205-8eca-48e1-aea1-2b0b10752091';
DELETE FROM card_vendors WHERE vendor_id = 'ab56d205-8eca-48e1-aea1-2b0b10752091';
DELETE FROM vendors WHERE id = 'ab56d205-8eca-48e1-aea1-2b0b10752091';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('The Kettle Black Kitchen & Pub', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'British / pub', 'restaurant', '3rd St / Washington', 33.44859852, -112.07233212, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Cornish Pasty Co. (7 W Monroe St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = 'ba5591ec-e7f4-4bb7-b513-eb417ee8965a';
DELETE FROM card_vendors WHERE vendor_id = 'ba5591ec-e7f4-4bb7-b513-eb417ee8965a';
DELETE FROM vendors WHERE id = 'ba5591ec-e7f4-4bb7-b513-eb417ee8965a';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('The Kettle Black Kitchen & Pub', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bar', 'restaurant', 'Downtown Phx Hub / Jefferson St', 33.44859852, -112.07233212, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Cornish Pasty Co. (7 W Monroe St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = '80e1bf5b-c48a-4f01-b308-54b22d0fc0d1';
DELETE FROM card_vendors WHERE vendor_id = '80e1bf5b-c48a-4f01-b308-54b22d0fc0d1';
DELETE FROM vendors WHERE id = '80e1bf5b-c48a-4f01-b308-54b22d0fc0d1';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('The Kettle Black Kitchen & Pub', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bar', 'restaurant', 'Downtown Phx Hub / Central Ave', 33.44859852, -112.07233212, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Cornish Pasty Co. (7 W Monroe St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = '14d0b8d4-bb84-4f1b-86cd-db8ebb39010e';
DELETE FROM card_vendors WHERE vendor_id = '14d0b8d4-bb84-4f1b-86cd-db8ebb39010e';
DELETE FROM vendors WHERE id = '14d0b8d4-bb84-4f1b-86cd-db8ebb39010e';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('The Kettle Black Kitchen & Pub', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'British / pub', 'restaurant', 'Van Buren / 1st Ave', 33.44859852, -112.07233212, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- CP Peixoto Coffee & Chaconne Pâtisserie (850 N 5th St, Suite 120)
DELETE FROM discounts WHERE vendor_id = '3c5b90cd-46b7-4fa2-89a2-ce552bab92e5';
DELETE FROM card_vendors WHERE vendor_id = '3c5b90cd-46b7-4fa2-89a2-ce552bab92e5';
DELETE FROM vendors WHERE id = '3c5b90cd-46b7-4fa2-89a2-ce552bab92e5';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Songbird Coffee & Tea House', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Cafe, Coffee, & Tea', 'cafe', 'Downtown Phx Hub / Washington St', 33.45706205, -112.07014774, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- CRUST Italian American Fusion (100 N 3rd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '3f7d44f1-91b2-4955-bf46-a8203a153e7c';
DELETE FROM card_vendors WHERE vendor_id = '3f7d44f1-91b2-4955-bf46-a8203a153e7c';
DELETE FROM vendors WHERE id = '3f7d44f1-91b2-4955-bf46-a8203a153e7c';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Rosso Italian', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Italian', 'restaurant', 'Downtown Phx Hub / 1st Ave', 33.44753599, -112.0726718, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- CRUST Italian American Fusion (100 N 3rd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'e29a79d4-d797-4b29-b0a4-608a88bc6356';
DELETE FROM card_vendors WHERE vendor_id = 'e29a79d4-d797-4b29-b0a4-608a88bc6356';
DELETE FROM vendors WHERE id = 'e29a79d4-d797-4b29-b0a4-608a88bc6356';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Rosso Italian', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Italian', 'restaurant', 'Downtown Phx Hub / Central Ave', 33.44753599, -112.0726718, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- CRUST Italian American Fusion (100 N 3rd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '34961bbd-aa08-44c0-83f6-e58b180e2783';
DELETE FROM card_vendors WHERE vendor_id = '34961bbd-aa08-44c0-83f6-e58b180e2783';
DELETE FROM vendors WHERE id = '34961bbd-aa08-44c0-83f6-e58b180e2783';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Rosso Italian', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Italian', 'restaurant', 'Downtown Phx Hub / Washington St', 33.44753599, -112.0726718, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- CRUST Italian American Fusion (100 N 3rd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '8a1866c9-e0e5-4ba5-8972-e111fe83f734';
DELETE FROM card_vendors WHERE vendor_id = '8a1866c9-e0e5-4ba5-8972-e111fe83f734';
DELETE FROM vendors WHERE id = '8a1866c9-e0e5-4ba5-8972-e111fe83f734';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Rosso Italian', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Italian', 'restaurant', 'Downtown Phx Hub / Jefferson St', 33.44753599, -112.0726718, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- D-backs Team Shop - Chase Field (401 E Jefferson St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '0898300c-c50a-435b-98bf-b9982015c4bc';
DELETE FROM card_vendors WHERE vendor_id = '0898300c-c50a-435b-98bf-b9982015c4bc';
DELETE FROM vendors WHERE id = '0898300c-c50a-435b-98bf-b9982015c4bc';
-- D-backs Team Shop - Chase Field (401 E Jefferson St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '7d722d84-698f-45b2-b35b-a0f531ddf574';
DELETE FROM card_vendors WHERE vendor_id = '7d722d84-698f-45b2-b35b-a0f531ddf574';
DELETE FROM vendors WHERE id = '7d722d84-698f-45b2-b35b-a0f531ddf574';
-- D-backs Team Shop - Chase Field (401 E Jefferson St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'c6893439-06dc-4697-ab3a-110ded6f3fe5';
DELETE FROM card_vendors WHERE vendor_id = 'c6893439-06dc-4697-ab3a-110ded6f3fe5';
DELETE FROM vendors WHERE id = 'c6893439-06dc-4697-ab3a-110ded6f3fe5';
-- Damon's Barber Shop (115 W 6th St #125)
DELETE FROM discounts WHERE vendor_id = '97a2b2bd-3832-4f87-bea4-a48dee741491';
DELETE FROM card_vendors WHERE vendor_id = '97a2b2bd-3832-4f87-bea4-a48dee741491';
DELETE FROM vendors WHERE id = '97a2b2bd-3832-4f87-bea4-a48dee741491';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Top Tier Barber Studio', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Phoenix', 'Barber', 'beauty', 'Mill Ave / 3rd St', 33.42423347, -111.94183227, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Dan's Barber Shop (323 N Gilbert Rd #113)
DELETE FROM discounts WHERE vendor_id = 'e38ec503-59a9-4c25-8f68-dd7ccffaf5ef';
DELETE FROM card_vendors WHERE vendor_id = 'e38ec503-59a9-4c25-8f68-dd7ccffaf5ef';
DELETE FROM vendors WHERE id = 'e38ec503-59a9-4c25-8f68-dd7ccffaf5ef';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Palenque barbershop', 'Mesa, Arizona 85203, United States', 'Mesa, Arizona 85203, United States', 'Phoenix', 'Barber', 'beauty', 'Gilbert Rd / Main St', 33.42153369, -111.78774348, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Danelly Barber & Salon (62 S Mesa Dr, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = 'b284d727-6ef7-446f-b3e5-57f04bc4d8a3';
DELETE FROM card_vendors WHERE vendor_id = 'b284d727-6ef7-446f-b3e5-57f04bc4d8a3';
DELETE FROM vendors WHERE id = 'b284d727-6ef7-446f-b3e5-57f04bc4d8a3';
-- Danelly Barber & Salon (62 S Mesa Dr, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = '6b91201e-c500-417b-b62a-028dc00766fa';
DELETE FROM card_vendors WHERE vendor_id = '6b91201e-c500-417b-b62a-028dc00766fa';
DELETE FROM vendors WHERE id = '6b91201e-c500-417b-b62a-028dc00766fa';
-- David Birdsell, CPA (216 N Center St, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '53823b09-53ce-45e1-a917-783e61ebde3f';
DELETE FROM card_vendors WHERE vendor_id = '53823b09-53ce-45e1-a917-783e61ebde3f';
DELETE FROM vendors WHERE id = '53823b09-53ce-45e1-a917-783e61ebde3f';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Kash Legal Group', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Finance & Legal', 'other', 'Center / Main St', 33.41530287, -111.83466235, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Debbie Ericksen Art (101 W Main St, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = '84e110c2-aac9-447b-91c7-bc4343993859';
DELETE FROM card_vendors WHERE vendor_id = '84e110c2-aac9-447b-91c7-bc4343993859';
DELETE FROM vendors WHERE id = '84e110c2-aac9-447b-91c7-bc4343993859';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mesa Arts Center', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Art', 'other', 'Center / Main St', 33.414398193359375, -111.830078125, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Debbie Ericksen Art (101 W Main St, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = '1add3c08-7310-42e3-aa6b-6411d2617ae7';
DELETE FROM card_vendors WHERE vendor_id = '1add3c08-7310-42e3-aa6b-6411d2617ae7';
DELETE FROM vendors WHERE id = '1add3c08-7310-42e3-aa6b-6411d2617ae7';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mesa Arts Center', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Art', 'other', 'Country Club / Main St', 33.414398193359375, -111.830078125, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Delhi Palace (933 E University Dr, Tempe, AZ 85281)
DELETE FROM discounts WHERE vendor_id = 'b1223daf-def3-4b2b-88e4-78b14dcf00a8';
DELETE FROM card_vendors WHERE vendor_id = 'b1223daf-def3-4b2b-88e4-78b14dcf00a8';
DELETE FROM vendors WHERE id = 'b1223daf-def3-4b2b-88e4-78b14dcf00a8';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Chutneys Indian Express', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Indian / Pakistani', 'restaurant', 'University Dr / Rural Rd', 33.41453768, -111.92511096, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Department of Child Services (1 N Macdonald, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = 'e193c243-68bd-4d08-92e0-b6936b0d63f7';
DELETE FROM card_vendors WHERE vendor_id = 'e193c243-68bd-4d08-92e0-b6936b0d63f7';
DELETE FROM vendors WHERE id = 'e193c243-68bd-4d08-92e0-b6936b0d63f7';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('CO+HOOTS Coworking', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Offices', 'other', 'Country Club / Main St', 33.41458337, -111.82576671, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Department of Child Services (1 N Macdonald, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '42f02495-617d-4ea8-b2e6-a3e337ca3f3f';
DELETE FROM card_vendors WHERE vendor_id = '42f02495-617d-4ea8-b2e6-a3e337ca3f3f';
DELETE FROM vendors WHERE id = '42f02495-617d-4ea8-b2e6-a3e337ca3f3f';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('CO+HOOTS Coworking', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Offices', 'other', 'Center / Main St', 33.41458337, -111.82576671, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Desert Gold Cafe (515 W Buckeye Rd, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = 'a37d0400-d505-490e-92f9-9a58622dc0bd';
DELETE FROM card_vendors WHERE vendor_id = 'a37d0400-d505-490e-92f9-9a58622dc0bd';
DELETE FROM vendors WHERE id = 'a37d0400-d505-490e-92f9-9a58622dc0bd';
-- Diablo From the Rooftop @ Cambria Hotel (222 E Portland St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '5e052ae2-5d89-459b-8185-78ab054942e4';
DELETE FROM card_vendors WHERE vendor_id = '5e052ae2-5d89-459b-8185-78ab054942e4';
DELETE FROM vendors WHERE id = '5e052ae2-5d89-459b-8185-78ab054942e4';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Cobra Arcade Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bar', 'bar', 'Downtown Phx Hub / Washington St', 33.45683558, -112.07100936, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Diamond Don's Legendary Steak & Cocktails (42 S Macdonald)
DELETE FROM discounts WHERE vendor_id = '597fbd7f-d99f-4069-b048-a88b7332affa';
DELETE FROM card_vendors WHERE vendor_id = '597fbd7f-d99f-4069-b048-a88b7332affa';
DELETE FROM vendors WHERE id = '597fbd7f-d99f-4069-b048-a88b7332affa';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Chupacabra Taproom', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Bars, Breweries & Taprooms', 'restaurant', 'Center / Main St', 33.41569447, -111.83685456, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Diamond Don's Legendary Steak & Cocktails (42 S Macdonald)
DELETE FROM discounts WHERE vendor_id = '3e9efda7-1e39-476e-a36a-6985ea98848f';
DELETE FROM card_vendors WHERE vendor_id = '3e9efda7-1e39-476e-a36a-6985ea98848f';
DELETE FROM vendors WHERE id = '3e9efda7-1e39-476e-a36a-6985ea98848f';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Chupacabra Taproom', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Bars, Breweries & Taprooms', 'restaurant', 'Country Club / Main St', 33.41569447, -111.83685456, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Doc's Place (40 E Camelback Rd, Phoenix, AZ 85012)
DELETE FROM discounts WHERE vendor_id = '3e533db1-cfa5-48d3-8436-e8a4053ebf6a';
DELETE FROM card_vendors WHERE vendor_id = '3e533db1-cfa5-48d3-8436-e8a4053ebf6a';
DELETE FROM vendors WHERE id = '3e533db1-cfa5-48d3-8436-e8a4053ebf6a';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Denny''s', 'Phoenix, Arizona 85014, United States', 'Phoenix, Arizona 85014, United States', 'Phoenix', 'American', 'restaurant', 'Central Ave / Camelback', 33.50943218, -112.06516077, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Don Burrencio Mexican Food (1905 W Dunlap Ave, Phoenix, AZ 85021)
DELETE FROM discounts WHERE vendor_id = 'e8391f06-bdad-4cf5-a340-f3d0f389d5bc';
DELETE FROM card_vendors WHERE vendor_id = 'e8391f06-bdad-4cf5-a340-f3d0f389d5bc';
DELETE FROM vendors WHERE id = 'e8391f06-bdad-4cf5-a340-f3d0f389d5bc';
-- Donatos Pizza (10214 N Metro Pkwy W, Phoenix, AZ 85051)
DELETE FROM discounts WHERE vendor_id = '6dacff92-fef2-459c-8b61-fbff349e47be';
DELETE FROM card_vendors WHERE vendor_id = '6dacff92-fef2-459c-8b61-fbff349e47be';
DELETE FROM vendors WHERE id = '6dacff92-fef2-459c-8b61-fbff349e47be';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Peter Piper Pizza', 'Phoenix, Arizona 85051, United States', 'Phoenix, Arizona 85051, United States', 'Phoenix', 'Pizza', 'restaurant', 'Metro Parkway', 33.57436125, -112.12580683, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Downtown Central retail/services (Van Buren/Central)
DELETE FROM discounts WHERE vendor_id = 'ce73689e-e3ee-4659-88e2-27fd5667ce50';
DELETE FROM card_vendors WHERE vendor_id = 'ce73689e-e3ee-4659-88e2-27fd5667ce50';
DELETE FROM vendors WHERE id = 'ce73689e-e3ee-4659-88e2-27fd5667ce50';
-- Downtown Laundry & Dry Cleaning (501 N 1st St)
DELETE FROM discounts WHERE vendor_id = 'e226f6cf-1102-47f1-bcba-07c71203f04d';
DELETE FROM card_vendors WHERE vendor_id = 'e226f6cf-1102-47f1-bcba-07c71203f04d';
DELETE FROM vendors WHERE id = 'e226f6cf-1102-47f1-bcba-07c71203f04d';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Imagine General Contracting and Development', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Contracted Services', 'other', 'Downtown Phx Hub / Washington St', 33.45892123, -112.07346647, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Downtown Salon Phoenix (101 E Monroe St)
DELETE FROM discounts WHERE vendor_id = 'faae2e1d-25e6-4378-8cc9-2c6ed85ce1b7';
DELETE FROM card_vendors WHERE vendor_id = 'faae2e1d-25e6-4378-8cc9-2c6ed85ce1b7';
DELETE FROM vendors WHERE id = 'faae2e1d-25e6-4378-8cc9-2c6ed85ce1b7';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('27 Tattoo Studio', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Beauty/Barber/Tattoo', 'beauty', '3rd St / Washington', 33.45539118, -112.06927003, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- DTPHX Dental (111 W Monroe St, Unit 131)
DELETE FROM discounts WHERE vendor_id = '01277623-40b0-4db3-813e-cc66497f5ca7';
DELETE FROM card_vendors WHERE vendor_id = '01277623-40b0-4db3-813e-cc66497f5ca7';
DELETE FROM vendors WHERE id = '01277623-40b0-4db3-813e-cc66497f5ca7';
-- Dunkin' (102 N Central Ave, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'd7f273c9-8fa0-4d9e-8a0e-0cc66e69e71d';
DELETE FROM card_vendors WHERE vendor_id = 'd7f273c9-8fa0-4d9e-8a0e-0cc66e69e71d';
DELETE FROM vendors WHERE id = 'd7f273c9-8fa0-4d9e-8a0e-0cc66e69e71d';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('BoSa Donuts', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Coffee / donuts', 'cafe', '3rd St / Washington', 33.44975022, -112.07472452, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Dunkin' (102 N Central Ave, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '81b066a6-c987-4af1-be31-3d932cb9fae4';
DELETE FROM card_vendors WHERE vendor_id = '81b066a6-c987-4af1-be31-3d932cb9fae4';
DELETE FROM vendors WHERE id = '81b066a6-c987-4af1-be31-3d932cb9fae4';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('BoSa Donuts', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Coffee / donuts', 'cafe', '3rd St / Jefferson', 33.44975022, -112.07472452, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Dunkin' (102 N Central Ave, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '68e461c4-f59a-4c17-a153-4bae8d8c8ebb';
DELETE FROM card_vendors WHERE vendor_id = '68e461c4-f59a-4c17-a153-4bae8d8c8ebb';
DELETE FROM vendors WHERE id = '68e461c4-f59a-4c17-a153-4bae8d8c8ebb';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('BoSa Donuts', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Coffee / donuts', 'cafe', 'Downtown Phx Hub / Central Ave', 33.44975022, -112.07472452, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- East Side Auto Sales (241 N Country Club Dr, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '45d7c94f-4f25-42d4-b608-8ddea5fa7117';
DELETE FROM card_vendors WHERE vendor_id = '45d7c94f-4f25-42d4-b608-8ddea5fa7117';
DELETE FROM vendors WHERE id = '45d7c94f-4f25-42d4-b608-8ddea5fa7117';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Imports & American Auto Services', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Auto Services', 'other', 'Country Club / Main St', 33.42196306, -111.83187011, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Eden Rooftop Bar @ Hotel Palomar (2 E Jefferson St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '7af2b370-d16e-4f84-ab24-ec171fdd436a';
DELETE FROM card_vendors WHERE vendor_id = '7af2b370-d16e-4f84-ab24-ec171fdd436a';
DELETE FROM vendors WHERE id = '7af2b370-d16e-4f84-ab24-ec171fdd436a';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Valley Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bar', 'bar', 'Downtown Phx Hub / 1st Ave', 33.45002872, -112.07400607, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Eden Rooftop Bar @ Hotel Palomar (2 E Jefferson St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'bf3d7d49-9ad2-4034-946b-78376a4ff21b';
DELETE FROM card_vendors WHERE vendor_id = 'bf3d7d49-9ad2-4034-946b-78376a4ff21b';
DELETE FROM vendors WHERE id = 'bf3d7d49-9ad2-4034-946b-78376a4ff21b';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Valley Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bar', 'bar', 'Downtown Phx Hub / Jefferson St', 33.45002872, -112.07400607, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Eden Rooftop Bar @ Hotel Palomar (2 E Jefferson St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '1ed8b478-ff2d-41b6-b7cf-51a12cef54ab';
DELETE FROM card_vendors WHERE vendor_id = '1ed8b478-ff2d-41b6-b7cf-51a12cef54ab';
DELETE FROM vendors WHERE id = '1ed8b478-ff2d-41b6-b7cf-51a12cef54ab';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Valley Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bar', 'bar', 'Downtown Phx Hub / Central Ave', 33.45002872, -112.07400607, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Einstein Bros. Bagels (201 E Washington St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '8a4d39bc-0e02-44a6-9737-196dd762e739';
DELETE FROM card_vendors WHERE vendor_id = '8a4d39bc-0e02-44a6-9737-196dd762e739';
DELETE FROM vendors WHERE id = '8a4d39bc-0e02-44a6-9737-196dd762e739';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Maleta Cafe', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bagels / coffee', 'cafe', '3rd St / Washington', 33.4491965, -112.0716609, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Einstein Bros. Bagels (201 E Washington St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'e0110896-f7d7-4d0a-a88b-5b5251b9daa5';
DELETE FROM card_vendors WHERE vendor_id = 'e0110896-f7d7-4d0a-a88b-5b5251b9daa5';
DELETE FROM vendors WHERE id = 'e0110896-f7d7-4d0a-a88b-5b5251b9daa5';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Maleta Cafe', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bagels / coffee', 'cafe', '3rd St / Jefferson', 33.4491965, -112.0716609, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Einstein Bros. Bagels (201 E Washington St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '9b7502cb-78bc-4562-8521-f8a2158f73b8';
DELETE FROM card_vendors WHERE vendor_id = '9b7502cb-78bc-4562-8521-f8a2158f73b8';
DELETE FROM vendors WHERE id = '9b7502cb-78bc-4562-8521-f8a2158f73b8';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Maleta Cafe', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bagels / coffee', 'cafe', 'Downtown Phx Hub / Washington St', 33.4491965, -112.0716609, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Empire/Boulevard Mobile Kutz (1868 E Apache Blvd)
DELETE FROM discounts WHERE vendor_id = 'bd73e19d-5eaf-4627-a9c2-471607cb36fd';
DELETE FROM card_vendors WHERE vendor_id = 'bd73e19d-5eaf-4627-a9c2-471607cb36fd';
DELETE FROM vendors WHERE id = 'bd73e19d-5eaf-4627-a9c2-471607cb36fd';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Flagship Barber Company', 'Tempe, Arizona 85288, United States', 'Tempe, Arizona 85288, United States', 'Phoenix', 'Barber', 'beauty', 'Dorsey Ln / Apache Blvd', 33.42131114, -111.90302019, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Espiritu Cocktails + Comida (123 W Main St, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '73713912-f3c6-4659-bffe-97e3f25c3381';
DELETE FROM card_vendors WHERE vendor_id = '73713912-f3c6-4659-bffe-97e3f25c3381';
DELETE FROM vendors WHERE id = '73713912-f3c6-4659-bffe-97e3f25c3381';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mangos Mexican Cafe', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Mexican/Latin/South American / Bars, Breweries & Taprooms', 'restaurant', 'Country Club / Main St', 33.41526337, -111.83312868, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Espiritu Cocktails + Comida (123 W Main St, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '2a8f6b5b-5aa3-4e59-afa7-b286b0e16b4b';
DELETE FROM card_vendors WHERE vendor_id = '2a8f6b5b-5aa3-4e59-afa7-b286b0e16b4b';
DELETE FROM vendors WHERE id = '2a8f6b5b-5aa3-4e59-afa7-b286b0e16b4b';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mangos Mexican Cafe', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Mexican/Latin/South American / Bars, Breweries & Taprooms', 'restaurant', 'Center / Main St', 33.41526337, -111.83312868, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- F45 Training (400 N 2nd Ave)
DELETE FROM discounts WHERE vendor_id = '63189aef-d4a0-4bcb-b426-8e4f1a8e480e';
DELETE FROM card_vendors WHERE vendor_id = '63189aef-d4a0-4bcb-b426-8e4f1a8e480e';
DELETE FROM vendors WHERE id = '63189aef-d4a0-4bcb-b426-8e4f1a8e480e';
-- fà-me cafe (4700 N Central Ave, Phoenix, AZ 85012)
DELETE FROM discounts WHERE vendor_id = '06cb139c-bc85-4cc5-b3ad-3aad470ed1a9';
DELETE FROM card_vendors WHERE vendor_id = '06cb139c-bc85-4cc5-b3ad-3aad470ed1a9';
DELETE FROM vendors WHERE id = '06cb139c-bc85-4cc5-b3ad-3aad470ed1a9';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('DomiMex Cafe', 'Phoenix, Arizona 85012, United States', 'Phoenix, Arizona 85012, United States', 'Phoenix', 'Cafe', 'cafe', 'Campbell / Central Ave', 33.50901095, -112.06843694, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Family Burial & Cremation Ctr. (237 S Sirrine St, #1, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = '34c512db-9931-4904-8fe2-2d5218e6ea0b';
DELETE FROM card_vendors WHERE vendor_id = '34c512db-9931-4904-8fe2-2d5218e6ea0b';
DELETE FROM vendors WHERE id = '34c512db-9931-4904-8fe2-2d5218e6ea0b';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('CO+HOOTS Coworking', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Offices', 'other', 'Center / Main St', 33.41458337, -111.82576671, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Family Burial & Cremation Ctr. (237 S Sirrine St, #1, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = 'b6d03075-4274-4000-beef-03a3d4188f70';
DELETE FROM card_vendors WHERE vendor_id = 'b6d03075-4274-4000-beef-03a3d4188f70';
DELETE FROM vendors WHERE id = 'b6d03075-4274-4000-beef-03a3d4188f70';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('CO+HOOTS Coworking', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Offices', 'other', 'Mesa Dr / Main St', 33.41458337, -111.82576671, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- FanDuel Sportsbook @ Mortgage Matchup Center (201 E Jefferson St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'dd459371-24a9-4e51-b079-0ddaf70b2fae';
DELETE FROM card_vendors WHERE vendor_id = 'dd459371-24a9-4e51-b079-0ddaf70b2fae';
DELETE FROM vendors WHERE id = 'dd459371-24a9-4e51-b079-0ddaf70b2fae';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Uppercut', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Dining', 'other', 'Downtown Phx Hub / Washington St', 33.4520755, -112.06931678, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- FanDuel Sportsbook @ Mortgage Matchup Center (201 E Jefferson St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '9b9debaa-67b9-420b-9f38-5e7b576d0cfc';
DELETE FROM card_vendors WHERE vendor_id = '9b9debaa-67b9-420b-9f38-5e7b576d0cfc';
DELETE FROM vendors WHERE id = '9b9debaa-67b9-420b-9f38-5e7b576d0cfc';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Uppercut', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Dining', 'other', 'Downtown Phx Hub / Central Ave', 33.4520755, -112.06931678, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- FanDuel Sportsbook @ Mortgage Matchup Center (201 E Jefferson St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'b01a22dd-0756-44c6-8188-78cb33fb33f3';
DELETE FROM card_vendors WHERE vendor_id = 'b01a22dd-0756-44c6-8188-78cb33fb33f3';
DELETE FROM vendors WHERE id = 'b01a22dd-0756-44c6-8188-78cb33fb33f3';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Uppercut', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Dining', 'other', 'Downtown Phx Hub / 1st Ave', 33.4520755, -112.06931678, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- FanDuel Sportsbook @ Mortgage Matchup Center (201 E Jefferson St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'ed7aa438-aeac-4e13-acf9-a7365e386c43';
DELETE FROM card_vendors WHERE vendor_id = 'ed7aa438-aeac-4e13-acf9-a7365e386c43';
DELETE FROM vendors WHERE id = 'ed7aa438-aeac-4e13-acf9-a7365e386c43';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Uppercut', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Dining', 'other', 'Downtown Phx Hub / Jefferson St', 33.4520755, -112.06931678, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Farm to Mesa Market (104 E 1st Ave)
DELETE FROM discounts WHERE vendor_id = '8dc95688-f84e-45a9-9681-16faf46a8ce7';
DELETE FROM card_vendors WHERE vendor_id = '8dc95688-f84e-45a9-9681-16faf46a8ce7';
DELETE FROM vendors WHERE id = '8dc95688-f84e-45a9-9681-16faf46a8ce7';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Balistic Boutique', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Shopping', 'boutique', 'Mesa Dr / Main St', 33.41605239, -111.82277314, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Farm to Mesa Market (104 E 1st Ave)
DELETE FROM discounts WHERE vendor_id = '90947c2e-59ad-441c-9bbe-6fc35d8f9c01';
DELETE FROM card_vendors WHERE vendor_id = '90947c2e-59ad-441c-9bbe-6fc35d8f9c01';
DELETE FROM vendors WHERE id = '90947c2e-59ad-441c-9bbe-6fc35d8f9c01';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Balistic Boutique', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Shopping', 'boutique', 'Center / Main St', 33.41605239, -111.82277314, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Fay's Barber Shop (610 E Roosevelt St #141)
DELETE FROM discounts WHERE vendor_id = '1afd2242-c93a-4698-9c82-c269debdce33';
DELETE FROM card_vendors WHERE vendor_id = '1afd2242-c93a-4698-9c82-c269debdce33';
DELETE FROM vendors WHERE id = '1afd2242-c93a-4698-9c82-c269debdce33';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('The Local Barber and Shop', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Barber', 'beauty', 'Roosevelt / Central Ave', 33.45858649, -112.06691612, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Filthy Animal (Tempe, AZ)
DELETE FROM discounts WHERE vendor_id = 'c1f6ad8a-7ba6-4999-9233-b152422f735b';
DELETE FROM card_vendors WHERE vendor_id = 'c1f6ad8a-7ba6-4999-9233-b152422f735b';
DELETE FROM vendors WHERE id = 'c1f6ad8a-7ba6-4999-9233-b152422f735b';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('McDonald''s', 'Tempe, Arizona 85283, United States', 'Tempe, Arizona 85283, United States', 'Phoenix', 'Eclectic', 'restaurant', 'Downtown Phx Hub / Central Ave', 33.37776184082031, -111.96188354492188, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Five Guys (50 W Jefferson St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = 'a395e235-edc5-4492-9d04-d2465dba12ea';
DELETE FROM card_vendors WHERE vendor_id = 'a395e235-edc5-4492-9d04-d2465dba12ea';
DELETE FROM vendors WHERE id = 'a395e235-edc5-4492-9d04-d2465dba12ea';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mancuso''s Restaurant', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Fast Food / burgers', 'restaurant', '3rd St / Jefferson', 33.44800627, -112.07051868, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Five Guys (50 W Jefferson St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = '0427f278-7b1c-4a07-ae8e-10e109b3a7eb';
DELETE FROM card_vendors WHERE vendor_id = '0427f278-7b1c-4a07-ae8e-10e109b3a7eb';
DELETE FROM vendors WHERE id = '0427f278-7b1c-4a07-ae8e-10e109b3a7eb';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mancuso''s Restaurant', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Fast Food / burgers', 'restaurant', '3rd St / Washington', 33.44800627, -112.07051868, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Five Guys (50 W Jefferson St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = '7801f5f9-2ba5-46d0-82e7-6e0a9faf6876';
DELETE FROM card_vendors WHERE vendor_id = '7801f5f9-2ba5-46d0-82e7-6e0a9faf6876';
DELETE FROM vendors WHERE id = '7801f5f9-2ba5-46d0-82e7-6e0a9faf6876';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mancuso''s Restaurant', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Fast Food / burgers', 'restaurant', 'Downtown Phx Hub / Central Ave', 33.44800627, -112.07051868, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Flour & Thyme (114 W Adams St, C-103)
DELETE FROM discounts WHERE vendor_id = '9584b863-7756-4271-8001-9d827c5aeace';
DELETE FROM card_vendors WHERE vendor_id = '9584b863-7756-4271-8001-9d827c5aeace';
DELETE FROM vendors WHERE id = '9584b863-7756-4271-8001-9d827c5aeace';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('The Arrogant Butcher', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'American', 'restaurant', 'Downtown Phx Hub / Washington St', 33.44735146, -112.0728346, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Flour & Thyme (114 W Adams St, C-103)
DELETE FROM discounts WHERE vendor_id = '0a91889e-dd03-42a4-89ad-f254134854a8';
DELETE FROM card_vendors WHERE vendor_id = '0a91889e-dd03-42a4-89ad-f254134854a8';
DELETE FROM vendors WHERE id = '0a91889e-dd03-42a4-89ad-f254134854a8';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('The Arrogant Butcher', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'American', 'restaurant', 'Downtown Phx Hub / Jefferson St', 33.44735146, -112.0728346, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Flour & Thyme (114 W Adams St, C-103)
DELETE FROM discounts WHERE vendor_id = '51963e95-e8e0-4b19-9216-1a4eb8f88613';
DELETE FROM card_vendors WHERE vendor_id = '51963e95-e8e0-4b19-9216-1a4eb8f88613';
DELETE FROM vendors WHERE id = '51963e95-e8e0-4b19-9216-1a4eb8f88613';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('The Arrogant Butcher', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'American', 'restaurant', 'Downtown Phx Hub / 1st Ave', 33.44735146, -112.0728346, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Flour & Thyme (114 W Adams St, C-103)
DELETE FROM discounts WHERE vendor_id = '1da2277c-e345-4594-a2fc-536d6bdc1828';
DELETE FROM card_vendors WHERE vendor_id = '1da2277c-e345-4594-a2fc-536d6bdc1828';
DELETE FROM vendors WHERE id = '1da2277c-e345-4594-a2fc-536d6bdc1828';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('The Arrogant Butcher', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'American', 'restaurant', 'Downtown Phx Hub / Central Ave', 33.44735146, -112.0728346, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Fountain of Life House of Worship (South Central Ave area)
DELETE FROM discounts WHERE vendor_id = '31a8c7fd-c473-4544-9bd8-6252edc48ad8';
DELETE FROM card_vendors WHERE vendor_id = '31a8c7fd-c473-4544-9bd8-6252edc48ad8';
DELETE FROM vendors WHERE id = '31a8c7fd-c473-4544-9bd8-6252edc48ad8';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Community Resource Advocates', 'Phoenix, Arizona 85042, United States', 'Phoenix, Arizona 85042, United States', 'Phoenix', 'religious/community organization', 'other', 'Baseline / Central Ave', 33.37820892, -112.04070603, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Fritz's Barbershop (40 N Macdonald, #1, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = 'e96ecd88-9e86-44ee-93c7-dc2c49596554';
DELETE FROM card_vendors WHERE vendor_id = 'e96ecd88-9e86-44ee-93c7-dc2c49596554';
DELETE FROM vendors WHERE id = 'e96ecd88-9e86-44ee-93c7-dc2c49596554';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Naysayer Tattoo', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Beauty/Barber/Tattoo', 'beauty', 'Center / Main St', 33.41529327, -111.83621295, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Fritz's Barbershop (40 N Macdonald, #1, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = 'f12b691d-199c-4422-b3e0-bf4ef7dabc01';
DELETE FROM card_vendors WHERE vendor_id = 'f12b691d-199c-4422-b3e0-bf4ef7dabc01';
DELETE FROM vendors WHERE id = 'f12b691d-199c-4422-b3e0-bf4ef7dabc01';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Naysayer Tattoo', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Beauty/Barber/Tattoo', 'beauty', 'Country Club / Main St', 33.41529327, -111.83621295, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Fry's Food & Drug Phoenix (100 E Jefferson St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '6aae3864-d632-48c8-a348-bf61d39054e8';
DELETE FROM card_vendors WHERE vendor_id = '6aae3864-d632-48c8-a348-bf61d39054e8';
DELETE FROM vendors WHERE id = '6aae3864-d632-48c8-a348-bf61d39054e8';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Uppercut', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Dining', 'other', 'Downtown Phx Hub / 1st Ave', 33.4520755, -112.06931678, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Fry's Food & Drug Phoenix (100 E Jefferson St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '1bb53c39-4a9f-49f3-b443-3e384b2cb0c0';
DELETE FROM card_vendors WHERE vendor_id = '1bb53c39-4a9f-49f3-b443-3e384b2cb0c0';
DELETE FROM vendors WHERE id = '1bb53c39-4a9f-49f3-b443-3e384b2cb0c0';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Uppercut', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Dining', 'other', 'Downtown Phx Hub / Central Ave', 33.4520755, -112.06931678, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Fry's Food & Drug Phoenix (100 E Jefferson St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'a3035020-cb0d-4742-8e5c-8c79f350a8e4';
DELETE FROM card_vendors WHERE vendor_id = 'a3035020-cb0d-4742-8e5c-8c79f350a8e4';
DELETE FROM vendors WHERE id = 'a3035020-cb0d-4742-8e5c-8c79f350a8e4';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Uppercut', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Dining', 'other', 'Downtown Phx Hub / Jefferson St', 33.4520755, -112.06931678, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Garcia's (Garcia's Mexican Restaurant, Main St, Mesa, AZ)
DELETE FROM discounts WHERE vendor_id = '7913c37d-9be7-4c8a-a355-0e519dde3a09';
DELETE FROM card_vendors WHERE vendor_id = '7913c37d-9be7-4c8a-a355-0e519dde3a09';
DELETE FROM vendors WHERE id = '7913c37d-9be7-4c8a-a355-0e519dde3a09';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mangos Mexican Cafe', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Mexican / American', 'restaurant', 'Gilbert Rd / Main St', 33.41526337, -111.83312868, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- General Plumbing (257 W 2nd Ave, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = '6e5db300-9e2b-47f6-8dbd-23aa73ec160f';
DELETE FROM card_vendors WHERE vendor_id = '6e5db300-9e2b-47f6-8dbd-23aa73ec160f';
DELETE FROM vendors WHERE id = '6e5db300-9e2b-47f6-8dbd-23aa73ec160f';
-- George's Gyros (205 N Country Club Dr, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = 'b85dafb2-6f42-4050-839c-5d64eb2c7578';
DELETE FROM card_vendors WHERE vendor_id = 'b85dafb2-6f42-4050-839c-5d64eb2c7578';
DELETE FROM vendors WHERE id = 'b85dafb2-6f42-4050-839c-5d64eb2c7578';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Lion Staff International', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'International', 'restaurant', 'Country Club / Main St', 33.42221375, -111.84383818, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Get Bent Metalworks (230 S LeBaron St, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = '4aaaa699-e05a-408d-97b2-0fad053b8df5';
DELETE FROM card_vendors WHERE vendor_id = '4aaaa699-e05a-408d-97b2-0fad053b8df5';
DELETE FROM vendors WHERE id = '4aaaa699-e05a-408d-97b2-0fad053b8df5';
-- Gilgamesh Barbershop (425 N Stapley Dr #103)
DELETE FROM discounts WHERE vendor_id = '10b04693-bee1-4678-bc53-6317adbd870b';
DELETE FROM card_vendors WHERE vendor_id = '10b04693-bee1-4678-bc53-6317adbd870b';
DELETE FROM vendors WHERE id = '10b04693-bee1-4678-bc53-6317adbd870b';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Platinum Cuts Barber Shop', 'Mesa, Arizona 85203, United States', 'Mesa, Arizona 85203, United States', 'Phoenix', 'Barber', 'beauty', 'Stapley Dr / Main St', 33.42276672, -111.80573168, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Gino's Pizza at El Museo (6420 S Central Ave, Phoenix, AZ 85042)
DELETE FROM discounts WHERE vendor_id = '4b28cea8-932c-4a8c-bc94-37802f311a09';
DELETE FROM card_vendors WHERE vendor_id = '4b28cea8-932c-4a8c-bc94-37802f311a09';
DELETE FROM vendors WHERE id = '4b28cea8-932c-4a8c-bc94-37802f311a09';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Peter Piper Pizza', 'Phoenix, Arizona 85042, United States', 'Phoenix, Arizona 85042, United States', 'Phoenix', 'Pizza', 'restaurant', 'Southern / Central Ave', 33.39088673, -112.07453891, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Glai Baan Sister Concept (34 E 7th St)
DELETE FROM discounts WHERE vendor_id = '38bdf77e-bce8-4912-a689-c42be23f3c93';
DELETE FROM card_vendors WHERE vendor_id = '38bdf77e-bce8-4912-a689-c42be23f3c93';
DELETE FROM vendors WHERE id = '38bdf77e-bce8-4912-a689-c42be23f3c93';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Postino Annex', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Dining', 'restaurant', 'Veterans Way / College Ave', 33.42384965, -111.93482349, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Glai Baan Sister Concept (34 E 7th St)
DELETE FROM discounts WHERE vendor_id = 'c2c0a2a9-c280-44be-a27a-2df2c53d1d79';
DELETE FROM card_vendors WHERE vendor_id = 'c2c0a2a9-c280-44be-a27a-2df2c53d1d79';
DELETE FROM vendors WHERE id = 'c2c0a2a9-c280-44be-a27a-2df2c53d1d79';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Postino Annex', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Dining', 'restaurant', 'Mill Ave / 3rd St', 33.42384965, -111.93482349, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Glam Rush by Danitza (101 N 1st Ave)
DELETE FROM discounts WHERE vendor_id = '3b6253ea-d477-44b0-bb80-7eb33d42cd20';
DELETE FROM card_vendors WHERE vendor_id = '3b6253ea-d477-44b0-bb80-7eb33d42cd20';
DELETE FROM vendors WHERE id = '3b6253ea-d477-44b0-bb80-7eb33d42cd20';
-- Grab & Go (66 S Mesa Dr, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = 'dd619174-dfbe-4066-a9cd-a0bea12615e3';
DELETE FROM card_vendors WHERE vendor_id = 'dd619174-dfbe-4066-a9cd-a0bea12615e3';
DELETE FROM vendors WHERE id = 'dd619174-dfbe-4066-a9cd-a0bea12615e3';
-- Grab & Go (66 S Mesa Dr, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = 'a17c57f5-bc0f-4905-acec-4607c91a5d10';
DELETE FROM card_vendors WHERE vendor_id = 'a17c57f5-bc0f-4905-acec-4607c91a5d10';
DELETE FROM vendors WHERE id = 'a17c57f5-bc0f-4905-acec-4607c91a5d10';
-- Green Iron Cleaners (2 E Jefferson St, Suite 215)
DELETE FROM discounts WHERE vendor_id = '355cd9ca-065b-483a-97ce-458277085593';
DELETE FROM card_vendors WHERE vendor_id = '355cd9ca-065b-483a-97ce-458277085593';
DELETE FROM vendors WHERE id = '355cd9ca-065b-483a-97ce-458277085593';
-- Greenbelt Plants & Pottery (31 S Robson St)
DELETE FROM discounts WHERE vendor_id = '0ff5fe25-8259-4476-96b1-6a8865c6dd11';
DELETE FROM card_vendors WHERE vendor_id = '0ff5fe25-8259-4476-96b1-6a8865c6dd11';
DELETE FROM vendors WHERE id = '0ff5fe25-8259-4476-96b1-6a8865c6dd11';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('MARZ Boutique', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Shopping', 'boutique', 'Country Club / Main St', 33.41936916, -111.84020118, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Greenbelt Plants & Pottery (31 S Robson St)
DELETE FROM discounts WHERE vendor_id = '904e316f-5408-4b2e-882c-006ecdf3b804';
DELETE FROM card_vendors WHERE vendor_id = '904e316f-5408-4b2e-882c-006ecdf3b804';
DELETE FROM vendors WHERE id = '904e316f-5408-4b2e-882c-006ecdf3b804';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('MARZ Boutique', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Shopping', 'boutique', 'Center / Main St', 33.41936916, -111.84020118, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Groove Heads Entertainment (117 N Wilbur St, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '76a60c90-535d-45f4-b8df-2ab520b29091';
DELETE FROM card_vendors WHERE vendor_id = '76a60c90-535d-45f4-b8df-2ab520b29091';
DELETE FROM vendors WHERE id = '76a60c90-535d-45f4-b8df-2ab520b29091';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Ivan Martinez Photography', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Photography', 'other', 'Mesa Dr / Main St', 33.41789214, -111.82833143, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Groove Heads Entertainment (117 N Wilbur St, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '3e6eaaaa-f4e0-4635-8185-218cef60b99c';
DELETE FROM card_vendors WHERE vendor_id = '3e6eaaaa-f4e0-4635-8185-218cef60b99c';
DELETE FROM vendors WHERE id = '3e6eaaaa-f4e0-4635-8185-218cef60b99c';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Ivan Martinez Photography', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Photography', 'other', 'Center / Main St', 33.41789214, -111.82833143, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Guy Fieri's DTPHX Kitchen + Bar (201 S 4th St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '57d60511-f63a-47ea-a4d4-fd681be6d55f';
DELETE FROM card_vendors WHERE vendor_id = '57d60511-f63a-47ea-a4d4-fd681be6d55f';
DELETE FROM vendors WHERE id = '57d60511-f63a-47ea-a4d4-fd681be6d55f';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Valley Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bars & Breweries', 'bar', 'Downtown Phx Hub / Central Ave', 33.45002872, -112.07400607, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Guy Fieri's DTPHX Kitchen + Bar (201 S 4th St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'a247336a-beb0-4e0b-a5db-3eb322efdaaf';
DELETE FROM card_vendors WHERE vendor_id = 'a247336a-beb0-4e0b-a5db-3eb322efdaaf';
DELETE FROM vendors WHERE id = 'a247336a-beb0-4e0b-a5db-3eb322efdaaf';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Valley Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bars & Breweries', 'bar', 'Downtown Phx Hub / Jefferson St', 33.45002872, -112.07400607, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Guy Fieri's DTPHX Kitchen + Bar (201 S 4th St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '5195f647-b153-45bd-8198-7565a8fc9e41';
DELETE FROM card_vendors WHERE vendor_id = '5195f647-b153-45bd-8198-7565a8fc9e41';
DELETE FROM vendors WHERE id = '5195f647-b153-45bd-8198-7565a8fc9e41';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Valley Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bars & Breweries', 'bar', 'Downtown Phx Hub / Washington St', 33.45002872, -112.07400607, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Guy Fieri's DTPHX Kitchen + Bar (201 S 4th St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '11e6f81a-d745-4e8f-9d61-88ddf33a20fa';
DELETE FROM card_vendors WHERE vendor_id = '11e6f81a-d745-4e8f-9d61-88ddf33a20fa';
DELETE FROM vendors WHERE id = '11e6f81a-d745-4e8f-9d61-88ddf33a20fa';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Valley Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bars & Breweries', 'bar', 'Downtown Phx Hub / 1st Ave', 33.45002872, -112.07400607, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Haidilao (Mekong Plaza)
DELETE FROM discounts WHERE vendor_id = 'e46e7661-8514-4ed6-8718-1e3dd1d3b8f5';
DELETE FROM card_vendors WHERE vendor_id = 'e46e7661-8514-4ed6-8718-1e3dd1d3b8f5';
DELETE FROM vendors WHERE id = 'e46e7661-8514-4ed6-8718-1e3dd1d3b8f5';
-- Hair By Amanda Rose (101 N 1st Ave, Ste 140-09)
DELETE FROM discounts WHERE vendor_id = '89b0f8f4-6373-4344-ae37-17dd82383d00';
DELETE FROM card_vendors WHERE vendor_id = '89b0f8f4-6373-4344-ae37-17dd82383d00';
DELETE FROM vendors WHERE id = '89b0f8f4-6373-4344-ae37-17dd82383d00';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Olivia''s Hair Salon & Spa', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Hair salon', 'beauty', '3rd St / Washington', 33.44812599, -112.07405807, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Hair By Amanda Rose (101 N 1st Ave, Ste 140-09)
DELETE FROM discounts WHERE vendor_id = 'e6db9d79-85f4-421e-81c2-eb5fb38847a9';
DELETE FROM card_vendors WHERE vendor_id = 'e6db9d79-85f4-421e-81c2-eb5fb38847a9';
DELETE FROM vendors WHERE id = 'e6db9d79-85f4-421e-81c2-eb5fb38847a9';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Olivia''s Hair Salon & Spa', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Hair salon', 'beauty', '3rd St / Jefferson', 33.44812599, -112.07405807, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Hair By Amanda Rose (101 N 1st Ave, Ste 140-09)
DELETE FROM discounts WHERE vendor_id = '03d74e8d-50b4-46f2-b755-2cfab6083ef8';
DELETE FROM card_vendors WHERE vendor_id = '03d74e8d-50b4-46f2-b755-2cfab6083ef8';
DELETE FROM vendors WHERE id = '03d74e8d-50b4-46f2-b755-2cfab6083ef8';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Olivia''s Hair Salon & Spa', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Hair salon', 'beauty', 'Downtown Phx Hub / Central Ave', 33.44812599, -112.07405807, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Hair Haven by Jada (115 W 6th St #107)
DELETE FROM discounts WHERE vendor_id = '6a0bdf35-093b-445e-8a42-51650885dbfc';
DELETE FROM card_vendors WHERE vendor_id = '6a0bdf35-093b-445e-8a42-51650885dbfc';
DELETE FROM vendors WHERE id = '6a0bdf35-093b-445e-8a42-51650885dbfc';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Balaros Hair Salon', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Phoenix', 'Hair salon', 'beauty', 'Mill Ave / 3rd St', 33.42412769, -111.94196843, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Haji-Baba (1513 E Apache Blvd, Tempe, AZ 85281)
DELETE FROM discounts WHERE vendor_id = '667f7cb0-245d-4049-95df-1993ae0dee11';
DELETE FROM card_vendors WHERE vendor_id = '667f7cb0-245d-4049-95df-1993ae0dee11';
DELETE FROM vendors WHERE id = '667f7cb0-245d-4049-95df-1993ae0dee11';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mandi House', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Middle Eastern / Mediterranean', 'restaurant', 'Dorsey Ln / Apache Blvd', 33.41461921, -111.91091561, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Halldor Hjalmarson Clay Art (45 W Lynwood St)
DELETE FROM discounts WHERE vendor_id = '0d659746-e1ed-4891-82d8-d0b649d9ee7a';
DELETE FROM card_vendors WHERE vendor_id = '0d659746-e1ed-4891-82d8-d0b649d9ee7a';
DELETE FROM vendors WHERE id = '0d659746-e1ed-4891-82d8-d0b649d9ee7a';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Phoenix Art Museum', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'museum', 'other', 'McDowell / Central Ave', 33.46665573120117, -112.0727310180664, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Happy Bao (Mekong Plaza)
DELETE FROM discounts WHERE vendor_id = '3d17b0b8-87ea-4b13-97f3-c5508ccaa305';
DELETE FROM card_vendors WHERE vendor_id = '3d17b0b8-87ea-4b13-97f3-c5508ccaa305';
DELETE FROM vendors WHERE id = '3d17b0b8-87ea-4b13-97f3-c5508ccaa305';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Espiritu Mesa - Cocktail Bar & Seafood Restaurant', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Asian food', 'restaurant', 'Sycamore / Main St', 33.41497098, -111.8350752, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Haus 109 (109 W University Dr, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '77579772-e3de-43c0-b009-3e5e912fabd3';
DELETE FROM card_vendors WHERE vendor_id = '77579772-e3de-43c0-b009-3e5e912fabd3';
DELETE FROM vendors WHERE id = '77579772-e3de-43c0-b009-3e5e912fabd3';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mesa Amphitheatre', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Venue', 'other', 'Center / Main St', 33.42093, -111.830103, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Heads Up! Spa (Mekong Plaza)
DELETE FROM discounts WHERE vendor_id = '47c2dcff-49ad-4bd3-ad4f-56bf65494690';
DELETE FROM card_vendors WHERE vendor_id = '47c2dcff-49ad-4bd3-ad4f-56bf65494690';
DELETE FROM vendors WHERE id = '47c2dcff-49ad-4bd3-ad4f-56bf65494690';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Lucent Beauty Salon', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'beauty/scalp care', 'beauty', 'Sycamore / Main St', 33.41470326, -111.83226692, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Health North (550 N 3rd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '2670b9b2-3310-44c0-8a04-d8c127e789a4';
DELETE FROM card_vendors WHERE vendor_id = '2670b9b2-3310-44c0-8a04-d8c127e789a4';
DELETE FROM vendors WHERE id = '2670b9b2-3310-44c0-8a04-d8c127e789a4';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('ASU Health South Building', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'ASU health sciences', 'other', 'Downtown Phx Hub / Washington St', 33.45356128, -112.07047825, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Health North (550 N 3rd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '4d011efa-eaad-46bc-aec4-9fef573da38c';
DELETE FROM card_vendors WHERE vendor_id = '4d011efa-eaad-46bc-aec4-9fef573da38c';
DELETE FROM vendors WHERE id = '4d011efa-eaad-46bc-aec4-9fef573da38c';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('ASU Health South Building', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'ASU health sciences', 'other', '3rd St / Washington', 33.45356128, -112.07047825, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Health North (550 N 3rd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '36557fc9-fa68-496d-96ee-bd56ab368b8a';
DELETE FROM card_vendors WHERE vendor_id = '36557fc9-fa68-496d-96ee-bd56ab368b8a';
DELETE FROM vendors WHERE id = '36557fc9-fa68-496d-96ee-bd56ab368b8a';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('ASU Health South Building', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'ASU health sciences', 'other', '3rd St / Jefferson', 33.45356128, -112.07047825, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Health South (500 N 3rd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'b36b84ad-567b-401b-8ecc-cf63a7c301c5';
DELETE FROM card_vendors WHERE vendor_id = 'b36b84ad-567b-401b-8ecc-cf63a7c301c5';
DELETE FROM vendors WHERE id = 'b36b84ad-567b-401b-8ecc-cf63a7c301c5';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('ASU Health Services', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'ASU health sciences', 'other', 'Downtown Phx Hub / Washington St', 33.4536008, -112.07059225, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Health South (500 N 3rd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '8b8144b6-6c1b-48d9-850b-0fd1e16b8994';
DELETE FROM card_vendors WHERE vendor_id = '8b8144b6-6c1b-48d9-850b-0fd1e16b8994';
DELETE FROM vendors WHERE id = '8b8144b6-6c1b-48d9-850b-0fd1e16b8994';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('ASU Health Services', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'ASU health sciences', 'other', '3rd St / Washington', 33.4536008, -112.07059225, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Health South (500 N 3rd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '6b09dc0d-31af-4fc9-8e7c-6d1067154299';
DELETE FROM card_vendors WHERE vendor_id = '6b09dc0d-31af-4fc9-8e7c-6d1067154299';
DELETE FROM vendors WHERE id = '6b09dc0d-31af-4fc9-8e7c-6d1067154299';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('ASU Health Services', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'ASU health sciences', 'other', '3rd St / Jefferson', 33.4536008, -112.07059225, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Hidden Track Cafe & Wine Bar (111 W Monroe St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = '70454c20-eae6-40f6-a291-b970f060a618';
DELETE FROM card_vendors WHERE vendor_id = '70454c20-eae6-40f6-a291-b970f060a618';
DELETE FROM vendors WHERE id = '70454c20-eae6-40f6-a291-b970f060a618';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Maleta Cafe', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Coffee / wine bar', 'cafe', 'Van Buren / 1st Ave', 33.4491965, -112.0716609, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- High Maintenance Smoke Shop (411 S Mill Ave)
DELETE FROM discounts WHERE vendor_id = 'c768389d-8698-412f-9f58-3f1ad6661ba6';
DELETE FROM card_vendors WHERE vendor_id = 'c768389d-8698-412f-9f58-3f1ad6661ba6';
DELETE FROM vendors WHERE id = 'c768389d-8698-412f-9f58-3f1ad6661ba6';
-- High Maintenance Smoke Shop (411 S Mill Ave)
DELETE FROM discounts WHERE vendor_id = '649f90d6-d355-456b-a8ea-8522bfacd089';
DELETE FROM card_vendors WHERE vendor_id = '649f90d6-d355-456b-a8ea-8522bfacd089';
DELETE FROM vendors WHERE id = '649f90d6-d355-456b-a8ea-8522bfacd089';
-- Honey Bear's BBQ (5012 N Central Ave, Phoenix, AZ 85012)
DELETE FROM discounts WHERE vendor_id = '20552e92-987e-4ea7-aa1b-5c89bd0ae54c';
DELETE FROM card_vendors WHERE vendor_id = '20552e92-987e-4ea7-aa1b-5c89bd0ae54c';
DELETE FROM vendors WHERE id = '20552e92-987e-4ea7-aa1b-5c89bd0ae54c';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Urban Fraiche Restaurant', 'Phoenix, Arizona 85012, United States', 'Phoenix, Arizona 85012, United States', 'Phoenix', 'BBQ', 'restaurant', 'Thomas / Central Ave', 33.50899835, -112.0712938, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Horse & Hyde (100 E Camelback Rd)
DELETE FROM discounts WHERE vendor_id = 'dfa24583-1340-40a5-a460-17919dbacc03';
DELETE FROM card_vendors WHERE vendor_id = 'dfa24583-1340-40a5-a460-17919dbacc03';
DELETE FROM vendors WHERE id = 'dfa24583-1340-40a5-a460-17919dbacc03';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('JINYA Ramen Bar', 'Phoenix, Arizona 85012, United States', 'Phoenix, Arizona 85012, United States', 'Phoenix', 'bar/music venue', 'bar', '19th Ave / Camelback', 33.51195603, -112.07425281, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- House of Patterns (1001 N Central Ave, 5th Floor)
DELETE FROM discounts WHERE vendor_id = 'bc1ae0ec-1384-4af2-9964-f4c741067349';
DELETE FROM card_vendors WHERE vendor_id = 'bc1ae0ec-1384-4af2-9964-f4c741067349';
DELETE FROM vendors WHERE id = 'bc1ae0ec-1384-4af2-9964-f4c741067349';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Cactus Sage School', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Education', 'other', 'Downtown Phx Hub / Washington St', 33.4608346, -112.07413372, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- HWS Home Wiring Services (133 W 1st Ave, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = 'd0c4bc2a-b81a-4f65-8911-d7ac9e00e51b';
DELETE FROM card_vendors WHERE vendor_id = 'd0c4bc2a-b81a-4f65-8911-d7ac9e00e51b';
DELETE FROM vendors WHERE id = 'd0c4bc2a-b81a-4f65-8911-d7ac9e00e51b';
-- HWS Home Wiring Services (133 W 1st Ave, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '4811aa64-861e-4fd0-97a9-b737680b9b30';
DELETE FROM card_vendors WHERE vendor_id = '4811aa64-861e-4fd0-97a9-b737680b9b30';
DELETE FROM vendors WHERE id = '4811aa64-861e-4fd0-97a9-b737680b9b30';
-- Idle Hands Cocktails (401 S Mill Ave)
DELETE FROM discounts WHERE vendor_id = 'c4902d40-2c76-4a2b-a8ac-925d73c5d729';
DELETE FROM card_vendors WHERE vendor_id = 'c4902d40-2c76-4a2b-a8ac-925d73c5d729';
DELETE FROM vendors WHERE id = 'c4902d40-2c76-4a2b-a8ac-925d73c5d729';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('University Sports Grill', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Bar & Grill', 'bar', 'Mill Ave / 3rd St', 33.4226087, -111.94027966, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Idle Hands Cocktails (401 S Mill Ave)
DELETE FROM discounts WHERE vendor_id = '4c5f82b9-8e18-499a-ba9c-5989a834f38c';
DELETE FROM card_vendors WHERE vendor_id = '4c5f82b9-8e18-499a-ba9c-5989a834f38c';
DELETE FROM vendors WHERE id = '4c5f82b9-8e18-499a-ba9c-5989a834f38c';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('University Sports Grill', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Bar & Grill', 'bar', 'Veterans Way / College Ave', 33.4226087, -111.94027966, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Isabel's Mystic Bodyworks LLC (148 N Center St, Room A, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '56a37728-a00d-49df-af92-1af0391ec418';
DELETE FROM card_vendors WHERE vendor_id = '56a37728-a00d-49df-af92-1af0391ec418';
DELETE FROM vendors WHERE id = '56a37728-a00d-49df-af92-1af0391ec418';
-- Isabel's Mystic Bodyworks LLC (148 N Center St, Room A, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '7b14e80c-87ac-4f2a-b6ff-7a2ccff3812a';
DELETE FROM card_vendors WHERE vendor_id = '7b14e80c-87ac-4f2a-b6ff-7a2ccff3812a';
DELETE FROM vendors WHERE id = '7b14e80c-87ac-4f2a-b6ff-7a2ccff3812a';
-- Jack in the Box (8951 N 19th Ave, Phoenix, AZ 85021)
DELETE FROM discounts WHERE vendor_id = 'e956d404-eedc-4928-b12f-446bf2161951';
DELETE FROM card_vendors WHERE vendor_id = 'e956d404-eedc-4928-b12f-446bf2161951';
DELETE FROM vendors WHERE id = 'e956d404-eedc-4928-b12f-446bf2161951';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Subway', 'Phoenix, Arizona 85021, United States', 'Phoenix, Arizona 85021, United States', 'Phoenix', 'Fast Food', 'restaurant', 'Mountain View / 25th Ave', 33.5668678, -112.10252651, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Jackson White (40 N Center St, #200, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = 'a11500cd-cb93-461f-a0a6-51d308913a63';
DELETE FROM card_vendors WHERE vendor_id = 'a11500cd-cb93-461f-a0a6-51d308913a63';
DELETE FROM vendors WHERE id = 'a11500cd-cb93-461f-a0a6-51d308913a63';
-- Jackson White (40 N Center St, #200, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '89d718f1-0ee1-4ca5-ac99-6b1324b496f9';
DELETE FROM card_vendors WHERE vendor_id = '89d718f1-0ee1-4ca5-ac99-6b1324b496f9';
DELETE FROM vendors WHERE id = '89d718f1-0ee1-4ca5-ac99-6b1324b496f9';
-- Jarrod's Coffee, Tea & Gallery (109 W University Dr, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = 'ed360b8a-581e-47f5-bc71-cb3c2d836d81';
DELETE FROM card_vendors WHERE vendor_id = 'ed360b8a-581e-47f5-bc71-cb3c2d836d81';
DELETE FROM vendors WHERE id = 'ed360b8a-581e-47f5-bc71-cb3c2d836d81';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('The Nile Coffee Shop', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Art / Coffee Shops / Jewelry', 'cafe', 'Center / Main St', 33.41486033, -111.83451233, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Jeni's Ice Creams (740 S Mill Ave)
DELETE FROM discounts WHERE vendor_id = 'a73d2d65-7688-499f-ad76-40f56198d12d';
DELETE FROM card_vendors WHERE vendor_id = 'a73d2d65-7688-499f-ad76-40f56198d12d';
DELETE FROM vendors WHERE id = 'a73d2d65-7688-499f-ad76-40f56198d12d';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Insomnia Cookies', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Desserts', 'cafe', 'Mill Ave / 3rd St', 33.42206651, -111.93706623, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Jeni's Ice Creams (740 S Mill Ave)
DELETE FROM discounts WHERE vendor_id = 'cf000969-a700-442f-a649-da0c36bfe60b';
DELETE FROM card_vendors WHERE vendor_id = 'cf000969-a700-442f-a649-da0c36bfe60b';
DELETE FROM vendors WHERE id = 'cf000969-a700-442f-a649-da0c36bfe60b';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Insomnia Cookies', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Desserts', 'cafe', 'Veterans Way / College Ave', 33.42206651, -111.93706623, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Johnny's Uptown Restaurant (40 E Camelback Rd, Phoenix, AZ 85012)
DELETE FROM discounts WHERE vendor_id = 'f38b9f71-d1c4-414c-b400-08ab46d499e1';
DELETE FROM card_vendors WHERE vendor_id = 'f38b9f71-d1c4-414c-b400-08ab46d499e1';
DELETE FROM vendors WHERE id = 'f38b9f71-d1c4-414c-b400-08ab46d499e1';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Denny''s', 'Phoenix, Arizona 85014, United States', 'Phoenix, Arizona 85014, United States', 'Phoenix', 'American', 'restaurant', 'Central Ave / Camelback', 33.50943218, -112.06516077, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Jonny's Tires (256 E Broadway Rd, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = '3d489554-384d-4d7c-9da4-745f4e82336e';
DELETE FROM card_vendors WHERE vendor_id = '3d489554-384d-4d7c-9da4-745f4e82336e';
DELETE FROM vendors WHERE id = '3d489554-384d-4d7c-9da4-745f4e82336e';
-- Just Sports (1 N Central Ave, Ste 120)
DELETE FROM discounts WHERE vendor_id = 'cd73d75b-2fcb-4a90-a202-94490daec952';
DELETE FROM card_vendors WHERE vendor_id = 'cd73d75b-2fcb-4a90-a202-94490daec952';
DELETE FROM vendors WHERE id = 'cd73d75b-2fcb-4a90-a202-94490daec952';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Arizona Center', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Shopping', 'boutique', 'Downtown Phx Hub / Central Ave', 33.45252990722656, -112.0691375732422, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Just Sports (1 N Central Ave, Ste 120)
DELETE FROM discounts WHERE vendor_id = '37a65b3d-7c26-4918-9b52-efcb9376cbe4';
DELETE FROM card_vendors WHERE vendor_id = '37a65b3d-7c26-4918-9b52-efcb9376cbe4';
DELETE FROM vendors WHERE id = '37a65b3d-7c26-4918-9b52-efcb9376cbe4';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Arizona Center', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Shopping', 'boutique', 'Downtown Phx Hub / Washington St', 33.45252990722656, -112.0691375732422, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Just Sports (1 N Central Ave, Ste 120)
DELETE FROM discounts WHERE vendor_id = '0c430f5f-94ec-4aee-afd5-bd60a2ee327d';
DELETE FROM card_vendors WHERE vendor_id = '0c430f5f-94ec-4aee-afd5-bd60a2ee327d';
DELETE FROM vendors WHERE id = '0c430f5f-94ec-4aee-afd5-bd60a2ee327d';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Arizona Center', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Shopping', 'boutique', 'Downtown Phx Hub / Jefferson St', 33.45252990722656, -112.0691375732422, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Just Sports (1 N Central Ave, Ste 120)
DELETE FROM discounts WHERE vendor_id = '493df3ba-6d33-4f16-824b-c0745852ecf2';
DELETE FROM card_vendors WHERE vendor_id = '493df3ba-6d33-4f16-824b-c0745852ecf2';
DELETE FROM vendors WHERE id = '493df3ba-6d33-4f16-824b-c0745852ecf2';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Arizona Center', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Shopping', 'boutique', 'Downtown Phx Hub / 1st Ave', 33.45252990722656, -112.0691375732422, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Kähvi Coffee + Cafe (214 E Roosevelt St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '293726a6-1a91-4634-8860-ddfc4961c20e';
DELETE FROM card_vendors WHERE vendor_id = '293726a6-1a91-4634-8860-ddfc4961c20e';
DELETE FROM vendors WHERE id = '293726a6-1a91-4634-8860-ddfc4961c20e';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Jobot Coffee Diner and Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Coffee shop', 'cafe', 'Downtown Phx Hub / Washington St', 33.45845512, -112.06967305, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- kaizen PHX (515 E Grant St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '89f6a2c9-d2ac-4571-b7db-bf6dff05eec4';
DELETE FROM card_vendors WHERE vendor_id = '89f6a2c9-d2ac-4571-b7db-bf6dff05eec4';
DELETE FROM vendors WHERE id = '89f6a2c9-d2ac-4571-b7db-bf6dff05eec4';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('WtfExp', 'Phoenix, Arizona 85034, United States', 'Phoenix, Arizona 85034, United States', 'Phoenix', 'Dining', 'restaurant', 'Downtown Phx Hub / Jefferson St', 33.43715576, -112.05940095, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Kelly's Barber & Beauty Shop (27 S Stapley Dr #C)
DELETE FROM discounts WHERE vendor_id = 'e7f9281d-4f56-4a1a-a3dc-7429a9259711';
DELETE FROM card_vendors WHERE vendor_id = 'e7f9281d-4f56-4a1a-a3dc-7429a9259711';
DELETE FROM vendors WHERE id = 'e7f9281d-4f56-4a1a-a3dc-7429a9259711';
-- Kenz Cycle Tech (218 E Broadway Rd, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = '27bf656e-ea24-436b-910d-64618f5b4637';
DELETE FROM card_vendors WHERE vendor_id = '27bf656e-ea24-436b-910d-64618f5b4637';
DELETE FROM vendors WHERE id = '27bf656e-ea24-436b-910d-64618f5b4637';
-- King's Fish House (1954 E Rio Salado Pkwy, Tempe, AZ 85281)
DELETE FROM discounts WHERE vendor_id = 'de1dab7f-b5c1-425b-9962-e6e905a20e71';
DELETE FROM card_vendors WHERE vendor_id = 'de1dab7f-b5c1-425b-9962-e6e905a20e71';
DELETE FROM vendors WHERE id = 'de1dab7f-b5c1-425b-9962-e6e905a20e71';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Kabuki Japanese Restaurant', 'Tempe, Arizona 85288, United States', 'Tempe, Arizona 85288, United States', 'Tempe', 'Seafood', 'restaurant', 'Center Pkwy / Washington', 33.43298046, -111.90523512, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Kitchen @ NHI 1 (500 N 3rd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'b883f12e-a059-472c-aed3-7ae3ae53d191';
DELETE FROM card_vendors WHERE vendor_id = 'b883f12e-a059-472c-aed3-7ae3ae53d191';
DELETE FROM vendors WHERE id = 'b883f12e-a059-472c-aed3-7ae3ae53d191';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Uppercut', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Dining', 'restaurant', 'Downtown Phx Hub / 1st Ave', 33.4520755, -112.06931678, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Kitchen @ NHI 1 (500 N 3rd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '1c6b2ac6-2506-48d3-9eb0-6d22eea9ec20';
DELETE FROM card_vendors WHERE vendor_id = '1c6b2ac6-2506-48d3-9eb0-6d22eea9ec20';
DELETE FROM vendors WHERE id = '1c6b2ac6-2506-48d3-9eb0-6d22eea9ec20';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Uppercut', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Dining', 'restaurant', 'Downtown Phx Hub / Central Ave', 33.4520755, -112.06931678, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Kitchen @ NHI 1 (500 N 3rd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'e64a336a-5a9a-45fe-a835-861ae83de299';
DELETE FROM card_vendors WHERE vendor_id = 'e64a336a-5a9a-45fe-a835-861ae83de299';
DELETE FROM vendors WHERE id = 'e64a336a-5a9a-45fe-a835-861ae83de299';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Uppercut', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Dining', 'restaurant', 'Downtown Phx Hub / Washington St', 33.4520755, -112.06931678, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- KNC Contracting (151 W University Dr, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '7912ee68-ba39-471c-a33b-66c29b9ca147';
DELETE FROM card_vendors WHERE vendor_id = '7912ee68-ba39-471c-a33b-66c29b9ca147';
DELETE FROM vendors WHERE id = '7912ee68-ba39-471c-a33b-66c29b9ca147';
-- Kodo Sushi (414 S Mill Ave)
DELETE FROM discounts WHERE vendor_id = '6f37e757-1c0b-483a-8d6a-6441a5de89ae';
DELETE FROM card_vendors WHERE vendor_id = '6f37e757-1c0b-483a-8d6a-6441a5de89ae';
DELETE FROM vendors WHERE id = '6f37e757-1c0b-483a-8d6a-6441a5de89ae';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Daily Jam - Breakfast & Brunch Restaurant', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Asian', 'restaurant', 'Veterans Way / College Ave', 33.427202, -111.9403482, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Kodo Sushi (414 S Mill Ave)
DELETE FROM discounts WHERE vendor_id = 'bb783d96-a45c-4b6f-9653-73662bfe5595';
DELETE FROM card_vendors WHERE vendor_id = 'bb783d96-a45c-4b6f-9653-73662bfe5595';
DELETE FROM vendors WHERE id = 'bb783d96-a45c-4b6f-9653-73662bfe5595';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Daily Jam - Breakfast & Brunch Restaurant', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Asian', 'restaurant', 'Mill Ave / 3rd St', 33.427202, -111.9403482, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- La Tolteca (1205 E Van Buren St, Phoenix, AZ 85006)
DELETE FROM discounts WHERE vendor_id = '74bc947d-5bcf-4e0e-9757-e8cbe700f875';
DELETE FROM card_vendors WHERE vendor_id = '74bc947d-5bcf-4e0e-9757-e8cbe700f875';
DELETE FROM vendors WHERE id = '74bc947d-5bcf-4e0e-9757-e8cbe700f875';
-- Law Offices of Anne Bailey, PC (145 E University Dr, #5, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = 'd16a5677-37ba-40df-8f14-4230c052d285';
DELETE FROM card_vendors WHERE vendor_id = 'd16a5677-37ba-40df-8f14-4230c052d285';
DELETE FROM vendors WHERE id = 'd16a5677-37ba-40df-8f14-4230c052d285';
-- Legend City Studios (no address)
DELETE FROM discounts WHERE vendor_id = '807ad2ef-b623-4083-8d31-2a693a2ffeb9';
DELETE FROM card_vendors WHERE vendor_id = '807ad2ef-b623-4083-8d31-2a693a2ffeb9';
DELETE FROM vendors WHERE id = '807ad2ef-b623-4083-8d31-2a693a2ffeb9';
-- Lenny’s Burger Shop (2810 N Central Ave)
DELETE FROM discounts WHERE vendor_id = 'b22b2ec5-6ba2-4b19-b990-ca78fa8bff3c';
DELETE FROM card_vendors WHERE vendor_id = 'b22b2ec5-6ba2-4b19-b990-ca78fa8bff3c';
DELETE FROM vendors WHERE id = 'b22b2ec5-6ba2-4b19-b990-ca78fa8bff3c';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Princess Pita Mediterranean Restaurant -Midtown Phoenix', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Restaurant', 'restaurant', 'Encanto / Central Ave', 33.47700502, -112.07347271, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Library Rules (7 E University Dr, Tempe 85281)
DELETE FROM discounts WHERE vendor_id = 'ae4ce5a6-8f88-4bec-9617-9ef116f12d88';
DELETE FROM card_vendors WHERE vendor_id = 'ae4ce5a6-8f88-4bec-9617-9ef116f12d88';
DELETE FROM vendors WHERE id = 'ae4ce5a6-8f88-4bec-9617-9ef116f12d88';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('First Watch', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Breakfast / Brunch / Breakfast / Brunch', 'restaurant', 'Veterans Way / College Ave', 33.42157303, -111.94172003, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Library Rules (7 E University Dr, Tempe 85281)
DELETE FROM discounts WHERE vendor_id = '335a5cdd-cb34-4443-aceb-95c6f2790f37';
DELETE FROM card_vendors WHERE vendor_id = '335a5cdd-cb34-4443-aceb-95c6f2790f37';
DELETE FROM vendors WHERE id = '335a5cdd-cb34-4443-aceb-95c6f2790f37';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('First Watch', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Breakfast / Brunch / Breakfast / Brunch', 'restaurant', 'Mill Ave / 3rd St', 33.42157303, -111.94172003, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Lincoln Family Downtown YMCA (350 N 1st Ave, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = 'e6caa0c9-49c5-4df8-bcad-070fd336e406';
DELETE FROM card_vendors WHERE vendor_id = 'e6caa0c9-49c5-4df8-bcad-070fd336e406';
DELETE FROM vendors WHERE id = 'e6caa0c9-49c5-4df8-bcad-070fd336e406';
-- Lincoln Family Downtown YMCA (350 N 1st Ave, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = '65d765b7-93ab-480c-8303-b177732b2cf0';
DELETE FROM card_vendors WHERE vendor_id = '65d765b7-93ab-480c-8303-b177732b2cf0';
DELETE FROM vendors WHERE id = '65d765b7-93ab-480c-8303-b177732b2cf0';
-- Lincoln Family Downtown YMCA (350 N 1st Ave, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = '593fbe71-27b6-4688-84d9-af77c7b4646d';
DELETE FROM card_vendors WHERE vendor_id = '593fbe71-27b6-4688-84d9-af77c7b4646d';
DELETE FROM vendors WHERE id = '593fbe71-27b6-4688-84d9-af77c7b4646d';
-- Lincoln Family YMCA (350 N 1st Ave)
DELETE FROM discounts WHERE vendor_id = 'dd4757ef-a4a1-49da-9b98-cc807fe2962e';
DELETE FROM card_vendors WHERE vendor_id = 'dd4757ef-a4a1-49da-9b98-cc807fe2962e';
DELETE FROM vendors WHERE id = 'dd4757ef-a4a1-49da-9b98-cc807fe2962e';
-- Lincoln Family YMCA (350 N 1st Ave)
DELETE FROM discounts WHERE vendor_id = '24ad1460-9632-409c-94b1-a81806151706';
DELETE FROM card_vendors WHERE vendor_id = '24ad1460-9632-409c-94b1-a81806151706';
DELETE FROM vendors WHERE id = '24ad1460-9632-409c-94b1-a81806151706';
-- Lincoln Family YMCA (350 N 1st Ave)
DELETE FROM discounts WHERE vendor_id = 'f26fb7f2-bf64-4882-b9a0-50d1cb4309e7';
DELETE FROM card_vendors WHERE vendor_id = 'f26fb7f2-bf64-4882-b9a0-50d1cb4309e7';
DELETE FROM vendors WHERE id = 'f26fb7f2-bf64-4882-b9a0-50d1cb4309e7';
-- Little Rituals @ Residence Inn/Courtyard (132 S Central Ave, 4th Floor)
DELETE FROM discounts WHERE vendor_id = 'e6ed78d9-3f29-4070-94de-75a2e4b9e621';
DELETE FROM card_vendors WHERE vendor_id = 'e6ed78d9-3f29-4070-94de-75a2e4b9e621';
DELETE FROM vendors WHERE id = 'e6ed78d9-3f29-4070-94de-75a2e4b9e621';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Bitter & Twisted Cocktail Parlour', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Cocktail bar', 'bar', 'Downtown Phx Hub / 1st Ave', 33.44708327, -112.07394677, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Little Rituals @ Residence Inn/Courtyard (132 S Central Ave, 4th Floor)
DELETE FROM discounts WHERE vendor_id = 'f51acaa7-b658-4cc2-b763-50602a4f1102';
DELETE FROM card_vendors WHERE vendor_id = 'f51acaa7-b658-4cc2-b763-50602a4f1102';
DELETE FROM vendors WHERE id = 'f51acaa7-b658-4cc2-b763-50602a4f1102';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Bitter & Twisted Cocktail Parlour', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Cocktail bar', 'bar', 'Downtown Phx Hub / Washington St', 33.44708327, -112.07394677, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Little Rituals @ Residence Inn/Courtyard (132 S Central Ave, 4th Floor)
DELETE FROM discounts WHERE vendor_id = '7249d832-36a1-4adc-9960-b55e49b3e283';
DELETE FROM card_vendors WHERE vendor_id = '7249d832-36a1-4adc-9960-b55e49b3e283';
DELETE FROM vendors WHERE id = '7249d832-36a1-4adc-9960-b55e49b3e283';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Bitter & Twisted Cocktail Parlour', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Cocktail bar', 'bar', 'Downtown Phx Hub / Jefferson St', 33.44708327, -112.07394677, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Little Rituals @ Residence Inn/Courtyard (132 S Central Ave, 4th Floor)
DELETE FROM discounts WHERE vendor_id = '4a529664-2f4a-46af-adde-55e404da736d';
DELETE FROM card_vendors WHERE vendor_id = '4a529664-2f4a-46af-adde-55e404da736d';
DELETE FROM vendors WHERE id = '4a529664-2f4a-46af-adde-55e404da736d';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Bitter & Twisted Cocktail Parlour', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Cocktail bar', 'bar', 'Downtown Phx Hub / Central Ave', 33.44708327, -112.07394677, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Lonestar Music Depot (126 W Main St, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = 'd15176ea-846e-4c0a-97eb-5deb7940485c';
DELETE FROM card_vendors WHERE vendor_id = 'd15176ea-846e-4c0a-97eb-5deb7940485c';
DELETE FROM vendors WHERE id = 'd15176ea-846e-4c0a-97eb-5deb7940485c';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Nile Theater', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Specialty / Jewelry / Entertainment', 'boutique', 'Center / Main St', 33.41496118, -111.83450552, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Lonestar Music Depot (126 W Main St, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '151cd614-2c69-44bc-8fdd-a49d3f3bee93';
DELETE FROM card_vendors WHERE vendor_id = '151cd614-2c69-44bc-8fdd-a49d3f3bee93';
DELETE FROM vendors WHERE id = '151cd614-2c69-44bc-8fdd-a49d3f3bee93';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Nile Theater', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Specialty / Jewelry / Entertainment', 'boutique', 'Country Club / Main St', 33.41496118, -111.83450552, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Lonestar Music Depot (126 W Main St)
DELETE FROM discounts WHERE vendor_id = 'd2fd9afd-4c7c-4c71-ab73-2c721853b634';
DELETE FROM card_vendors WHERE vendor_id = 'd2fd9afd-4c7c-4c71-ab73-2c721853b634';
DELETE FROM vendors WHERE id = 'd2fd9afd-4c7c-4c71-ab73-2c721853b634';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Milano Music Center', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'music', 'boutique', 'Alma School / Main St', 33.41537804, -111.83292668, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Los Paredones (249 S Alma School Rd, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = '232d3e19-51ef-4e8a-a2b7-d24c575720cd';
DELETE FROM card_vendors WHERE vendor_id = '232d3e19-51ef-4e8a-a2b7-d24c575720cd';
DELETE FROM vendors WHERE id = '232d3e19-51ef-4e8a-a2b7-d24c575720cd';
-- Lou Malnati's Pizzeria (100 E Camelback Rd, Phoenix, AZ 85012)
DELETE FROM discounts WHERE vendor_id = '166c7911-ea2b-468e-9bc4-fe327c8f6cc5';
DELETE FROM card_vendors WHERE vendor_id = '166c7911-ea2b-468e-9bc4-fe327c8f6cc5';
DELETE FROM vendors WHERE id = '166c7911-ea2b-468e-9bc4-fe327c8f6cc5';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Federal Pizza', 'Phoenix, Arizona 85012, United States', 'Phoenix, Arizona 85012, United States', 'Phoenix', 'Pizza', 'restaurant', 'Central Ave / Camelback', 33.51367757, -112.07427314, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Lou Malnati's Pizzeria (1860 E Rio Salado Pkwy, Tempe, AZ 85281)
DELETE FROM discounts WHERE vendor_id = 'baa5a31e-4875-4e7b-afe7-5b9efb3906ff';
DELETE FROM card_vendors WHERE vendor_id = 'baa5a31e-4875-4e7b-afe7-5b9efb3906ff';
DELETE FROM vendors WHERE id = 'baa5a31e-4875-4e7b-afe7-5b9efb3906ff';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('MOD Pizza', 'Tempe, Arizona 85288, United States', 'Tempe, Arizona 85288, United States', 'Tempe', 'Pizza', 'restaurant', 'Center Pkwy / Washington', 33.43228020123053, -111.90246208014352, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Lucero Rooftop Restaurant + Bar (7 E University Dr, Tempe 85281)
DELETE FROM discounts WHERE vendor_id = '6ebcaad5-15f4-4f69-9efc-3a7c6038b427';
DELETE FROM card_vendors WHERE vendor_id = '6ebcaad5-15f4-4f69-9efc-3a7c6038b427';
DELETE FROM vendors WHERE id = '6ebcaad5-15f4-4f69-9efc-3a7c6038b427';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Terra Tempe Kitchen and Spirits', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Fine Dining', 'restaurant', 'Veterans Way / College Ave', 33.42296969, -111.93926741, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Lucero Rooftop Restaurant + Bar (7 E University Dr, Tempe 85281)
DELETE FROM discounts WHERE vendor_id = 'e99a3c9b-7d98-4ed1-832a-08551fd055f8';
DELETE FROM card_vendors WHERE vendor_id = 'e99a3c9b-7d98-4ed1-832a-08551fd055f8';
DELETE FROM vendors WHERE id = 'e99a3c9b-7d98-4ed1-832a-08551fd055f8';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Terra Tempe Kitchen and Spirits', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Fine Dining', 'restaurant', 'Mill Ave / 3rd St', 33.42296969, -111.93926741, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Lucille's Smokehouse Bar-B-Que (1990 E Rio Salado Pkwy, Tempe, AZ 85281)
DELETE FROM discounts WHERE vendor_id = '613b2652-98e2-4464-8793-6af77d0a3094';
DELETE FROM card_vendors WHERE vendor_id = '613b2652-98e2-4464-8793-6af77d0a3094';
DELETE FROM vendors WHERE id = '613b2652-98e2-4464-8793-6af77d0a3094';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Gen Korean BBQ House', 'Tempe, Arizona 85288, United States', 'Tempe, Arizona 85288, United States', 'Tempe', 'BBQ', 'restaurant', 'Center Pkwy / Washington', 33.43288976, -111.90506007, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Main Burgers (161 W Main St, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = 'c407fe1c-79d5-4889-96e2-a5dde62398da';
DELETE FROM card_vendors WHERE vendor_id = 'c407fe1c-79d5-4889-96e2-a5dde62398da';
DELETE FROM vendors WHERE id = 'c407fe1c-79d5-4889-96e2-a5dde62398da';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Espiritu Mesa - Cocktail Bar & Seafood Restaurant', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Burgers / American', 'restaurant', 'Country Club / Main St', 33.41497098, -111.8350752, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Main Burgers (161 W Main St)
DELETE FROM discounts WHERE vendor_id = '811dc959-d8c5-4f14-87de-7bf76738c9ae';
DELETE FROM card_vendors WHERE vendor_id = '811dc959-d8c5-4f14-87de-7bf76738c9ae';
DELETE FROM vendors WHERE id = '811dc959-d8c5-4f14-87de-7bf76738c9ae';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Micky''s Hot Dogs', 'Mesa, Arizona 85210, United States', 'Mesa, Arizona 85210, United States', 'Mesa', 'American', 'restaurant', 'Center / Main St', 33.40805569, -111.83458595, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Majerle's Sports Grill (24 N 2nd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'dc46f00d-19ff-4175-a071-ae21f08612b3';
DELETE FROM card_vendors WHERE vendor_id = 'dc46f00d-19ff-4175-a071-ae21f08612b3';
DELETE FROM vendors WHERE id = 'dc46f00d-19ff-4175-a071-ae21f08612b3';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Tom''s Watch Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Sports Bar', 'bar', '3rd St / Jefferson', 33.44687322, -112.07105469, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Majerle's Sports Grill (24 N 2nd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'db5d49f5-b5b2-4e03-9c22-f260828e1157';
DELETE FROM card_vendors WHERE vendor_id = 'db5d49f5-b5b2-4e03-9c22-f260828e1157';
DELETE FROM vendors WHERE id = 'db5d49f5-b5b2-4e03-9c22-f260828e1157';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Tom''s Watch Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Sports bar', 'bar', 'Downtown Phx Hub / Jefferson St', 33.44687322, -112.07105469, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Majerle's Sports Grill (24 N 2nd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '196b39a3-5b0b-415e-9e21-aedc7e206789';
DELETE FROM card_vendors WHERE vendor_id = '196b39a3-5b0b-415e-9e21-aedc7e206789';
DELETE FROM vendors WHERE id = '196b39a3-5b0b-415e-9e21-aedc7e206789';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Tom''s Watch Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Sports bar', 'bar', 'Downtown Phx Hub / Washington St', 33.44687322, -112.07105469, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Majerle's Sports Grill (24 N 2nd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '1768f5e0-b031-4140-978f-3e0c857983ab';
DELETE FROM card_vendors WHERE vendor_id = '1768f5e0-b031-4140-978f-3e0c857983ab';
DELETE FROM vendors WHERE id = '1768f5e0-b031-4140-978f-3e0c857983ab';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Tom''s Watch Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Sports bar', 'bar', 'Downtown Phx Hub / Central Ave', 33.44687322, -112.07105469, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Majerle's Sports Grill (24 N 2nd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'b3ff5e14-e40c-457c-95f9-d1c5415008a2';
DELETE FROM card_vendors WHERE vendor_id = 'b3ff5e14-e40c-457c-95f9-d1c5415008a2';
DELETE FROM vendors WHERE id = 'b3ff5e14-e40c-457c-95f9-d1c5415008a2';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Tom''s Watch Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Sports Bar', 'bar', 'Downtown Phx Hub / 1st Ave', 33.44687322, -112.07105469, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Majerle's Sports Grill (24 N 2nd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '61799026-3560-4f74-aa7a-77c9cbf9a204';
DELETE FROM card_vendors WHERE vendor_id = '61799026-3560-4f74-aa7a-77c9cbf9a204';
DELETE FROM vendors WHERE id = '61799026-3560-4f74-aa7a-77c9cbf9a204';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Tom''s Watch Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Sports Bar', 'bar', '3rd St / Washington', 33.44687322, -112.07105469, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Malegría Cafe (1031 Grand Ave, Phoenix, AZ 85007)
DELETE FROM discounts WHERE vendor_id = '7beecac0-e8d4-4017-b8d9-bae293baa71d';
DELETE FROM card_vendors WHERE vendor_id = '7beecac0-e8d4-4017-b8d9-bae293baa71d';
DELETE FROM vendors WHERE id = '7beecac0-e8d4-4017-b8d9-bae293baa71d';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('A.T. Oasis Coffee & Tea Shop', 'Phoenix, Arizona 85007, United States', 'Phoenix, Arizona 85007, United States', 'Phoenix', 'Cafe, Coffee, & Tea', 'cafe', 'Downtown Phx Hub / 1st Ave', 33.45498485, -112.08274968, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Maleta Café @ ALAC (147 E Adams St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'ce116495-55fc-4a5f-ba3d-f425066f236e';
DELETE FROM card_vendors WHERE vendor_id = 'ce116495-55fc-4a5f-ba3d-f425066f236e';
DELETE FROM vendors WHERE id = 'ce116495-55fc-4a5f-ba3d-f425066f236e';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Maleta Cafe', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Cafe, Coffee, & Tea', 'cafe', 'Downtown Phx Hub / Jefferson St', 33.4491965, -112.0716609, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Maleta Café @ ALAC (147 E Adams St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '2c4abbaf-9c0e-49ee-bf5a-828cb6555353';
DELETE FROM card_vendors WHERE vendor_id = '2c4abbaf-9c0e-49ee-bf5a-828cb6555353';
DELETE FROM vendors WHERE id = '2c4abbaf-9c0e-49ee-bf5a-828cb6555353';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Maleta Cafe', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Cafe, Coffee, & Tea', 'cafe', 'Downtown Phx Hub / 1st Ave', 33.4491965, -112.0716609, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Maleta Café @ ALAC (147 E Adams St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'd15c5c8a-0c78-4672-838c-8d7a8b839903';
DELETE FROM card_vendors WHERE vendor_id = 'd15c5c8a-0c78-4672-838c-8d7a8b839903';
DELETE FROM vendors WHERE id = 'd15c5c8a-0c78-4672-838c-8d7a8b839903';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Maleta Cafe', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Cafe, Coffee, & Tea', 'cafe', 'Downtown Phx Hub / Central Ave', 33.4491965, -112.0716609, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Maleta Café @ ALAC (147 E Adams St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '77998c06-1f53-41eb-a2ba-57d21d16d10f';
DELETE FROM card_vendors WHERE vendor_id = '77998c06-1f53-41eb-a2ba-57d21d16d10f';
DELETE FROM vendors WHERE id = '77998c06-1f53-41eb-a2ba-57d21d16d10f';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Maleta Cafe', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Cafe, Coffee, & Tea', 'cafe', 'Downtown Phx Hub / Washington St', 33.4491965, -112.0716609, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Maricopa County Adult Probation (245 N Centennial Way, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = 'c8e4e858-427e-4b4b-9f63-4b916eabca35';
DELETE FROM card_vendors WHERE vendor_id = 'c8e4e858-427e-4b4b-9f63-4b916eabca35';
DELETE FROM vendors WHERE id = 'c8e4e858-427e-4b4b-9f63-4b916eabca35';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('CO+HOOTS Coworking', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Offices', 'other', 'Center / Main St', 33.41458337, -111.82576671, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Maricopa County Justice Museum and Learning Center (125 W Washington St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = '834be714-a46b-47f9-a316-3a5f6a9dbea8';
DELETE FROM card_vendors WHERE vendor_id = '834be714-a46b-47f9-a316-3a5f6a9dbea8';
DELETE FROM vendors WHERE id = '834be714-a46b-47f9-a316-3a5f6a9dbea8';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Arizona Financial Theatre', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Arts & Culture', 'other', 'Downtown Phx Hub / Washington St', 33.44878387451172, -112.07959747314452, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Maricopa County Justice Museum and Learning Center (125 W Washington St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = '12d777b8-ac82-4d44-9621-9425c7ddafce';
DELETE FROM card_vendors WHERE vendor_id = '12d777b8-ac82-4d44-9621-9425c7ddafce';
DELETE FROM vendors WHERE id = '12d777b8-ac82-4d44-9621-9425c7ddafce';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Arizona Financial Theatre', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Arts & Culture', 'other', 'Downtown Phx Hub / Central Ave', 33.44878387451172, -112.07959747314452, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Maricopa County Justice Museum and Learning Center (125 W Washington St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = 'c68bb5f4-541c-4c46-be16-aaa5e5010abf';
DELETE FROM card_vendors WHERE vendor_id = 'c68bb5f4-541c-4c46-be16-aaa5e5010abf';
DELETE FROM vendors WHERE id = 'c68bb5f4-541c-4c46-be16-aaa5e5010abf';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Arizona Financial Theatre', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Arts & Culture', 'other', 'Downtown Phx Hub / Jefferson St', 33.44878387451172, -112.07959747314452, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Maricopa County Justice Museum and Learning Center (125 W Washington St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = '0347b672-6129-4f26-9037-8a7be2e455fe';
DELETE FROM card_vendors WHERE vendor_id = '0347b672-6129-4f26-9037-8a7be2e455fe';
DELETE FROM vendors WHERE id = '0347b672-6129-4f26-9037-8a7be2e455fe';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Arizona Financial Theatre', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Arts & Culture', 'other', 'Downtown Phx Hub / 1st Ave', 33.44878387451172, -112.07959747314452, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Matilda's All Day Cafe (822 N 6th Ave, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = '10327355-6285-40a0-8a61-3e4e2eba2b1e';
DELETE FROM card_vendors WHERE vendor_id = '10327355-6285-40a0-8a61-3e4e2eba2b1e';
DELETE FROM vendors WHERE id = '10327355-6285-40a0-8a61-3e4e2eba2b1e';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('A.T. Oasis Coffee & Tea Shop', 'Phoenix, Arizona 85007, United States', 'Phoenix, Arizona 85007, United States', 'Phoenix', 'Cafe, Coffee, & Tea', 'cafe', 'Downtown Phx Hub / Washington St', 33.45498485, -112.08274968, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Matsuri Izakaya on Mill (699 S. Mill Avenue)
DELETE FROM discounts WHERE vendor_id = 'a58056ba-5a14-44a4-858d-3d7a978b24df';
DELETE FROM card_vendors WHERE vendor_id = 'a58056ba-5a14-44a4-858d-3d7a978b24df';
DELETE FROM vendors WHERE id = 'a58056ba-5a14-44a4-858d-3d7a978b24df';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Restaurant Huauchinango', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Asian', 'restaurant', 'Mill Ave / 3rd St', 33.4216054, -111.94386327, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Matsuri Izakaya on Mill (699 S. Mill Avenue)
DELETE FROM discounts WHERE vendor_id = '8dba2614-ca6e-4013-b40e-52004dac26cc';
DELETE FROM card_vendors WHERE vendor_id = '8dba2614-ca6e-4013-b40e-52004dac26cc';
DELETE FROM vendors WHERE id = '8dba2614-ca6e-4013-b40e-52004dac26cc';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Restaurant Huauchinango', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Asian', 'restaurant', 'Veterans Way / College Ave', 33.4216054, -111.94386327, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Matt's Barber Parlor (115 W McDowell Rd)
DELETE FROM discounts WHERE vendor_id = '4b188b05-8961-485c-b6a9-7d8dcc0b9395';
DELETE FROM card_vendors WHERE vendor_id = '4b188b05-8961-485c-b6a9-7d8dcc0b9395';
DELETE FROM vendors WHERE id = '4b188b05-8961-485c-b6a9-7d8dcc0b9395';
-- Maxine O. Bush Elementary School (South Central Phoenix)
DELETE FROM discounts WHERE vendor_id = '2fa06cfe-a858-42cc-b2e8-6f085ab631dd';
DELETE FROM card_vendors WHERE vendor_id = '2fa06cfe-a858-42cc-b2e8-6f085ab631dd';
DELETE FROM vendors WHERE id = '2fa06cfe-a858-42cc-b2e8-6f085ab631dd';
-- McDonald's (1730 E Main St, Mesa, AZ 85203)
DELETE FROM discounts WHERE vendor_id = '935c9a9f-4771-4967-aa25-d0fe72b5b470';
DELETE FROM card_vendors WHERE vendor_id = '935c9a9f-4771-4967-aa25-d0fe72b5b470';
DELETE FROM vendors WHERE id = '935c9a9f-4771-4967-aa25-d0fe72b5b470';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Salvadoreno Restaurant', 'Mesa, Arizona 85204, United States', 'Mesa, Arizona 85204, United States', 'Mesa', 'Fast food / American', 'restaurant', 'Gilbert Rd / Main St', 33.40981734, -111.78875331, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Medwell Med Spa (101 N 1st Ave)
DELETE FROM discounts WHERE vendor_id = '253af0e5-4adf-4f43-b6bf-5c9f4ace95d6';
DELETE FROM card_vendors WHERE vendor_id = '253af0e5-4adf-4f43-b6bf-5c9f4ace95d6';
DELETE FROM vendors WHERE id = '253af0e5-4adf-4f43-b6bf-5c9f4ace95d6';
-- Meet Fresh (Mekong Plaza)
DELETE FROM discounts WHERE vendor_id = '81d7ecca-8dc8-4b3b-bbf9-545e363f477e';
DELETE FROM card_vendors WHERE vendor_id = '81d7ecca-8dc8-4b3b-bbf9-545e363f477e';
DELETE FROM vendors WHERE id = '81d7ecca-8dc8-4b3b-bbf9-545e363f477e';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Blue Corn Cafe & Bakery - Mesa', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Taiwanese dessert', 'cafe', 'Sycamore / Main St', 33.4148661, -111.83225041, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Melinda's Alley (50 E Adams St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'eb6ae1bd-8357-4c29-b98e-49870b4be4c8';
DELETE FROM card_vendors WHERE vendor_id = 'eb6ae1bd-8357-4c29-b98e-49870b4be4c8';
DELETE FROM vendors WHERE id = 'eb6ae1bd-8357-4c29-b98e-49870b4be4c8';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Valley Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bar', 'bar', 'Downtown Phx Hub / Washington St', 33.45002872, -112.07400607, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Melinda's Alley (50 E Adams St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '88ad2669-bdac-4df2-96b7-290b5c7d6144';
DELETE FROM card_vendors WHERE vendor_id = '88ad2669-bdac-4df2-96b7-290b5c7d6144';
DELETE FROM vendors WHERE id = '88ad2669-bdac-4df2-96b7-290b5c7d6144';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Valley Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bar', 'bar', 'Downtown Phx Hub / Central Ave', 33.45002872, -112.07400607, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Melinda's Alley (50 E Adams St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '0dd4723b-3cd4-4977-bff4-a91d8a72feeb';
DELETE FROM card_vendors WHERE vendor_id = '0dd4723b-3cd4-4977-bff4-a91d8a72feeb';
DELETE FROM vendors WHERE id = '0dd4723b-3cd4-4977-bff4-a91d8a72feeb';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Bitter & Twisted Cocktail Parlour', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Speakeasy / cocktails', 'bar', 'Downtown Phx Hub / 1st Ave', 33.44708327, -112.07394677, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Melinda's Alley (50 E Adams St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '06373e3b-705a-4192-a756-e646b8c4434b';
DELETE FROM card_vendors WHERE vendor_id = '06373e3b-705a-4192-a756-e646b8c4434b';
DELETE FROM vendors WHERE id = '06373e3b-705a-4192-a756-e646b8c4434b';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Bitter & Twisted Cocktail Parlour', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Speakeasy / cocktails', 'bar', '3rd St / Jefferson', 33.44708327, -112.07394677, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Melinda's Alley (50 E Adams St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '359fd957-4fc3-4047-8466-e20394c086c5';
DELETE FROM card_vendors WHERE vendor_id = '359fd957-4fc3-4047-8466-e20394c086c5';
DELETE FROM vendors WHERE id = '359fd957-4fc3-4047-8466-e20394c086c5';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Bitter & Twisted Cocktail Parlour', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Speakeasy / cocktails', 'bar', '3rd St / Washington', 33.44708327, -112.07394677, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Melinda's Alley (50 E Adams St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '0e329745-d27f-4293-82e4-567d3bc9f512';
DELETE FROM card_vendors WHERE vendor_id = '0e329745-d27f-4293-82e4-567d3bc9f512';
DELETE FROM vendors WHERE id = '0e329745-d27f-4293-82e4-567d3bc9f512';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Valley Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bar', 'bar', 'Downtown Phx Hub / Jefferson St', 33.45002872, -112.07400607, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Menuderia Guanajuato (Menuderia Guanajuato, Phoenix, AZ)
DELETE FROM discounts WHERE vendor_id = '5144cfe0-62c1-4b50-9040-2760fc2d517d';
DELETE FROM card_vendors WHERE vendor_id = '5144cfe0-62c1-4b50-9040-2760fc2d517d';
DELETE FROM vendors WHERE id = '5144cfe0-62c1-4b50-9040-2760fc2d517d';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Pozoleria Mexican Food', 'Phoenix, Arizona 85008, United States', 'Phoenix, Arizona 85008, United States', 'Phoenix', 'Mexican / soups', 'restaurant', '24th St / Washington', 33.45111995, -112.02127387, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Menuderia Guanajuato (124 S 24th St, Phoenix, AZ 85034)
DELETE FROM discounts WHERE vendor_id = 'f634fc42-325f-4b6c-a365-44096781e974';
DELETE FROM card_vendors WHERE vendor_id = 'f634fc42-325f-4b6c-a365-44096781e974';
DELETE FROM vendors WHERE id = 'f634fc42-325f-4b6c-a365-44096781e974';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Panchitas Mexican Food', 'Phoenix, Arizona 85034, United States', 'Phoenix, Arizona 85034, United States', 'Phoenix', 'Mexican / soups', 'restaurant', '24th St / Jefferson', 33.45069273, -112.02991883, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Mesa Plumbing Company (116 W Broadway Rd, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = '4e8b6ebc-1d87-49dd-ab39-b2479e4d73c7';
DELETE FROM card_vendors WHERE vendor_id = '4e8b6ebc-1d87-49dd-ab39-b2479e4d73c7';
DELETE FROM vendors WHERE id = '4e8b6ebc-1d87-49dd-ab39-b2479e4d73c7';
-- Mesa Violin Studios (213 N Morris St, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = 'e5c49a6f-827d-4989-bb56-9fb24c014cd4';
DELETE FROM card_vendors WHERE vendor_id = 'e5c49a6f-827d-4989-bb56-9fb24c014cd4';
DELETE FROM vendors WHERE id = 'e5c49a6f-827d-4989-bb56-9fb24c014cd4';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Celestial', 'Mesa, Arizona 85210, United States', 'Mesa, Arizona 85210, United States', 'Mesa', 'Offices', 'other', 'Country Club / Main St', 33.41426078, -111.84075065, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Metro Marche - Convention Center Food Court (100 N 3rd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '052f1174-ea22-4ebf-b65e-e7c52a389396';
DELETE FROM card_vendors WHERE vendor_id = '052f1174-ea22-4ebf-b65e-e7c52a389396';
DELETE FROM vendors WHERE id = '052f1174-ea22-4ebf-b65e-e7c52a389396';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Uppercut', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Dining', 'restaurant', 'Downtown Phx Hub / 1st Ave', 33.4520755, -112.06931678, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Metro Marche - Convention Center Food Court (100 N 3rd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '134779f1-ce5c-4421-9b75-5441023d466e';
DELETE FROM card_vendors WHERE vendor_id = '134779f1-ce5c-4421-9b75-5441023d466e';
DELETE FROM vendors WHERE id = '134779f1-ce5c-4421-9b75-5441023d466e';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Uppercut', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Dining', 'restaurant', 'Downtown Phx Hub / Central Ave', 33.4520755, -112.06931678, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Metro Marche - Convention Center Food Court (100 N 3rd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'ccc8f3bb-92c2-4beb-bcf4-f45a37c1e657';
DELETE FROM card_vendors WHERE vendor_id = 'ccc8f3bb-92c2-4beb-bcf4-f45a37c1e657';
DELETE FROM vendors WHERE id = 'ccc8f3bb-92c2-4beb-bcf4-f45a37c1e657';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Uppercut', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Dining', 'restaurant', 'Downtown Phx Hub / Washington St', 33.4520755, -112.06931678, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Metro Marche - Convention Center Food Court (100 N 3rd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'f50e0200-56c0-49df-9318-74f3b74aca12';
DELETE FROM card_vendors WHERE vendor_id = 'f50e0200-56c0-49df-9318-74f3b74aca12';
DELETE FROM vendors WHERE id = 'f50e0200-56c0-49df-9318-74f3b74aca12';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Uppercut', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Dining', 'restaurant', 'Downtown Phx Hub / Jefferson St', 33.4520755, -112.06931678, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Mia Culpa Cocktail Lounge (80 S Rio Salado Pkwy)
DELETE FROM discounts WHERE vendor_id = '8bcb1c67-7907-4876-9f9b-bf39721514d7';
DELETE FROM card_vendors WHERE vendor_id = '8bcb1c67-7907-4876-9f9b-bf39721514d7';
DELETE FROM vendors WHERE id = '8bcb1c67-7907-4876-9f9b-bf39721514d7';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('The Keg Steakhouse + Bar', 'Tempe, Arizona 85288, United States', 'Tempe, Arizona 85288, United States', 'Tempe', 'Fine Dining / Nightlife', 'bar', 'University Dr / Rural Rd', 33.43267923, -111.90723119, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- MidFirst Bank — ASU (411 N Central Ave)
DELETE FROM discounts WHERE vendor_id = '18491772-17c7-41e8-986d-3e46abfc9f15';
DELETE FROM card_vendors WHERE vendor_id = '18491772-17c7-41e8-986d-3e46abfc9f15';
DELETE FROM vendors WHERE id = '18491772-17c7-41e8-986d-3e46abfc9f15';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Chase Tower', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Banks', 'other', 'Downtown Phx Hub / Washington St', 33.45086669921875, -112.07318878173828, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Millie's Boutique (95 W 4th St, Tempe, AZ 85281)
DELETE FROM discounts WHERE vendor_id = 'e37a76bf-8766-4dfb-8ca6-fd8c3fb4a951';
DELETE FROM card_vendors WHERE vendor_id = 'e37a76bf-8766-4dfb-8ca6-fd8c3fb4a951';
DELETE FROM vendors WHERE id = 'e37a76bf-8766-4dfb-8ca6-fd8c3fb4a951';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Tempe Sister Cities', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Books & Gifts / Nonprofit Organizations / Government', 'boutique', 'Mill Ave / 3rd St', 33.42611782, -111.94109986, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Millie's Boutique (95 W 4th St, Tempe, AZ 85281)
DELETE FROM discounts WHERE vendor_id = 'b5b57175-ebcf-4c06-9b9e-d46ef9506512';
DELETE FROM card_vendors WHERE vendor_id = 'b5b57175-ebcf-4c06-9b9e-d46ef9506512';
DELETE FROM vendors WHERE id = 'b5b57175-ebcf-4c06-9b9e-d46ef9506512';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Tempe Sister Cities', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Books & Gifts / Nonprofit Organizations / Government', 'boutique', 'Veterans Way / College Ave', 33.42611782, -111.94109986, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Momento Studios (56 S Center St, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '84117dba-080a-4fec-9531-606cb5f7c254';
DELETE FROM card_vendors WHERE vendor_id = '84117dba-080a-4fec-9531-606cb5f7c254';
DELETE FROM vendors WHERE id = '84117dba-080a-4fec-9531-606cb5f7c254';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Ivan Martinez Photography', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Photography', 'other', 'Center / Main St', 33.41789214, -111.82833143, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Momento Studios (56 S Center St, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = 'c50a7c73-6e7a-4a61-b9f3-96baaae308ed';
DELETE FROM card_vendors WHERE vendor_id = 'c50a7c73-6e7a-4a61-b9f3-96baaae308ed';
DELETE FROM vendors WHERE id = 'c50a7c73-6e7a-4a61-b9f3-96baaae308ed';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Ivan Martinez Photography', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Photography', 'other', 'Country Club / Main St', 33.41789214, -111.82833143, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- MQ's Barber Shop (1336 E Apache Blvd)
DELETE FROM discounts WHERE vendor_id = '46708a51-144b-47e9-b1dc-d78e153c1461';
DELETE FROM card_vendors WHERE vendor_id = '46708a51-144b-47e9-b1dc-d78e153c1461';
DELETE FROM vendors WHERE id = '46708a51-144b-47e9-b1dc-d78e153c1461';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Terminal Barber Shop 1', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Phoenix', 'Barber', 'beauty', 'Dorsey Ln / Apache Blvd', 33.41524119, -111.91844515, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Mr. Pancho (1700 E Main St, Mesa, AZ 85203)
DELETE FROM discounts WHERE vendor_id = '7531c4ea-4211-49a4-a2dd-3895a326bbc0';
DELETE FROM card_vendors WHERE vendor_id = '7531c4ea-4211-49a4-a2dd-3895a326bbc0';
DELETE FROM vendors WHERE id = '7531c4ea-4211-49a4-a2dd-3895a326bbc0';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Filiberto''s Mexican Food', 'Mesa, Arizona 85203, United States', 'Mesa, Arizona 85203, United States', 'Mesa', 'Mexican', 'restaurant', 'Gilbert Rd / Main St', 33.4154545, -111.79907147, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Muse (100 E Camelback Rd)
DELETE FROM discounts WHERE vendor_id = 'e94de3a1-2b1b-4b6c-9580-cb7449afec3e';
DELETE FROM card_vendors WHERE vendor_id = 'e94de3a1-2b1b-4b6c-9580-cb7449afec3e';
DELETE FROM vendors WHERE id = 'e94de3a1-2b1b-4b6c-9580-cb7449afec3e';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Men''s Apparel Club', 'Phoenix, Arizona 85012, United States', 'Phoenix, Arizona 85012, United States', 'Phoenix', 'women''s apparel/shoes/jewelry/gifts', 'boutique', '19th Ave / Camelback', 33.50648576, -112.07442943, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- My Pie (777 S College Ave, Tempe, AZ)
DELETE FROM discounts WHERE vendor_id = 'e7bba820-e3ec-4d29-b482-f711f3701ee0';
DELETE FROM card_vendors WHERE vendor_id = 'e7bba820-e3ec-4d29-b482-f711f3701ee0';
DELETE FROM vendors WHERE id = 'e7bba820-e3ec-4d29-b482-f711f3701ee0';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('North Italia', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Italian', 'restaurant', 'Mill Ave / 3rd St', 33.42435791, -111.92720779, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- My Pie (777 S College Ave, Tempe, AZ)
DELETE FROM discounts WHERE vendor_id = '33b185a4-3615-4351-9e99-e1f0789b6f2b';
DELETE FROM card_vendors WHERE vendor_id = '33b185a4-3615-4351-9e99-e1f0789b6f2b';
DELETE FROM vendors WHERE id = '33b185a4-3615-4351-9e99-e1f0789b6f2b';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('North Italia', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Italian', 'restaurant', 'Veterans Way / College Ave', 33.42435791, -111.92720779, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- My Pie (777 S College Ave, Tempe, AZ)
DELETE FROM discounts WHERE vendor_id = 'f51e0d63-2ff2-4a3d-a945-4fecfc9d5a0b';
DELETE FROM card_vendors WHERE vendor_id = 'f51e0d63-2ff2-4a3d-a945-4fecfc9d5a0b';
DELETE FROM vendors WHERE id = 'f51e0d63-2ff2-4a3d-a945-4fecfc9d5a0b';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('North Italia', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Italian', 'restaurant', 'University Dr / Rural Rd', 33.42435791, -111.92720779, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Nails2pretty (1212 E Apache Blvd #104)
DELETE FROM discounts WHERE vendor_id = 'efc6ef1f-80f9-4827-a3dd-ed2e8f7511a4';
DELETE FROM card_vendors WHERE vendor_id = 'efc6ef1f-80f9-4827-a3dd-ed2e8f7511a4';
DELETE FROM vendors WHERE id = 'efc6ef1f-80f9-4827-a3dd-ed2e8f7511a4';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('SIS Nails and Lashes', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Phoenix', 'Nails', 'beauty', 'Dorsey Ln / Apache Blvd', 33.41521341, -111.91984333, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Nandini Indian Cuisine (1845 E Broadway Rd, Tempe, AZ 85282)
DELETE FROM discounts WHERE vendor_id = '887fa545-0060-4237-bed2-83160de7948f';
DELETE FROM card_vendors WHERE vendor_id = '887fa545-0060-4237-bed2-83160de7948f';
DELETE FROM vendors WHERE id = '887fa545-0060-4237-bed2-83160de7948f';
-- Native Grill & Wings (10004 N 26th Dr, Phoenix, AZ 85021)
DELETE FROM discounts WHERE vendor_id = 'aabb2c0a-c02a-40d3-85b3-00753a5347ce';
DELETE FROM card_vendors WHERE vendor_id = 'aabb2c0a-c02a-40d3-85b3-00753a5347ce';
DELETE FROM vendors WHERE id = 'aabb2c0a-c02a-40d3-85b3-00753a5347ce';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Olive Garden Italian Restaurant', 'Phoenix, Arizona 85051, United States', 'Phoenix, Arizona 85051, United States', 'Phoenix', 'Wings / sports bar', 'restaurant', 'Dunlap / 25th Ave', 33.58139015, -112.11816449, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- New York Life Insurance (123 N Centennial Way, #114, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = 'f100fa21-0716-477e-a55a-1877aedabd36';
DELETE FROM card_vendors WHERE vendor_id = 'f100fa21-0716-477e-a55a-1877aedabd36';
DELETE FROM vendors WHERE id = 'f100fa21-0716-477e-a55a-1877aedabd36';
-- New York Life Insurance (123 N Centennial Way, #114, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = 'eb3b688a-2689-4b43-a764-59577738965f';
DELETE FROM card_vendors WHERE vendor_id = 'eb3b688a-2689-4b43-a764-59577738965f';
DELETE FROM vendors WHERE id = 'eb3b688a-2689-4b43-a764-59577738965f';
-- Novel Ice Cream (110 E 5th St)
DELETE FROM discounts WHERE vendor_id = 'e5be98fc-19be-42d8-bcce-0c8199ef7d88';
DELETE FROM card_vendors WHERE vendor_id = 'e5be98fc-19be-42d8-bcce-0c8199ef7d88';
DELETE FROM vendors WHERE id = 'e5be98fc-19be-42d8-bcce-0c8199ef7d88';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Insomnia Cookies', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Desserts', 'cafe', 'Veterans Way / College Ave', 33.42206651, -111.93706623, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Novel Ice Cream (110 E 5th St)
DELETE FROM discounts WHERE vendor_id = '96875467-1441-4a5b-9898-7a62807730c8';
DELETE FROM card_vendors WHERE vendor_id = '96875467-1441-4a5b-9898-7a62807730c8';
DELETE FROM vendors WHERE id = '96875467-1441-4a5b-9898-7a62807730c8';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Insomnia Cookies', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Desserts', 'cafe', 'Mill Ave / 3rd St', 33.42206651, -111.93706623, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- NW Coffee (101 E Buchanan St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '68e4a0c1-9287-44e7-85a1-0571a87d709c';
DELETE FROM card_vendors WHERE vendor_id = '68e4a0c1-9287-44e7-85a1-0571a87d709c';
DELETE FROM vendors WHERE id = '68e4a0c1-9287-44e7-85a1-0571a87d709c';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Maleta Cafe', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Cafe, Coffee, & Tea', 'cafe', 'Downtown Phx Hub / Washington St', 33.4491965, -112.0716609, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- NW Coffee (101 E Buchanan St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '16d71032-8d9d-4172-8c3d-1fa4c31c0747';
DELETE FROM card_vendors WHERE vendor_id = '16d71032-8d9d-4172-8c3d-1fa4c31c0747';
DELETE FROM vendors WHERE id = '16d71032-8d9d-4172-8c3d-1fa4c31c0747';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Maleta Cafe', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Cafe, Coffee, & Tea', 'cafe', 'Downtown Phx Hub / Jefferson St', 33.4491965, -112.0716609, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- NW Coffee (101 E Buchanan St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '2ae5f2f7-66ef-46d6-988d-b0603b67d533';
DELETE FROM card_vendors WHERE vendor_id = '2ae5f2f7-66ef-46d6-988d-b0603b67d533';
DELETE FROM vendors WHERE id = '2ae5f2f7-66ef-46d6-988d-b0603b67d533';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Maleta Cafe', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Cafe, Coffee, & Tea', 'cafe', 'Downtown Phx Hub / Central Ave', 33.4491965, -112.0716609, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- NW Coffee (101 E Buchanan St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'c898d627-e8ad-42ed-978d-1772a219bd56';
DELETE FROM card_vendors WHERE vendor_id = 'c898d627-e8ad-42ed-978d-1772a219bd56';
DELETE FROM vendors WHERE id = 'c898d627-e8ad-42ed-978d-1772a219bd56';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Maleta Cafe', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Cafe, Coffee, & Tea', 'cafe', 'Downtown Phx Hub / 1st Ave', 33.4491965, -112.0716609, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Oakwood Creative Care (247 N Macdonald, Suite 102, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '5ce6430e-5946-4f60-8f70-6b174d3a77dd';
DELETE FROM card_vendors WHERE vendor_id = '5ce6430e-5946-4f60-8f70-6b174d3a77dd';
DELETE FROM vendors WHERE id = '5ce6430e-5946-4f60-8f70-6b174d3a77dd';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Town Center', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Non-Profit', 'other', 'Center / Main St', 33.42133546, -111.83327873, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Onyx Style Collective (610 E Roosevelt St #133)
DELETE FROM discounts WHERE vendor_id = 'a389916b-0358-4c08-912e-9cf0dbf1dad4';
DELETE FROM card_vendors WHERE vendor_id = 'a389916b-0358-4c08-912e-9cf0dbf1dad4';
DELETE FROM vendors WHERE id = 'a389916b-0358-4c08-912e-9cf0dbf1dad4';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Bunky Boutique', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'clothing/fashion', 'boutique', 'Roosevelt / Central Ave', 33.45897414, -112.07344314, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Opie Chiropractic Office (110 S Mesa Dr, #4, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = '77edab93-bdf3-4329-956a-dc0e9ce8fdcb';
DELETE FROM card_vendors WHERE vendor_id = '77edab93-bdf3-4329-956a-dc0e9ce8fdcb';
DELETE FROM vendors WHERE id = '77edab93-bdf3-4329-956a-dc0e9ce8fdcb';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('City of Mesa Health and Wellness Center', 'Mesa, Arizona 85210, United States', 'Mesa, Arizona 85210, United States', 'Mesa', 'Health & Wellness', 'beauty', 'Center / Main St', 33.41358121, -111.82537922, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Opie Chiropractic Office (110 S Mesa Dr, #4, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = 'c72833f3-f494-4d1a-8f14-2b7e7eafad2b';
DELETE FROM card_vendors WHERE vendor_id = 'c72833f3-f494-4d1a-8f14-2b7e7eafad2b';
DELETE FROM vendors WHERE id = 'c72833f3-f494-4d1a-8f14-2b7e7eafad2b';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('City of Mesa Health and Wellness Center', 'Mesa, Arizona 85210, United States', 'Mesa, Arizona 85210, United States', 'Mesa', 'Health & Wellness', 'beauty', 'Mesa Dr / Main St', 33.41358121, -111.82537922, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Original Chop Shop (222 E University Dr, Tempe, AZ 85281)
DELETE FROM discounts WHERE vendor_id = '7529fee4-9334-42e6-a049-1955184f941d';
DELETE FROM card_vendors WHERE vendor_id = '7529fee4-9334-42e6-a049-1955184f941d';
DELETE FROM vendors WHERE id = '7529fee4-9334-42e6-a049-1955184f941d';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Ike''s Love and Sandwiches', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Coffee, Tea & Juice Cafes / Deli & Quick Eats / American', 'restaurant', 'Veterans Way / College Ave', 33.42385315, -111.93969974, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Original Chop Shop (222 E University Dr, Tempe, AZ 85281)
DELETE FROM discounts WHERE vendor_id = 'b28bf9b2-5bc2-4862-96b3-f95a9dbc8f2f';
DELETE FROM card_vendors WHERE vendor_id = 'b28bf9b2-5bc2-4862-96b3-f95a9dbc8f2f';
DELETE FROM vendors WHERE id = 'b28bf9b2-5bc2-4862-96b3-f95a9dbc8f2f';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Ike''s Love and Sandwiches', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Coffee, Tea & Juice Cafes / Deli & Quick Eats / American', 'restaurant', 'Mill Ave / 3rd St', 33.42385315, -111.93969974, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Orthopedic Performance Therapy (303 N Centennial Way, #100, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '209c91ef-168b-49e2-942e-f3cb4eb386c2';
DELETE FROM card_vendors WHERE vendor_id = '209c91ef-168b-49e2-942e-f3cb4eb386c2';
DELETE FROM vendors WHERE id = '209c91ef-168b-49e2-942e-f3cb4eb386c2';
-- Outback Steakhouse (9801 N Black Canyon Hwy, Phoenix, AZ 85021)
DELETE FROM discounts WHERE vendor_id = '89120808-9b67-47e8-ae8c-c8cc8bca9f31';
DELETE FROM card_vendors WHERE vendor_id = '89120808-9b67-47e8-ae8c-c8cc8bca9f31';
DELETE FROM vendors WHERE id = '89120808-9b67-47e8-ae8c-c8cc8bca9f31';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('LongHorn Steakhouse', 'Phoenix, Arizona 85051, United States', 'Phoenix, Arizona 85051, United States', 'Phoenix', 'Steakhouse', 'restaurant', 'Dunlap / 25th Ave', 33.57803551, -112.11818602, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Outback Steakhouse (9801 N Black Canyon Hwy, Phoenix, AZ 85021)
DELETE FROM discounts WHERE vendor_id = 'acdf0790-03a3-44c6-8f8f-b4d28f16ed4b';
DELETE FROM card_vendors WHERE vendor_id = 'acdf0790-03a3-44c6-8f8f-b4d28f16ed4b';
DELETE FROM vendors WHERE id = 'acdf0790-03a3-44c6-8f8f-b4d28f16ed4b';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('LongHorn Steakhouse', 'Phoenix, Arizona 85051, United States', 'Phoenix, Arizona 85051, United States', 'Phoenix', 'Steakhouse', 'restaurant', 'Metro Parkway', 33.57803551, -112.11818602, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Paco's Tacos & Sip (144 S Mesa Drive, Suite G, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = 'c3b78ae4-486d-49b1-bac6-04bda34c3326';
DELETE FROM card_vendors WHERE vendor_id = 'c3b78ae4-486d-49b1-bac6-04bda34c3326';
DELETE FROM vendors WHERE id = 'c3b78ae4-486d-49b1-bac6-04bda34c3326';
-- Paco's Tacos & Sip (144 S Mesa Dr, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = '8a3b698c-844e-4eb7-918d-83d7b51c3f92';
DELETE FROM card_vendors WHERE vendor_id = '8a3b698c-844e-4eb7-918d-83d7b51c3f92';
DELETE FROM vendors WHERE id = '8a3b698c-844e-4eb7-918d-83d7b51c3f92';
-- Papa Joe's Fish & Nque (2019 W Bethany Home Rd, Phoenix, AZ 85015)
DELETE FROM discounts WHERE vendor_id = '6ea6534e-71ea-4ee0-96b1-49667cff732f';
DELETE FROM card_vendors WHERE vendor_id = '6ea6534e-71ea-4ee0-96b1-49667cff732f';
DELETE FROM vendors WHERE id = '6ea6534e-71ea-4ee0-96b1-49667cff732f';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Oaxaca Restaurant', 'Phoenix, Arizona 85015, United States', 'Phoenix, Arizona 85015, United States', 'Phoenix', 'Seafood', 'restaurant', 'Montebello / 19th Ave', 33.52449101, -112.10959193, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Papago's Cafe Grill & Deli (1500 N Priest Dr, Tempe, AZ 85281)
DELETE FROM discounts WHERE vendor_id = '623462e8-0469-4724-bf6d-07e3dffc402f';
DELETE FROM card_vendors WHERE vendor_id = '623462e8-0469-4724-bf6d-07e3dffc402f';
DELETE FROM vendors WHERE id = '623462e8-0469-4724-bf6d-07e3dffc402f';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('The Corporate Deli', 'Tempe, Arizona 85288, United States', 'Tempe, Arizona 85288, United States', 'Tempe', 'Deli / breakfast / lunch', 'restaurant', 'Priest Dr / Washington St', 33.44472115, -111.95597927, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Paradise Hawaiian BBQ (18 W Adams St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '51001c8b-19f3-432b-b1b2-cce47904e6ca';
DELETE FROM card_vendors WHERE vendor_id = '51001c8b-19f3-432b-b1b2-cce47904e6ca';
DELETE FROM vendors WHERE id = '51001c8b-19f3-432b-b1b2-cce47904e6ca';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mo'' Bettahs Hawaiian Style Food', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Hawaiian', 'restaurant', 'Downtown Phx Hub / Washington St', 33.44784061, -112.07481187, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Paradise Hawaiian BBQ (18 W Adams St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '16785861-1cf6-4c07-a523-5a128bf7e0e0';
DELETE FROM card_vendors WHERE vendor_id = '16785861-1cf6-4c07-a523-5a128bf7e0e0';
DELETE FROM vendors WHERE id = '16785861-1cf6-4c07-a523-5a128bf7e0e0';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mo'' Bettahs Hawaiian Style Food', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Hawaiian', 'restaurant', '3rd St / Jefferson', 33.44784061, -112.07481187, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Paradise Hawaiian BBQ (18 W Adams St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'd60f6115-d86b-4a88-8301-7b9d84160548';
DELETE FROM card_vendors WHERE vendor_id = 'd60f6115-d86b-4a88-8301-7b9d84160548';
DELETE FROM vendors WHERE id = 'd60f6115-d86b-4a88-8301-7b9d84160548';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mo'' Bettahs Hawaiian Style Food', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Hawaiian', 'restaurant', '3rd St / Washington', 33.44784061, -112.07481187, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Paradise Hawaiian BBQ (18 W Adams St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = '27dd5115-8b5b-46f8-a9c0-77ca6e063b4f';
DELETE FROM card_vendors WHERE vendor_id = '27dd5115-8b5b-46f8-a9c0-77ca6e063b4f';
DELETE FROM vendors WHERE id = '27dd5115-8b5b-46f8-a9c0-77ca6e063b4f';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mo'' Bettahs Hawaiian Style Food', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'American', 'restaurant', 'Downtown Phx Hub / Jefferson St', 33.44784061, -112.07481187, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Paradise Hawaiian BBQ (18 W Adams St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = 'e15eeab9-9722-4c86-87ba-b0b99dd9e634';
DELETE FROM card_vendors WHERE vendor_id = 'e15eeab9-9722-4c86-87ba-b0b99dd9e634';
DELETE FROM vendors WHERE id = 'e15eeab9-9722-4c86-87ba-b0b99dd9e634';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mo'' Bettahs Hawaiian Style Food', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'American', 'restaurant', 'Downtown Phx Hub / Central Ave', 33.44784061, -112.07481187, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Paradise Hawaiian BBQ (18 W Adams St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = '95addb48-73e1-41b4-a330-5c0078397157';
DELETE FROM card_vendors WHERE vendor_id = '95addb48-73e1-41b4-a330-5c0078397157';
DELETE FROM vendors WHERE id = '95addb48-73e1-41b4-a330-5c0078397157';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mo'' Bettahs Hawaiian Style Food', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'American', 'restaurant', 'Downtown Phx Hub / 1st Ave', 33.44784061, -112.07481187, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Paradise Hawaiian BBQ (18 W Adams St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = '73183e79-caaa-4744-8cd0-6f693c0e4051';
DELETE FROM card_vendors WHERE vendor_id = '73183e79-caaa-4744-8cd0-6f693c0e4051';
DELETE FROM vendors WHERE id = '73183e79-caaa-4744-8cd0-6f693c0e4051';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mo'' Bettahs Hawaiian Style Food', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Hawaiian', 'restaurant', 'Washington / Central Ave', 33.44784061, -112.07481187, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Passey Bond Company (28 N Center St, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '973ae43f-a2ca-4581-9517-04a2bcee8b9b';
DELETE FROM card_vendors WHERE vendor_id = '973ae43f-a2ca-4581-9517-04a2bcee8b9b';
DELETE FROM vendors WHERE id = '973ae43f-a2ca-4581-9517-04a2bcee8b9b';
-- Passey Bond Company (28 N Center St, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '0b7eebef-2620-4e8e-8d16-09ce3fd3664c';
DELETE FROM card_vendors WHERE vendor_id = '0b7eebef-2620-4e8e-8d16-09ce3fd3664c';
DELETE FROM vendors WHERE id = '0b7eebef-2620-4e8e-8d16-09ce3fd3664c';
-- Passey Realty & Investment Co. (24 N Center St, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '0af49adb-fac7-4d04-9c99-3662be0c0d27';
DELETE FROM card_vendors WHERE vendor_id = '0af49adb-fac7-4d04-9c99-3662be0c0d27';
DELETE FROM vendors WHERE id = '0af49adb-fac7-4d04-9c99-3662be0c0d27';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('CO+HOOTS Coworking', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Offices', 'other', 'Center / Main St', 33.41458337, -111.82576671, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Passey Realty & Investment Co. (24 N Center St, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = 'fe3fed27-84c0-487d-bada-b3a66577886c';
DELETE FROM card_vendors WHERE vendor_id = 'fe3fed27-84c0-487d-bada-b3a66577886c';
DELETE FROM vendors WHERE id = 'fe3fed27-84c0-487d-bada-b3a66577886c';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('CO+HOOTS Coworking', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Offices', 'other', 'Country Club / Main St', 33.41458337, -111.82576671, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Paul McCoy's Laundry & Dry Cleaners (1646 E Washington St)
DELETE FROM discounts WHERE vendor_id = '1cbf37c4-7e21-4149-9eb1-87d4e94a2b8e';
DELETE FROM card_vendors WHERE vendor_id = '1cbf37c4-7e21-4149-9eb1-87d4e94a2b8e';
DELETE FROM vendors WHERE id = '1cbf37c4-7e21-4149-9eb1-87d4e94a2b8e';
-- Pedal Haus Brewery (214 W Roosevelt St, Ste 4, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = '352d2929-d616-4cb7-8c1d-9f7ac07bb6f3';
DELETE FROM card_vendors WHERE vendor_id = '352d2929-d616-4cb7-8c1d-9f7ac07bb6f3';
DELETE FROM vendors WHERE id = '352d2929-d616-4cb7-8c1d-9f7ac07bb6f3';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Cobra Arcade Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Brewery', 'bar', 'Roosevelt / Central Ave', 33.45683558, -112.07100936, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Pedal Haus Brewery (201 W Main St, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '5d1513ea-8e73-4d17-be53-9a3a1c35ac43';
DELETE FROM card_vendors WHERE vendor_id = '5d1513ea-8e73-4d17-be53-9a3a1c35ac43';
DELETE FROM vendors WHERE id = '5d1513ea-8e73-4d17-be53-9a3a1c35ac43';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Cider Corps Mesa', 'Mesa, Arizona 85210, United States', 'Mesa, Arizona 85210, United States', 'Mesa', 'Brewery / beer / burgers / pizza', 'bar', 'Country Club / Main St', 33.4140886, -111.83649344, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Pedal Haus Brewery (214 E Roosevelt St, Suite 4)
DELETE FROM discounts WHERE vendor_id = 'ae27e7cc-e187-4a6a-bd6e-65bc8b8c2eaf';
DELETE FROM card_vendors WHERE vendor_id = 'ae27e7cc-e187-4a6a-bd6e-65bc8b8c2eaf';
DELETE FROM vendors WHERE id = 'ae27e7cc-e187-4a6a-bd6e-65bc8b8c2eaf';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Greenwood Brewing', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Brewery', 'bar', 'Downtown Phx Hub / Washington St', 33.45857972, -112.06783163, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Pepe's Taco Villa (2108 W Camelback Rd, Phoenix, AZ 85015)
DELETE FROM discounts WHERE vendor_id = '3e982297-a7c6-4537-ab9a-c6f9c0289f71';
DELETE FROM card_vendors WHERE vendor_id = '3e982297-a7c6-4537-ab9a-c6f9c0289f71';
DELETE FROM vendors WHERE id = '3e982297-a7c6-4537-ab9a-c6f9c0289f71';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Filiberto''s Mexican Food', 'Phoenix, Arizona 85015, United States', 'Phoenix, Arizona 85015, United States', 'Phoenix', 'Mexican', 'restaurant', '19th Ave / Camelback', 33.50974651, -112.10888546, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Perspective Barbershop (400 N 2nd Ave #F)
DELETE FROM discounts WHERE vendor_id = 'fc40b2f2-2a72-4ec0-a629-c81685b17198';
DELETE FROM card_vendors WHERE vendor_id = 'fc40b2f2-2a72-4ec0-a629-c81685b17198';
DELETE FROM vendors WHERE id = 'fc40b2f2-2a72-4ec0-a629-c81685b17198';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('The Local Barber and Shop', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Barber', 'beauty', '3rd St / Jefferson', 33.45000782, -112.0740024, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Perspective Barbershop (400 N 2nd Ave #F)
DELETE FROM discounts WHERE vendor_id = '8d92de4b-32d1-4fa8-8588-30d6b684bb8e';
DELETE FROM card_vendors WHERE vendor_id = '8d92de4b-32d1-4fa8-8588-30d6b684bb8e';
DELETE FROM vendors WHERE id = '8d92de4b-32d1-4fa8-8588-30d6b684bb8e';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('The Local Barber and Shop', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Barber', 'beauty', 'Downtown Phx Hub / Central Ave', 33.45000782, -112.0740024, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Perspective Barbershop (400 N 2nd Ave #F)
DELETE FROM discounts WHERE vendor_id = 'a66f05f6-db0f-4faf-8f2a-ff260ff3a9c1';
DELETE FROM card_vendors WHERE vendor_id = 'a66f05f6-db0f-4faf-8f2a-ff260ff3a9c1';
DELETE FROM vendors WHERE id = 'a66f05f6-db0f-4faf-8f2a-ff260ff3a9c1';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('The Local Barber and Shop', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Barber', 'beauty', '3rd St / Washington', 33.45000782, -112.0740024, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Phantom Fox Beer Co. (150 W Main St)
DELETE FROM discounts WHERE vendor_id = 'cd1eb190-58e5-410d-ae35-7bfaabe9bbe2';
DELETE FROM card_vendors WHERE vendor_id = 'cd1eb190-58e5-410d-ae35-7bfaabe9bbe2';
DELETE FROM vendors WHERE id = 'cd1eb190-58e5-410d-ae35-7bfaabe9bbe2';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('B.R.I. Taproom and Arcade', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Bars, Breweries & Taprooms', 'bar', 'Center / Main St', 33.41489016, -111.83737401, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Phantom Fox Beer Co. (150 W Main St, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = 'f13804f2-3d93-4b8b-a947-7bbbcef75349';
DELETE FROM card_vendors WHERE vendor_id = 'f13804f2-3d93-4b8b-a947-7bbbcef75349';
DELETE FROM vendors WHERE id = 'f13804f2-3d93-4b8b-a947-7bbbcef75349';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Pedal Haus Brewery - Mesa', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Brewery / beer', 'bar', 'Country Club / Main St', 33.41473684, -111.83702554, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Phantom Fox Beer Company I Goat & Ram Pizza (525 S Mill Ave)
DELETE FROM discounts WHERE vendor_id = 'c3b6df7a-111c-441a-9844-ef0a293bfd71';
DELETE FROM card_vendors WHERE vendor_id = 'c3b6df7a-111c-441a-9844-ef0a293bfd71';
DELETE FROM vendors WHERE id = 'c3b6df7a-111c-441a-9844-ef0a293bfd71';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Culinary Dropout', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'American', 'restaurant', 'Mill Ave / 3rd St', 33.42869353, -111.94402648, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Phantom Fox Beer Company I Goat & Ram Pizza (525 S Mill Ave)
DELETE FROM discounts WHERE vendor_id = 'f07f970c-f56a-41c3-978b-b4b136f2eedf';
DELETE FROM card_vendors WHERE vendor_id = 'f07f970c-f56a-41c3-978b-b4b136f2eedf';
DELETE FROM vendors WHERE id = 'f07f970c-f56a-41c3-978b-b4b136f2eedf';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Culinary Dropout', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'American', 'restaurant', 'Veterans Way / College Ave', 33.42869353, -111.94402648, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Phở Thành Restaurant (1702 W Camelback Rd, Phoenix, AZ 85015)
DELETE FROM discounts WHERE vendor_id = '0e0308f8-d334-4f05-ac6a-5263c7c6e6d2';
DELETE FROM card_vendors WHERE vendor_id = '0e0308f8-d334-4f05-ac6a-5263c7c6e6d2';
DELETE FROM vendors WHERE id = '0e0308f8-d334-4f05-ac6a-5263c7c6e6d2';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Pho Thanh', 'Phoenix, Arizona 85015, United States', 'Phoenix, Arizona 85015, United States', 'Phoenix', 'Vietnamese', 'restaurant', '19th Ave / Camelback', 33.50999526, -112.09585668, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Pigtails (1 E Washington St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '66c6ea0e-d5c9-4fb0-96af-597e30294d1b';
DELETE FROM card_vendors WHERE vendor_id = '66c6ea0e-d5c9-4fb0-96af-597e30294d1b';
DELETE FROM vendors WHERE id = '66c6ea0e-d5c9-4fb0-96af-597e30294d1b';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Bitter & Twisted Cocktail Parlour', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Cocktail bar', 'bar', 'Downtown Phx Hub / 1st Ave', 33.44708327, -112.07394677, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Pigtails (1 E Washington St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '640beadd-e29a-4f29-81da-65df0dd5e202';
DELETE FROM card_vendors WHERE vendor_id = '640beadd-e29a-4f29-81da-65df0dd5e202';
DELETE FROM vendors WHERE id = '640beadd-e29a-4f29-81da-65df0dd5e202';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Bitter & Twisted Cocktail Parlour', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Cocktail bar', 'bar', 'Downtown Phx Hub / Washington St', 33.44708327, -112.07394677, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Pigtails (1 E Washington St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '75dcf92e-051c-4dd4-927c-8911da7dd9b9';
DELETE FROM card_vendors WHERE vendor_id = '75dcf92e-051c-4dd4-927c-8911da7dd9b9';
DELETE FROM vendors WHERE id = '75dcf92e-051c-4dd4-927c-8911da7dd9b9';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Bitter & Twisted Cocktail Parlour', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Cocktail bar', 'bar', 'Downtown Phx Hub / Central Ave', 33.44708327, -112.07394677, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Pigtails (1 E Washington St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '809e7f9e-4fde-4895-80ab-b1c7cdd198f2';
DELETE FROM card_vendors WHERE vendor_id = '809e7f9e-4fde-4895-80ab-b1c7cdd198f2';
DELETE FROM vendors WHERE id = '809e7f9e-4fde-4895-80ab-b1c7cdd198f2';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Bitter & Twisted Cocktail Parlour', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Cocktail bar', 'bar', 'Downtown Phx Hub / Jefferson St', 33.44708327, -112.07394677, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Pilates 1st (no address)
DELETE FROM discounts WHERE vendor_id = '80d16850-a6eb-443d-bf28-e860ea4ade24';
DELETE FROM card_vendors WHERE vendor_id = '80d16850-a6eb-443d-bf28-e860ea4ade24';
DELETE FROM vendors WHERE id = '80d16850-a6eb-443d-bf28-e860ea4ade24';
-- Pizza People Pub (1326 N Central Ave, Phoenix, AZ 85012)
DELETE FROM discounts WHERE vendor_id = '251cac47-b366-404f-8c42-ec0563f26faf';
DELETE FROM card_vendors WHERE vendor_id = '251cac47-b366-404f-8c42-ec0563f26faf';
DELETE FROM vendors WHERE id = '251cac47-b366-404f-8c42-ec0563f26faf';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Freak Brothers Pizza', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Pizza', 'restaurant', 'McDowell / Central Ave', 33.45782752, -112.07241486, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Plaza Laundromat (58 S Mesa Dr, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = '54c81836-293e-4bf2-ac93-d1bf9dae3b47';
DELETE FROM card_vendors WHERE vendor_id = '54c81836-293e-4bf2-ac93-d1bf9dae3b47';
DELETE FROM vendors WHERE id = '54c81836-293e-4bf2-ac93-d1bf9dae3b47';
-- Plaza Laundromat (58 S Mesa Dr, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = '98deb0a0-4e06-4858-926d-b01c7d38ee8d';
DELETE FROM card_vendors WHERE vendor_id = '98deb0a0-4e06-4858-926d-b01c7d38ee8d';
DELETE FROM vendors WHERE id = '98deb0a0-4e06-4858-926d-b01c7d38ee8d';
-- Pomeroy Building Office Suits (136 W Main St, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '55cd0829-3373-4da1-ba2d-2397e8fee851';
DELETE FROM card_vendors WHERE vendor_id = '55cd0829-3373-4da1-ba2d-2397e8fee851';
DELETE FROM vendors WHERE id = '55cd0829-3373-4da1-ba2d-2397e8fee851';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Celestial', 'Mesa, Arizona 85210, United States', 'Mesa, Arizona 85210, United States', 'Mesa', 'Offices', 'other', 'Center / Main St', 33.41426078, -111.84075065, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Pomeroy Building Office Suits (136 W Main St, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '9511c7c5-67a0-48a6-99cf-971beb87de09';
DELETE FROM card_vendors WHERE vendor_id = '9511c7c5-67a0-48a6-99cf-971beb87de09';
DELETE FROM vendors WHERE id = '9511c7c5-67a0-48a6-99cf-971beb87de09';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Celestial', 'Mesa, Arizona 85210, United States', 'Mesa, Arizona 85210, United States', 'Mesa', 'Offices', 'other', 'Country Club / Main St', 33.41426078, -111.84075065, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Portillo's (1706 E Rio Salado Pkwy, Tempe, AZ 85281)
DELETE FROM discounts WHERE vendor_id = '7326faf3-5c34-4984-ab9b-b0d9a50bfd93';
DELETE FROM card_vendors WHERE vendor_id = '7326faf3-5c34-4984-ab9b-b0d9a50bfd93';
DELETE FROM vendors WHERE id = '7326faf3-5c34-4984-ab9b-b0d9a50bfd93';
-- Postino Wine Cafe (615 S College Ave, Tempe, AZ 85281)
DELETE FROM discounts WHERE vendor_id = '8807845d-6373-4635-a17b-cdf32079c04c';
DELETE FROM card_vendors WHERE vendor_id = '8807845d-6373-4635-a17b-cdf32079c04c';
DELETE FROM vendors WHERE id = '8807845d-6373-4635-a17b-cdf32079c04c';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Postino Annex', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Fine Dining / Bistro', 'restaurant', 'Mill Ave / 3rd St', 33.42384965, -111.93482349, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Postino Wine Cafe (615 S College Ave, Tempe, AZ 85281)
DELETE FROM discounts WHERE vendor_id = '4218dee1-c366-4b7e-a192-838c17248872';
DELETE FROM card_vendors WHERE vendor_id = '4218dee1-c366-4b7e-a192-838c17248872';
DELETE FROM vendors WHERE id = '4218dee1-c366-4b7e-a192-838c17248872';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Postino Annex', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Fine Dining / Bistro', 'restaurant', 'Veterans Way / College Ave', 33.42384965, -111.93482349, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Postino Wine Cafe (615 S College Ave, Tempe, AZ 85281)
DELETE FROM discounts WHERE vendor_id = 'aeed6e9c-b20f-4934-ba6b-1aa313dc4f61';
DELETE FROM card_vendors WHERE vendor_id = 'aeed6e9c-b20f-4934-ba6b-1aa313dc4f61';
DELETE FROM vendors WHERE id = 'aeed6e9c-b20f-4934-ba6b-1aa313dc4f61';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Postino Annex', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Fine Dining / Bistro', 'restaurant', 'University Dr / Rural Rd', 33.42384965, -111.93482349, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Press Coffee (100 S Mill Avenue, Tempe, AZ 85281)
DELETE FROM discounts WHERE vendor_id = 'b1ed30c7-48fd-4a70-a0da-e14af95214d8';
DELETE FROM card_vendors WHERE vendor_id = 'b1ed30c7-48fd-4a70-a0da-e14af95214d8';
DELETE FROM vendors WHERE id = 'b1ed30c7-48fd-4a70-a0da-e14af95214d8';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Laymoon Cafe', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Coffee, Tea & Juice Cafes', 'cafe', 'Mill Ave / 3rd St', 33.42352113, -111.93690359, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Press Coffee (100 S Mill Avenue, Tempe, AZ 85281)
DELETE FROM discounts WHERE vendor_id = '852307d3-b39d-4bda-8d2f-44c9bd9e5544';
DELETE FROM card_vendors WHERE vendor_id = '852307d3-b39d-4bda-8d2f-44c9bd9e5544';
DELETE FROM vendors WHERE id = '852307d3-b39d-4bda-8d2f-44c9bd9e5544';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Laymoon Cafe', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Coffee, Tea & Juice Cafes', 'cafe', 'Veterans Way / College Ave', 33.42352113, -111.93690359, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Prime Chinese Restaurant (24 W Camelback Rd, Phoenix, AZ 85013)
DELETE FROM discounts WHERE vendor_id = '381178c4-5ff2-48c7-8727-34e01e06690f';
DELETE FROM card_vendors WHERE vendor_id = '381178c4-5ff2-48c7-8727-34e01e06690f';
DELETE FROM vendors WHERE id = '381178c4-5ff2-48c7-8727-34e01e06690f';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Urban Fraiche Restaurant', 'Phoenix, Arizona 85012, United States', 'Phoenix, Arizona 85012, United States', 'Phoenix', 'Chinese', 'restaurant', 'Central Ave / Camelback', 33.50899835, -112.0712938, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Prisma Community Care (1101 N Central Ave)
DELETE FROM discounts WHERE vendor_id = 'f2eba32c-3bbc-4c0e-a5ee-84f18c9155c8';
DELETE FROM card_vendors WHERE vendor_id = 'f2eba32c-3bbc-4c0e-a5ee-84f18c9155c8';
DELETE FROM vendors WHERE id = 'f2eba32c-3bbc-4c0e-a5ee-84f18c9155c8';
-- Pure Green Juices and Smoothies (310 S Mill Ave)
DELETE FROM discounts WHERE vendor_id = '14e52343-7671-497e-b96f-0b95abb7f59c';
DELETE FROM card_vendors WHERE vendor_id = '14e52343-7671-497e-b96f-0b95abb7f59c';
DELETE FROM vendors WHERE id = '14e52343-7671-497e-b96f-0b95abb7f59c';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Laymoon Cafe', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Coffee, Tea & Juice Cafes', 'cafe', 'Mill Ave / 3rd St', 33.42352113, -111.93690359, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Pure Green Juices and Smoothies (310 S Mill Ave)
DELETE FROM discounts WHERE vendor_id = 'a6a4f97a-f176-47d3-a006-a628af3f8fdf';
DELETE FROM card_vendors WHERE vendor_id = 'a6a4f97a-f176-47d3-a006-a628af3f8fdf';
DELETE FROM vendors WHERE id = 'a6a4f97a-f176-47d3-a006-a628af3f8fdf';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Laymoon Cafe', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Coffee, Tea & Juice Cafes', 'cafe', 'Veterans Way / College Ave', 33.42352113, -111.93690359, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- PXG Parsons Xtreme Golf (221 W Main St)
DELETE FROM discounts WHERE vendor_id = '1f80bb77-ce70-48f2-afe5-bcb5d6061c7a';
DELETE FROM card_vendors WHERE vendor_id = '1f80bb77-ce70-48f2-afe5-bcb5d6061c7a';
DELETE FROM vendors WHERE id = '1f80bb77-ce70-48f2-afe5-bcb5d6061c7a';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('MARZ Boutique', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'golf/sporting goods', 'boutique', 'Country Club / Main St', 33.41936916, -111.84020118, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- PXG Parsons Xtreme Golf (221 W Main St, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = 'c840b101-9ccf-4f39-abb8-dbf694ae83c0';
DELETE FROM card_vendors WHERE vendor_id = 'c840b101-9ccf-4f39-abb8-dbf694ae83c0';
DELETE FROM vendors WHERE id = 'c840b101-9ccf-4f39-abb8-dbf694ae83c0';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('MARZ Boutique', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Specialty', 'boutique', 'Center / Main St', 33.41936916, -111.84020118, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Que Sazón South American Cuisine & Ceviche Bar (622 E Adams St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'e6904e50-233f-43a1-8e27-8987b662405f';
DELETE FROM card_vendors WHERE vendor_id = 'e6904e50-233f-43a1-8e27-8987b662405f';
DELETE FROM vendors WHERE id = 'e6904e50-233f-43a1-8e27-8987b662405f';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Que Sazon', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'South American', 'restaurant', 'Downtown Phx Hub / Central Ave', 33.44953617, -112.0656884, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Rally House Downtown Tempe (740 S Mill Ave)
DELETE FROM discounts WHERE vendor_id = 'd9ee6d90-8a62-4a2b-abea-3d327e853428';
DELETE FROM card_vendors WHERE vendor_id = 'd9ee6d90-8a62-4a2b-abea-3d327e853428';
DELETE FROM vendors WHERE id = 'd9ee6d90-8a62-4a2b-abea-3d327e853428';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Cactus Sports', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Clothing', 'boutique', 'Veterans Way / College Ave', 33.42493276, -111.94015224, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Rally House Downtown Tempe (740 S Mill Ave)
DELETE FROM discounts WHERE vendor_id = '52d66a4a-8177-4c98-88ce-23ed772f237c';
DELETE FROM card_vendors WHERE vendor_id = '52d66a4a-8177-4c98-88ce-23ed772f237c';
DELETE FROM vendors WHERE id = '52d66a4a-8177-4c98-88ce-23ed772f237c';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Cactus Sports', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Clothing', 'boutique', 'Mill Ave / 3rd St', 33.42493276, -111.94015224, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Ramen Kagawa (111 W Monroe St #130, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = '7d56856a-75a0-45c2-89f0-61602e6c5e2d';
DELETE FROM card_vendors WHERE vendor_id = '7d56856a-75a0-45c2-89f0-61602e6c5e2d';
DELETE FROM vendors WHERE id = '7d56856a-75a0-45c2-89f0-61602e6c5e2d';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mancuso''s Restaurant', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Ramen', 'restaurant', 'Van Buren / Central Ave', 33.44800627, -112.07051868, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Ramen Kagawa (111 W Monroe St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = 'bd6e71ac-6d83-41d5-b323-c02813b5de5b';
DELETE FROM card_vendors WHERE vendor_id = 'bd6e71ac-6d83-41d5-b323-c02813b5de5b';
DELETE FROM vendors WHERE id = 'bd6e71ac-6d83-41d5-b323-c02813b5de5b';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mancuso''s Restaurant', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Asian', 'restaurant', 'Downtown Phx Hub / Jefferson St', 33.44800627, -112.07051868, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Ramen Kagawa (111 W Monroe St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = '228558ad-2d88-4288-ac7a-3e38880bfb2b';
DELETE FROM card_vendors WHERE vendor_id = '228558ad-2d88-4288-ac7a-3e38880bfb2b';
DELETE FROM vendors WHERE id = '228558ad-2d88-4288-ac7a-3e38880bfb2b';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mancuso''s Restaurant', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Asian', 'restaurant', 'Downtown Phx Hub / Washington St', 33.44800627, -112.07051868, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Ramen Kagawa (111 W Monroe St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = '915514aa-37ba-4571-a6dc-74ebbf8283ff';
DELETE FROM card_vendors WHERE vendor_id = '915514aa-37ba-4571-a6dc-74ebbf8283ff';
DELETE FROM vendors WHERE id = '915514aa-37ba-4571-a6dc-74ebbf8283ff';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mancuso''s Restaurant', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Asian', 'restaurant', 'Downtown Phx Hub / 1st Ave', 33.44800627, -112.07051868, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Ramen Kagawa (111 W Monroe St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = 'b39a1a71-eaee-4d01-9ff0-f85e4c4c41d4';
DELETE FROM card_vendors WHERE vendor_id = 'b39a1a71-eaee-4d01-9ff0-f85e4c4c41d4';
DELETE FROM vendors WHERE id = 'b39a1a71-eaee-4d01-9ff0-f85e4c4c41d4';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mancuso''s Restaurant', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Asian', 'restaurant', 'Downtown Phx Hub / Central Ave', 33.44800627, -112.07051868, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Red Dog Cafe (10020 N 25th Ave, Phoenix, AZ 85021)
DELETE FROM discounts WHERE vendor_id = 'fe8398e5-44e4-4a17-8394-162c1a19f516';
DELETE FROM card_vendors WHERE vendor_id = 'fe8398e5-44e4-4a17-8394-162c1a19f516';
DELETE FROM vendors WHERE id = 'fe8398e5-44e4-4a17-8394-162c1a19f516';
-- Red Rock Accounting Group LLC. (9 W Pepper Place, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '2a81658a-fea8-44b3-ae9c-5798999c4942';
DELETE FROM card_vendors WHERE vendor_id = '2a81658a-fea8-44b3-ae9c-5798999c4942';
DELETE FROM vendors WHERE id = '2a81658a-fea8-44b3-ae9c-5798999c4942';
-- Red Rock Accounting Group LLC. (9 W Pepper Place, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = 'f2c84762-05ab-4b18-b9e2-0d833c30fac9';
DELETE FROM card_vendors WHERE vendor_id = 'f2c84762-05ab-4b18-b9e2-0d833c30fac9';
DELETE FROM vendors WHERE id = 'f2c84762-05ab-4b18-b9e2-0d833c30fac9';
-- Renaissance Fine Jewelers @ Orpheum Lofts (114 W Adams St, Ste C-109)
DELETE FROM discounts WHERE vendor_id = 'e7e319b8-3b14-4648-b814-58ce5def9e1d';
DELETE FROM card_vendors WHERE vendor_id = 'e7e319b8-3b14-4648-b814-58ce5def9e1d';
DELETE FROM vendors WHERE id = 'e7e319b8-3b14-4648-b814-58ce5def9e1d';
-- Renaissance Fine Jewelers @ Orpheum Lofts (114 W Adams St, Ste C-109)
DELETE FROM discounts WHERE vendor_id = 'ec8be7fd-71ed-4b5e-b9c7-7fcb98846c84';
DELETE FROM card_vendors WHERE vendor_id = 'ec8be7fd-71ed-4b5e-b9c7-7fcb98846c84';
DELETE FROM vendors WHERE id = 'ec8be7fd-71ed-4b5e-b9c7-7fcb98846c84';
-- Renaissance Fine Jewelers @ Orpheum Lofts (114 W Adams St, Ste C-109)
DELETE FROM discounts WHERE vendor_id = '5b92f717-f382-49b1-b167-0a9b3d928b57';
DELETE FROM card_vendors WHERE vendor_id = '5b92f717-f382-49b1-b167-0a9b3d928b57';
DELETE FROM vendors WHERE id = '5b92f717-f382-49b1-b167-0a9b3d928b57';
-- RePose Salon (11 W Washington St, Suite 240)
DELETE FROM discounts WHERE vendor_id = '1f3657b7-004b-407a-a4f9-986f3b680a6a';
DELETE FROM card_vendors WHERE vendor_id = '1f3657b7-004b-407a-a4f9-986f3b680a6a';
DELETE FROM vendors WHERE id = '1f3657b7-004b-407a-a4f9-986f3b680a6a';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Perry Monge Salon Spa', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Beauty/Barber/Tattoo', 'beauty', 'Jefferson / 1st Ave', 33.44797847, -112.07423647, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Republic Ramen + Noodles (1301 E University Dr, Tempe, AZ 85281)
DELETE FROM discounts WHERE vendor_id = 'eca88464-142a-403f-8d29-3ab8ac6a3c3f';
DELETE FROM card_vendors WHERE vendor_id = 'eca88464-142a-403f-8d29-3ab8ac6a3c3f';
DELETE FROM vendors WHERE id = 'eca88464-142a-403f-8d29-3ab8ac6a3c3f';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Silverlake Ramen', 'Tempe, Arizona 85288, United States', 'Tempe, Arizona 85288, United States', 'Tempe', 'Ramen', 'restaurant', 'McClintock Dr / Apache Blvd', 33.42236389, -111.92543937, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- República Empanada Restaurant (204 E 1st Ave, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = '16a5cd9e-a9bb-4e60-b666-cb9c8ac361c8';
DELETE FROM card_vendors WHERE vendor_id = '16a5cd9e-a9bb-4e60-b666-cb9c8ac361c8';
DELETE FROM vendors WHERE id = '16a5cd9e-a9bb-4e60-b666-cb9c8ac361c8';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Republica Empanada', 'Mesa, Arizona 85210, United States', 'Mesa, Arizona 85210, United States', 'Mesa', 'Pan-Latin / empanadas / Caribbean / South American', 'restaurant', 'Mesa Dr / Main St', 33.41312244, -111.82596452, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Restaurant Atoyac (1830 W Glendale Ave, Phoenix, AZ 85021)
DELETE FROM discounts WHERE vendor_id = 'c664eba5-c611-4ab2-af14-220309b4c685';
DELETE FROM card_vendors WHERE vendor_id = 'c664eba5-c611-4ab2-af14-220309b4c685';
DELETE FROM vendors WHERE id = 'c664eba5-c611-4ab2-af14-220309b4c685';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Filiberto''s Mexican Food', 'Phoenix, Arizona 85021, United States', 'Phoenix, Arizona 85021, United States', 'Phoenix', 'Mexican', 'restaurant', 'Glendale / 19th Ave', 33.53822141, -112.09656667, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Retail Therapy (522 S Mill Ave)
DELETE FROM discounts WHERE vendor_id = 'c6dd6a77-e795-4456-8374-a5275cdaa978';
DELETE FROM card_vendors WHERE vendor_id = 'c6dd6a77-e795-4456-8374-a5275cdaa978';
DELETE FROM vendors WHERE id = 'c6dd6a77-e795-4456-8374-a5275cdaa978';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mill Avenue Shops', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Shopping', 'boutique', 'Mill Ave / 3rd St', 33.42593797, -111.94017808, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Retail Therapy (522 S Mill Ave)
DELETE FROM discounts WHERE vendor_id = '4a8881c3-afef-4767-bd42-c3c9f2a3fb61';
DELETE FROM card_vendors WHERE vendor_id = '4a8881c3-afef-4767-bd42-c3c9f2a3fb61';
DELETE FROM vendors WHERE id = '4a8881c3-afef-4767-bd42-c3c9f2a3fb61';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mill Avenue Shops', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Shopping', 'boutique', 'Veterans Way / College Ave', 33.42593797, -111.94017808, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Richard McCusker Real Estate Consultant (238 N Center, Unit 1, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '914daa07-ddd4-44f4-853e-5f95b53dfc61';
DELETE FROM card_vendors WHERE vendor_id = '914daa07-ddd4-44f4-853e-5f95b53dfc61';
DELETE FROM vendors WHERE id = '914daa07-ddd4-44f4-853e-5f95b53dfc61';
-- Roll Avenue Ice Cream Rolls (Mekong Plaza)
DELETE FROM discounts WHERE vendor_id = 'c45a66d1-e735-4260-b018-abe49cdfec8d';
DELETE FROM card_vendors WHERE vendor_id = 'c45a66d1-e735-4260-b018-abe49cdfec8d';
DELETE FROM vendors WHERE id = 'c45a66d1-e735-4260-b018-abe49cdfec8d';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Blue Corn Cafe & Bakery - Mesa', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'dessert', 'cafe', 'Sycamore / Main St', 33.4148661, -111.83225041, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Roman God of Fire (80 S Rio Salado Pkwy)
DELETE FROM discounts WHERE vendor_id = '8c5dafbd-7063-4f8e-a054-74906761ccd6';
DELETE FROM card_vendors WHERE vendor_id = '8c5dafbd-7063-4f8e-a054-74906761ccd6';
DELETE FROM vendors WHERE id = '8c5dafbd-7063-4f8e-a054-74906761ccd6';
-- RSD Style (101 N 1st Ave)
DELETE FROM discounts WHERE vendor_id = '77b6359a-8458-4159-b65d-e28e7c84ee1d';
DELETE FROM card_vendors WHERE vendor_id = '77b6359a-8458-4159-b65d-e28e7c84ee1d';
DELETE FROM vendors WHERE id = '77b6359a-8458-4159-b65d-e28e7c84ee1d';
-- RSDSTYLE LLC Hair Salon Suite (101 N 1st Ave #1)
DELETE FROM discounts WHERE vendor_id = 'c147fba6-a83f-46a7-b47d-d24ef24fc6e5';
DELETE FROM card_vendors WHERE vendor_id = 'c147fba6-a83f-46a7-b47d-d24ef24fc6e5';
DELETE FROM vendors WHERE id = 'c147fba6-a83f-46a7-b47d-d24ef24fc6e5';
-- RSDSTYLE LLC Hair Salon Suite (101 N 1st Ave #1)
DELETE FROM discounts WHERE vendor_id = '4aa3d0d4-e4f7-4b6f-9784-04e701cc9905';
DELETE FROM card_vendors WHERE vendor_id = '4aa3d0d4-e4f7-4b6f-9784-04e701cc9905';
DELETE FROM vendors WHERE id = '4aa3d0d4-e4f7-4b6f-9784-04e701cc9905';
-- RSDSTYLE LLC Hair Salon Suite (101 N 1st Ave #1)
DELETE FROM discounts WHERE vendor_id = 'cffe74ee-e0bb-4ab7-adb6-df2157313cce';
DELETE FROM card_vendors WHERE vendor_id = 'cffe74ee-e0bb-4ab7-adb6-df2157313cce';
DELETE FROM vendors WHERE id = 'cffe74ee-e0bb-4ab7-adb6-df2157313cce';
-- RTW Trailer Repair (224 S Macdonald, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = '303546dc-ebce-4abc-bba1-2f9970e36a85';
DELETE FROM card_vendors WHERE vendor_id = '303546dc-ebce-4abc-bba1-2f9970e36a85';
DELETE FROM vendors WHERE id = '303546dc-ebce-4abc-bba1-2f9970e36a85';
-- RTW Trailer Repair (224 S Macdonald, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = '9861cb6a-31f8-4bde-83d7-6c652e005dcc';
DELETE FROM card_vendors WHERE vendor_id = '9861cb6a-31f8-4bde-83d7-6c652e005dcc';
DELETE FROM vendors WHERE id = '9861cb6a-31f8-4bde-83d7-6c652e005dcc';
-- Safe & Save Pool Chemist (55 E 1st Ave, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = '6982caba-3027-44ae-84db-05c4f2bc4f4a';
DELETE FROM card_vendors WHERE vendor_id = '6982caba-3027-44ae-84db-05c4f2bc4f4a';
DELETE FROM vendors WHERE id = '6982caba-3027-44ae-84db-05c4f2bc4f4a';
-- Safe & Save Pool Chemist (55 E 1st Ave, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = 'b394fec9-8c39-4861-8c48-f10b218c63e5';
DELETE FROM card_vendors WHERE vendor_id = 'b394fec9-8c39-4861-8c48-f10b218c63e5';
DELETE FROM vendors WHERE id = 'b394fec9-8c39-4861-8c48-f10b218c63e5';
-- Saigon Bistro Camelback (2211 W Camelback Rd #178, Phoenix, AZ 85015)
DELETE FROM discounts WHERE vendor_id = 'ed5b1437-8e3f-4257-b2af-78ed4b9054b3';
DELETE FROM card_vendors WHERE vendor_id = 'ed5b1437-8e3f-4257-b2af-78ed4b9054b3';
DELETE FROM vendors WHERE id = 'ed5b1437-8e3f-4257-b2af-78ed4b9054b3';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Da Vang Restaurant', 'Phoenix, Arizona 85015, United States', 'Phoenix, Arizona 85015, United States', 'Phoenix', 'Vietnamese', 'restaurant', '19th Ave / Camelback', 33.50392879, -112.10040882, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Sake Haus (214 W Roosevelt St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = '1b8a2a77-8da0-4711-8fcc-c0b3c8746c95';
DELETE FROM card_vendors WHERE vendor_id = '1b8a2a77-8da0-4711-8fcc-c0b3c8746c95';
DELETE FROM vendors WHERE id = '1b8a2a77-8da0-4711-8fcc-c0b3c8746c95';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('MOIRA Sushi Bar and Kitchen', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Sushi', 'restaurant', 'Roosevelt / Central Ave', 33.45649905, -112.07041014, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Sala Thai Tempe (1740 E Broadway Rd, Tempe, AZ 85282)
DELETE FROM discounts WHERE vendor_id = '4d78c65b-cb87-4cac-bb77-27cec6ccbd20';
DELETE FROM card_vendors WHERE vendor_id = '4d78c65b-cb87-4cac-bb77-27cec6ccbd20';
DELETE FROM vendors WHERE id = '4d78c65b-cb87-4cac-bb77-27cec6ccbd20';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Tang Restaurant', 'Tempe, Arizona 85282, United States', 'Tempe, Arizona 85282, United States', 'Tempe', 'Thai', 'restaurant', 'McClintock Dr / Apache Blvd', 33.40822141, -111.91680991, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Salt + Gila Pool Deck Restaurant (7 E University Dr, Tempe 85281)
DELETE FROM discounts WHERE vendor_id = '5f2d7454-b7cc-4252-9354-760d4cf69c78';
DELETE FROM card_vendors WHERE vendor_id = '5f2d7454-b7cc-4252-9354-760d4cf69c78';
DELETE FROM vendors WHERE id = '5f2d7454-b7cc-4252-9354-760d4cf69c78';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Snakes & Lattes', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Bar & Grill', 'restaurant', 'Veterans Way / College Ave', 33.42453909, -111.94097175, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Salt + Gila Pool Deck Restaurant (7 E University Dr, Tempe 85281)
DELETE FROM discounts WHERE vendor_id = '4830363d-461e-404c-98c1-5060f73bed7d';
DELETE FROM card_vendors WHERE vendor_id = '4830363d-461e-404c-98c1-5060f73bed7d';
DELETE FROM vendors WHERE id = '4830363d-461e-404c-98c1-5060f73bed7d';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Snakes & Lattes', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Bar & Grill', 'restaurant', 'Mill Ave / 3rd St', 33.42453909, -111.94097175, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Samsara - Restaurant & Lounge (901 N 4th St)
DELETE FROM discounts WHERE vendor_id = 'd8f66ec9-123f-4c32-b3c4-60c91be0db67';
DELETE FROM card_vendors WHERE vendor_id = 'd8f66ec9-123f-4c32-b3c4-60c91be0db67';
DELETE FROM vendors WHERE id = 'd8f66ec9-123f-4c32-b3c4-60c91be0db67';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mayan Hookah lounge', 'Phoenix, Arizona 85006, United States', 'Phoenix, Arizona 85006, United States', 'Phoenix', 'Hookah bar', 'bar', 'Downtown Phx Hub / Washington St', 33.45647342, -112.06489296, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Samurai Sam's Teriyaki Grill (2316 W Bethany Home Rd, Phoenix, AZ 85015)
DELETE FROM discounts WHERE vendor_id = 'd668520c-a64d-4715-8b37-13b01bae375b';
DELETE FROM card_vendors WHERE vendor_id = 'd668520c-a64d-4715-8b37-13b01bae375b';
DELETE FROM vendors WHERE id = 'd668520c-a64d-4715-8b37-13b01bae375b';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Sushi-To', 'Phoenix, Arizona 85019, United States', 'Phoenix, Arizona 85019, United States', 'Phoenix', 'Japanese', 'restaurant', 'Montebello / 19th Ave', 33.52457234, -112.10972917, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Sandbox VR (11 W Washington St)
DELETE FROM discounts WHERE vendor_id = '8edc32fc-276f-4fbb-a54f-3e7cc7dfa8e5';
DELETE FROM card_vendors WHERE vendor_id = '8edc32fc-276f-4fbb-a54f-3e7cc7dfa8e5';
DELETE FROM vendors WHERE id = '8edc32fc-276f-4fbb-a54f-3e7cc7dfa8e5';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Legends Entertainment District', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Entertainment', 'other', 'Jefferson / 1st Ave', 33.44674192, -112.07212358, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Sartén Kitchen & Bar (1 E Adams St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '5d4c6eba-053c-41e3-b5e0-e0ea086ea8d5';
DELETE FROM card_vendors WHERE vendor_id = '5d4c6eba-053c-41e3-b5e0-e0ea086ea8d5';
DELETE FROM vendors WHERE id = '5d4c6eba-053c-41e3-b5e0-e0ea086ea8d5';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Hanny''s', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bars & Breweries', 'bar', 'Downtown Phx Hub / Washington St', 33.44919193, -112.07284095, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Sartén Kitchen & Bar (1 E Adams St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '85606812-619b-4c3e-82a5-7f8ddf37004b';
DELETE FROM card_vendors WHERE vendor_id = '85606812-619b-4c3e-82a5-7f8ddf37004b';
DELETE FROM vendors WHERE id = '85606812-619b-4c3e-82a5-7f8ddf37004b';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Hanny''s', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bars & Breweries', 'bar', 'Downtown Phx Hub / Jefferson St', 33.44919193, -112.07284095, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Sartén Kitchen & Bar (1 E Adams St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '00a50dc9-18ed-4bcc-8a09-25f3318cca1f';
DELETE FROM card_vendors WHERE vendor_id = '00a50dc9-18ed-4bcc-8a09-25f3318cca1f';
DELETE FROM vendors WHERE id = '00a50dc9-18ed-4bcc-8a09-25f3318cca1f';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Hanny''s', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bars & Breweries', 'bar', 'Downtown Phx Hub / 1st Ave', 33.44919193, -112.07284095, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Sartén Kitchen & Bar (1 E Adams St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'b3d343fb-d60e-41d9-aebb-859571725820';
DELETE FROM card_vendors WHERE vendor_id = 'b3d343fb-d60e-41d9-aebb-859571725820';
DELETE FROM vendors WHERE id = 'b3d343fb-d60e-41d9-aebb-859571725820';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Hanny''s', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bars & Breweries', 'bar', 'Downtown Phx Hub / Central Ave', 33.44919193, -112.07284095, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Schock, Charles, Law Office (123 N Centennial Way, #144, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = 'c76717dc-6e29-42a5-b48f-5b0ff0fb8eab';
DELETE FROM card_vendors WHERE vendor_id = 'c76717dc-6e29-42a5-b48f-5b0ff0fb8eab';
DELETE FROM vendors WHERE id = 'c76717dc-6e29-42a5-b48f-5b0ff0fb8eab';
-- Schock, Charles, Law Office (123 N Centennial Way, #144, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '848e9cdd-531c-42f9-a4d7-991091b152cd';
DELETE FROM card_vendors WHERE vendor_id = '848e9cdd-531c-42f9-a4d7-991091b152cd';
DELETE FROM vendors WHERE id = '848e9cdd-531c-42f9-a4d7-991091b152cd';
-- Serafina Coffee Bar (111 E Taylor St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '6c96f73e-2177-4809-8bc8-8185f37e3b39';
DELETE FROM card_vendors WHERE vendor_id = '6c96f73e-2177-4809-8bc8-8185f37e3b39';
DELETE FROM vendors WHERE id = '6c96f73e-2177-4809-8bc8-8185f37e3b39';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Songbird Coffee & Tea House', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Cafe, Coffee, & Tea', 'cafe', 'Downtown Phx Hub / Jefferson St', 33.45706205, -112.07014774, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Serafina Coffee Bar (111 E Taylor St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '025dc8f2-4364-466d-970e-6090db094576';
DELETE FROM card_vendors WHERE vendor_id = '025dc8f2-4364-466d-970e-6090db094576';
DELETE FROM vendors WHERE id = '025dc8f2-4364-466d-970e-6090db094576';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Songbird Coffee & Tea House', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Cafe, Coffee, & Tea', 'cafe', 'Downtown Phx Hub / Central Ave', 33.45706205, -112.07014774, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Serafina Coffee Bar (111 E Taylor St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '5bfc2ea9-2e07-4f38-9ce8-6103f6c5724a';
DELETE FROM card_vendors WHERE vendor_id = '5bfc2ea9-2e07-4f38-9ce8-6103f6c5724a';
DELETE FROM vendors WHERE id = '5bfc2ea9-2e07-4f38-9ce8-6103f6c5724a';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Songbird Coffee & Tea House', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Cafe, Coffee, & Tea', 'cafe', 'Downtown Phx Hub / 1st Ave', 33.45706205, -112.07014774, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Serafina Coffee Bar (111 E Taylor St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'ff4b831c-3b82-4ee3-9c6e-bf8325faa27e';
DELETE FROM card_vendors WHERE vendor_id = 'ff4b831c-3b82-4ee3-9c6e-bf8325faa27e';
DELETE FROM vendors WHERE id = 'ff4b831c-3b82-4ee3-9c6e-bf8325faa27e';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Songbird Coffee & Tea House', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Cafe, Coffee, & Tea', 'cafe', 'Downtown Phx Hub / Washington St', 33.45706205, -112.07014774, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Shamrock Shoe Repair (2033 W Glendale Ave)
DELETE FROM discounts WHERE vendor_id = '9bc6240d-d17d-4c86-a31b-dea6d0deecf5';
DELETE FROM card_vendors WHERE vendor_id = '9bc6240d-d17d-4c86-a31b-dea6d0deecf5';
DELETE FROM vendors WHERE id = '9bc6240d-d17d-4c86-a31b-dea6d0deecf5';
-- Shear Illusions Nails (300 N Central Ave)
DELETE FROM discounts WHERE vendor_id = '7de6448f-269f-455f-8018-f0fd47359ad5';
DELETE FROM card_vendors WHERE vendor_id = '7de6448f-269f-455f-8018-f0fd47359ad5';
DELETE FROM vendors WHERE id = '7de6448f-269f-455f-8018-f0fd47359ad5';
-- Shoe repair services (Camelback corridor)
DELETE FROM discounts WHERE vendor_id = '97082a23-a4a0-432c-a169-d3ca9577478b';
DELETE FROM card_vendors WHERE vendor_id = '97082a23-a4a0-432c-a169-d3ca9577478b';
DELETE FROM vendors WHERE id = '97082a23-a4a0-432c-a169-d3ca9577478b';
-- Shoe/alteration services (Central corridor)
DELETE FROM discounts WHERE vendor_id = '2363a344-424c-408b-af83-93b256c2c928';
DELETE FROM card_vendors WHERE vendor_id = '2363a344-424c-408b-af83-93b256c2c928';
DELETE FROM vendors WHERE id = '2363a344-424c-408b-af83-93b256c2c928';
-- SkinLab Laser Aesthetics & Wellness (610 E Roosevelt St)
DELETE FROM discounts WHERE vendor_id = '233f0965-2924-4fe4-8ac0-ca8844badc4a';
DELETE FROM card_vendors WHERE vendor_id = '233f0965-2924-4fe4-8ac0-ca8844badc4a';
DELETE FROM vendors WHERE id = '233f0965-2924-4fe4-8ac0-ca8844badc4a';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Golden Rule Tattoo', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Beauty/Barber/Tattoo', 'beauty', 'Roosevelt / Central Ave', 33.45833947, -112.06642473, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Snakes & Lattes Tempe (Tempe, AZ)
DELETE FROM discounts WHERE vendor_id = 'abb6b7d7-ac27-4548-a299-5ab6a6a8f0d4';
DELETE FROM card_vendors WHERE vendor_id = 'abb6b7d7-ac27-4548-a299-5ab6a6a8f0d4';
DELETE FROM vendors WHERE id = 'abb6b7d7-ac27-4548-a299-5ab6a6a8f0d4';
-- Snowy Village (Mekong Plaza)
DELETE FROM discounts WHERE vendor_id = 'b54494f0-2c2f-4602-8cee-ac43aa73cb12';
DELETE FROM card_vendors WHERE vendor_id = 'b54494f0-2c2f-4602-8cee-ac43aa73cb12';
DELETE FROM vendors WHERE id = 'b54494f0-2c2f-4602-8cee-ac43aa73cb12';
-- Sonic Drive-In (235 W University Dr, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '9133fdf0-9300-4941-acd2-e0e6f89af84e';
DELETE FROM card_vendors WHERE vendor_id = '9133fdf0-9300-4941-acd2-e0e6f89af84e';
DELETE FROM vendors WHERE id = '9133fdf0-9300-4941-acd2-e0e6f89af84e';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Taco Bell', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Quick Service', 'restaurant', 'Country Club / Main St', 33.415415189217626, -111.83961425723282, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Sonic Drive-In (9414 N 25th Ave, Phoenix, AZ 85021)
DELETE FROM discounts WHERE vendor_id = 'b3d8b0fb-b386-4759-ad3d-625a4efa182d';
DELETE FROM card_vendors WHERE vendor_id = 'b3d8b0fb-b386-4759-ad3d-625a4efa182d';
DELETE FROM vendors WHERE id = 'b3d8b0fb-b386-4759-ad3d-625a4efa182d';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Jack In The Box', 'Phoenix, Arizona 85051, United States', 'Phoenix, Arizona 85051, United States', 'Phoenix', 'Fast Food', 'restaurant', 'Mountain View / 25th Ave', 33.56774038, -112.11892781, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- South Mountain Baptist Church (South Central Ave area)
DELETE FROM discounts WHERE vendor_id = '67225277-5cba-41a3-9388-c3eaa7ab0930';
DELETE FROM card_vendors WHERE vendor_id = '67225277-5cba-41a3-9388-c3eaa7ab0930';
DELETE FROM vendors WHERE id = '67225277-5cba-41a3-9388-c3eaa7ab0930';
-- South Mountain Plaza (Baseline/Central)
DELETE FROM discounts WHERE vendor_id = '03fb437e-ad3b-4c0e-b3be-052bcce52482';
DELETE FROM card_vendors WHERE vendor_id = '03fb437e-ad3b-4c0e-b3be-052bcce52482';
DELETE FROM vendors WHERE id = '03fb437e-ad3b-4c0e-b3be-052bcce52482';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Camel Central Plaza', 'Phoenix, Arizona 85013, United States', 'Phoenix, Arizona 85013, United States', 'Phoenix', 'shopping/services', 'other', 'Baseline / Central Ave', 33.50970508, -112.07569219, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Spencer's Outlet Center (160 E Broadway Rd, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = 'c7da1b0b-fa8f-4aef-81a6-3b1bb85ec213';
DELETE FROM card_vendors WHERE vendor_id = 'c7da1b0b-fa8f-4aef-81a6-3b1bb85ec213';
DELETE FROM vendors WHERE id = 'c7da1b0b-fa8f-4aef-81a6-3b1bb85ec213';
-- St. Francis (111 E Camelback Rd, Phoenix, AZ 85012)
DELETE FROM discounts WHERE vendor_id = 'c0cec24e-0c25-4b24-9218-fa7eafbf93c8';
DELETE FROM card_vendors WHERE vendor_id = 'c0cec24e-0c25-4b24-9218-fa7eafbf93c8';
DELETE FROM vendors WHERE id = 'c0cec24e-0c25-4b24-9218-fa7eafbf93c8';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Denny''s', 'Phoenix, Arizona 85014, United States', 'Phoenix, Arizona 85014, United States', 'Phoenix', 'American', 'restaurant', 'Central Ave / Camelback', 33.50943218, -112.06516077, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Stage at 12 West (12 W Main St)
DELETE FROM discounts WHERE vendor_id = '25035446-450a-405c-8eff-a22b46817565';
DELETE FROM card_vendors WHERE vendor_id = '25035446-450a-405c-8eff-a22b46817565';
DELETE FROM vendors WHERE id = '25035446-450a-405c-8eff-a22b46817565';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('B.R.I. Taproom and Arcade', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Bars, Breweries & Taprooms', 'bar', 'Center / Main St', 33.41489016, -111.83737401, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Stage at 12 West (12 W Main St)
DELETE FROM discounts WHERE vendor_id = 'c6342bb7-09ac-4d00-aa26-81524ed12468';
DELETE FROM card_vendors WHERE vendor_id = 'c6342bb7-09ac-4d00-aa26-81524ed12468';
DELETE FROM vendors WHERE id = 'c6342bb7-09ac-4d00-aa26-81524ed12468';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('B.R.I. Taproom and Arcade', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Bars, Breweries & Taprooms', 'bar', 'Country Club / Main St', 33.41489016, -111.83737401, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Starbucks @ Taylor Place (120 E Taylor St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '34f9b8db-a258-46f3-8681-0bffe4bdcb74';
DELETE FROM card_vendors WHERE vendor_id = '34f9b8db-a258-46f3-8681-0bffe4bdcb74';
DELETE FROM vendors WHERE id = '34f9b8db-a258-46f3-8681-0bffe4bdcb74';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Songbird Coffee & Tea House', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Cafe, Coffee, & Tea', 'cafe', 'Downtown Phx Hub / 1st Ave', 33.45706205, -112.07014774, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Starbucks @ Taylor Place (120 E Taylor St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '8fc4ccb7-c4e1-4480-bef1-dd1050ab540f';
DELETE FROM card_vendors WHERE vendor_id = '8fc4ccb7-c4e1-4480-bef1-dd1050ab540f';
DELETE FROM vendors WHERE id = '8fc4ccb7-c4e1-4480-bef1-dd1050ab540f';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Songbird Coffee & Tea House', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Cafe, Coffee, & Tea', 'cafe', 'Downtown Phx Hub / Jefferson St', 33.45706205, -112.07014774, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Starbucks @ Taylor Place (120 E Taylor St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'f0eb2b7a-5cc8-4242-bbdd-7ebe754aa559';
DELETE FROM card_vendors WHERE vendor_id = 'f0eb2b7a-5cc8-4242-bbdd-7ebe754aa559';
DELETE FROM vendors WHERE id = 'f0eb2b7a-5cc8-4242-bbdd-7ebe754aa559';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Songbird Coffee & Tea House', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Cafe, Coffee, & Tea', 'cafe', 'Downtown Phx Hub / Washington St', 33.45706205, -112.07014774, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Starbucks @ Taylor Place (120 E Taylor St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '3bb80d54-6cfc-4847-9b05-142a7b86136f';
DELETE FROM card_vendors WHERE vendor_id = '3bb80d54-6cfc-4847-9b05-142a7b86136f';
DELETE FROM vendors WHERE id = '3bb80d54-6cfc-4847-9b05-142a7b86136f';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Songbird Coffee & Tea House', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Cafe, Coffee, & Tea', 'cafe', 'Downtown Phx Hub / Central Ave', 33.45706205, -112.07014774, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Starbucks at JP Morgan Chase (100 W University Dr, Tempe, AZ 85281)
DELETE FROM discounts WHERE vendor_id = '9313450a-1590-4fa8-ad18-8a2ec16cfd6e';
DELETE FROM card_vendors WHERE vendor_id = '9313450a-1590-4fa8-ad18-8a2ec16cfd6e';
DELETE FROM vendors WHERE id = '9313450a-1590-4fa8-ad18-8a2ec16cfd6e';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Laymoon Cafe', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Coffee, Tea & Juice Cafes', 'cafe', 'Veterans Way / College Ave', 33.42352113, -111.93690359, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Starbucks at JP Morgan Chase (100 W University Dr, Tempe, AZ 85281)
DELETE FROM discounts WHERE vendor_id = '4a5339a8-8774-45f7-958b-a83f33c0d700';
DELETE FROM card_vendors WHERE vendor_id = '4a5339a8-8774-45f7-958b-a83f33c0d700';
DELETE FROM vendors WHERE id = '4a5339a8-8774-45f7-958b-a83f33c0d700';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Laymoon Cafe', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Coffee, Tea & Juice Cafes', 'cafe', 'Mill Ave / 3rd St', 33.42352113, -111.93690359, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- State 48 Brewery - DTPHX (345 W Van Buren St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = 'f08e0c0b-3c1e-414d-8f8c-3fda90f329b2';
DELETE FROM card_vendors WHERE vendor_id = 'f08e0c0b-3c1e-414d-8f8c-3fda90f329b2';
DELETE FROM vendors WHERE id = 'f08e0c0b-3c1e-414d-8f8c-3fda90f329b2';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Valley Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Brewery', 'bar', 'Van Buren / 1st Ave', 33.45002872, -112.07400607, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Stogies Mart (downtown Phoenix)
DELETE FROM discounts WHERE vendor_id = '0bfb4aa7-3458-4d6e-9c00-92d5e55921aa';
DELETE FROM card_vendors WHERE vendor_id = '0bfb4aa7-3458-4d6e-9c00-92d5e55921aa';
DELETE FROM vendors WHERE id = '0bfb4aa7-3458-4d6e-9c00-92d5e55921aa';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Stogies Smoke & Vape', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'convenience/tobacco', 'other', 'Downtown Phx Hub / Central Ave', 33.45097308, -112.07494823, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Stogies Mart (downtown Phoenix)
DELETE FROM discounts WHERE vendor_id = '48a13159-a4a8-459c-b4e6-eb64ad143e34';
DELETE FROM card_vendors WHERE vendor_id = '48a13159-a4a8-459c-b4e6-eb64ad143e34';
DELETE FROM vendors WHERE id = '48a13159-a4a8-459c-b4e6-eb64ad143e34';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Stogies Smoke & Vape', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'convenience/tobacco', 'other', '3rd St / Jefferson', 33.45097308, -112.07494823, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Stogies Mart (downtown Phoenix)
DELETE FROM discounts WHERE vendor_id = '47526295-39e5-4651-bcc9-b86f11fd07b0';
DELETE FROM card_vendors WHERE vendor_id = '47526295-39e5-4651-bcc9-b86f11fd07b0';
DELETE FROM vendors WHERE id = '47526295-39e5-4651-bcc9-b86f11fd07b0';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Stogies Smoke & Vape', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'convenience/tobacco', 'other', '3rd St / Washington', 33.45097308, -112.07494823, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Strap Film Lab (30 S Macdonald, Ste A, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = 'ded8bd8f-61d6-4a58-92ee-cacea0a647bf';
DELETE FROM card_vendors WHERE vendor_id = 'ded8bd8f-61d6-4a58-92ee-cacea0a647bf';
DELETE FROM vendors WHERE id = 'ded8bd8f-61d6-4a58-92ee-cacea0a647bf';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Iara Noemi Photography', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Photography', 'other', 'Center / Main St', 33.41592762, -111.83552868, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Strap Film Lab (30 S Macdonald, Ste A, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = 'c074df47-271a-4436-9074-d019618a9368';
DELETE FROM card_vendors WHERE vendor_id = 'c074df47-271a-4436-9074-d019618a9368';
DELETE FROM vendors WHERE id = 'c074df47-271a-4436-9074-d019618a9368';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Iara Noemi Photography', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Photography', 'other', 'Country Club / Main St', 33.41592762, -111.83552868, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- SUITS at Keystone by Barry (455 N 3rd Ave, #1150)
DELETE FROM discounts WHERE vendor_id = '3eed92c2-5bc5-4799-a26c-1b31365eb482';
DELETE FROM card_vendors WHERE vendor_id = '3eed92c2-5bc5-4799-a26c-1b31365eb482';
DELETE FROM vendors WHERE id = '3eed92c2-5bc5-4799-a26c-1b31365eb482';
-- SUITS at Keystone by Barry (455 N 3rd Ave, #1150)
DELETE FROM discounts WHERE vendor_id = '7d86718c-fa70-4887-9496-03fa817b70a8';
DELETE FROM card_vendors WHERE vendor_id = '7d86718c-fa70-4887-9496-03fa817b70a8';
DELETE FROM vendors WHERE id = '7d86718c-fa70-4887-9496-03fa817b70a8';
-- SUITS at Keystone by Barry (455 N 3rd Ave, #1150)
DELETE FROM discounts WHERE vendor_id = '8a1807f1-b592-40f1-9c24-ef1698ad3c02';
DELETE FROM card_vendors WHERE vendor_id = '8a1807f1-b592-40f1-9c24-ef1698ad3c02';
DELETE FROM vendors WHERE id = '8a1807f1-b592-40f1-9c24-ef1698ad3c02';
-- SUITS at Keystone by Barry (455 N 3rd Ave, #1150)
DELETE FROM discounts WHERE vendor_id = 'f59c7b56-3e3c-49e5-8b85-cc0aeeff0812';
DELETE FROM card_vendors WHERE vendor_id = 'f59c7b56-3e3c-49e5-8b85-cc0aeeff0812';
DELETE FROM vendors WHERE id = 'f59c7b56-3e3c-49e5-8b85-cc0aeeff0812';
-- Sundial Real Estate (263 W 3rd St, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = 'cc30fd85-f8b8-440e-ad91-ec226a3c293a';
DELETE FROM card_vendors WHERE vendor_id = 'cc30fd85-f8b8-440e-ad91-ec226a3c293a';
DELETE FROM vendors WHERE id = 'cc30fd85-f8b8-440e-ad91-ec226a3c293a';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Celestial', 'Mesa, Arizona 85210, United States', 'Mesa, Arizona 85210, United States', 'Mesa', 'Offices', 'other', 'Country Club / Main St', 33.41426078, -111.84075065, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Sushi By Bou (11 E 7th Street)
DELETE FROM discounts WHERE vendor_id = 'eba048f0-9ad8-4aa4-a616-5e95cf304ca7';
DELETE FROM card_vendors WHERE vendor_id = 'eba048f0-9ad8-4aa4-a616-5e95cf304ca7';
DELETE FROM vendors WHERE id = 'eba048f0-9ad8-4aa4-a616-5e95cf304ca7';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Restaurant Huauchinango', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Asian', 'restaurant', 'Mill Ave / 3rd St', 33.4216054, -111.94386327, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Sushi By Bou (11 E 7th Street)
DELETE FROM discounts WHERE vendor_id = '2634b25d-4967-4f50-9e13-d6e7a858943d';
DELETE FROM card_vendors WHERE vendor_id = '2634b25d-4967-4f50-9e13-d6e7a858943d';
DELETE FROM vendors WHERE id = '2634b25d-4967-4f50-9e13-d6e7a858943d';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Restaurant Huauchinango', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Asian', 'restaurant', 'Veterans Way / College Ave', 33.4216054, -111.94386327, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Sweet Time Bakery (Mekong Plaza)
DELETE FROM discounts WHERE vendor_id = '4d3d3cea-316c-4a76-a52f-7c665fb6198d';
DELETE FROM card_vendors WHERE vendor_id = '4d3d3cea-316c-4a76-a52f-7c665fb6198d';
DELETE FROM vendors WHERE id = '4d3d3cea-316c-4a76-a52f-7c665fb6198d';
-- Sweet Tomatoes (52 E Camelback Rd, Phoenix, AZ 85012)
DELETE FROM discounts WHERE vendor_id = 'd12aefc9-d63f-432c-96c6-8f5bf8f11b90';
DELETE FROM card_vendors WHERE vendor_id = 'd12aefc9-d63f-432c-96c6-8f5bf8f11b90';
DELETE FROM vendors WHERE id = 'd12aefc9-d63f-432c-96c6-8f5bf8f11b90';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Urban Fraiche Restaurant', 'Phoenix, Arizona 85012, United States', 'Phoenix, Arizona 85012, United States', 'Phoenix', 'Salad', 'restaurant', 'Central Ave / Camelback', 33.50899835, -112.0712938, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Switch Restaurant & Wine Bar (2603 N Central Ave, Phoenix, AZ 85012)
DELETE FROM discounts WHERE vendor_id = 'ae73448f-39d0-401e-8a45-6e6e60c6e8af';
DELETE FROM card_vendors WHERE vendor_id = 'ae73448f-39d0-401e-8a45-6e6e60c6e8af';
DELETE FROM vendors WHERE id = 'ae73448f-39d0-401e-8a45-6e6e60c6e8af';
-- Taco Boys (699 S Mill Ave)
DELETE FROM discounts WHERE vendor_id = '8320e7e9-dca9-42da-aac5-ac12210c6d17';
DELETE FROM card_vendors WHERE vendor_id = '8320e7e9-dca9-42da-aac5-ac12210c6d17';
DELETE FROM vendors WHERE id = '8320e7e9-dca9-42da-aac5-ac12210c6d17';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Chipotle Mexican Grill', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Mexican / Southwestern / Nightlife', 'restaurant', 'Mill Ave / 3rd St', 33.41790879, -111.94041241, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Taco Boys (699 S Mill Ave)
DELETE FROM discounts WHERE vendor_id = '6e6de492-dde8-4313-bce0-adfba86b5b9d';
DELETE FROM card_vendors WHERE vendor_id = '6e6de492-dde8-4313-bce0-adfba86b5b9d';
DELETE FROM vendors WHERE id = '6e6de492-dde8-4313-bce0-adfba86b5b9d';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Chipotle Mexican Grill', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Mexican / Southwestern / Nightlife', 'restaurant', 'Veterans Way / College Ave', 33.41790879, -111.94041241, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Tacos Calafia (414 S Mill Avenue)
DELETE FROM discounts WHERE vendor_id = '43f1e12b-e18d-46a4-8abc-67fff0bafca5';
DELETE FROM card_vendors WHERE vendor_id = '43f1e12b-e18d-46a4-8abc-67fff0bafca5';
DELETE FROM vendors WHERE id = '43f1e12b-e18d-46a4-8abc-67fff0bafca5';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Daily Jam - Breakfast & Brunch Restaurant', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Mexican / Southwestern / Mexican / Southwestern', 'restaurant', 'Veterans Way / College Ave', 33.427202, -111.9403482, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Tacos Calafia (414 S Mill Avenue)
DELETE FROM discounts WHERE vendor_id = 'ef289253-2799-47bc-9374-abb5f1b6a528';
DELETE FROM card_vendors WHERE vendor_id = 'ef289253-2799-47bc-9374-abb5f1b6a528';
DELETE FROM vendors WHERE id = 'ef289253-2799-47bc-9374-abb5f1b6a528';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Daily Jam - Breakfast & Brunch Restaurant', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Mexican / Southwestern / Mexican / Southwestern', 'restaurant', 'Mill Ave / 3rd St', 33.427202, -111.9403482, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Tacos Calafia (825 N 7th St, Ste. 102)
DELETE FROM discounts WHERE vendor_id = '9e106f9a-beb4-4585-a4d4-144f9f27d2c7';
DELETE FROM card_vendors WHERE vendor_id = '9e106f9a-beb4-4585-a4d4-144f9f27d2c7';
DELETE FROM vendors WHERE id = '9e106f9a-beb4-4585-a4d4-144f9f27d2c7';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Taco Boy''s', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Mexican', 'restaurant', 'Downtown Phx Hub / Washington St', 33.4590094, -112.06552982, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Tacos Chisco Bar & Grill (1820 W Northern Ave, #140, Phoenix, AZ 85021)
DELETE FROM discounts WHERE vendor_id = '43a94853-d893-47c2-9a2b-f691a6d74da8';
DELETE FROM card_vendors WHERE vendor_id = '43a94853-d893-47c2-9a2b-f691a6d74da8';
DELETE FROM vendors WHERE id = '43a94853-d893-47c2-9a2b-f691a6d74da8';
-- Tan Hua (Mekong Plaza)
DELETE FROM discounts WHERE vendor_id = '67980b84-2ef6-4b68-861f-cc01e0696747';
DELETE FROM card_vendors WHERE vendor_id = '67980b84-2ef6-4b68-861f-cc01e0696747';
DELETE FROM vendors WHERE id = '67980b84-2ef6-4b68-861f-cc01e0696747';
-- Taqueria Los Yaquis (727 W Camelback Rd, Phoenix, AZ 85013)
DELETE FROM discounts WHERE vendor_id = 'ad531576-5d9b-4e21-b2fb-fb8393b2e9fa';
DELETE FROM card_vendors WHERE vendor_id = 'ad531576-5d9b-4e21-b2fb-fb8393b2e9fa';
DELETE FROM vendors WHERE id = 'ad531576-5d9b-4e21-b2fb-fb8393b2e9fa';
-- Taqueria Tepehuaje (4602 S Central Ave, Phoenix, AZ 85040)
DELETE FROM discounts WHERE vendor_id = '64f1f2d6-c2b3-4d62-bd56-06969fadf4bc';
DELETE FROM card_vendors WHERE vendor_id = '64f1f2d6-c2b3-4d62-bd56-06969fadf4bc';
DELETE FROM vendors WHERE id = '64f1f2d6-c2b3-4d62-bd56-06969fadf4bc';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Pete''s Fish & Chips', 'Phoenix, Arizona 85040, United States', 'Phoenix, Arizona 85040, United States', 'Phoenix', 'Mexican', 'restaurant', 'Broadway / Central Ave', 33.41073885, -112.07364017, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Taqueria Y Birrieria Jalisco (615 W Broadway Rd, Phoenix, AZ 85041)
DELETE FROM discounts WHERE vendor_id = 'cd1d4a82-3585-4259-9fd2-4e7b7762ef2a';
DELETE FROM card_vendors WHERE vendor_id = 'cd1d4a82-3585-4259-9fd2-4e7b7762ef2a';
DELETE FROM vendors WHERE id = 'cd1d4a82-3585-4259-9fd2-4e7b7762ef2a';
-- Target Optical (5715 N 19th Ave)
DELETE FROM discounts WHERE vendor_id = '4dc019ed-e00e-4869-80a3-a3e0a65564c6';
DELETE FROM card_vendors WHERE vendor_id = '4dc019ed-e00e-4869-80a3-a3e0a65564c6';
DELETE FROM vendors WHERE id = '4dc019ed-e00e-4869-80a3-a3e0a65564c6';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Visionworks', 'Phoenix, Arizona 85015, United States', 'Phoenix, Arizona 85015, United States', 'Phoenix', 'optical', 'beauty', 'Montebello / 19th Ave', 33.52263501, -112.09527962, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Taste It Tours (111 W Monroe St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '024a6209-b182-48f3-b34b-426adf277e86';
DELETE FROM card_vendors WHERE vendor_id = '024a6209-b182-48f3-b34b-426adf277e86';
DELETE FROM vendors WHERE id = '024a6209-b182-48f3-b34b-426adf277e86';
-- Taste It Tours (111 W Monroe St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'f9354859-fce7-4673-83fa-50f64b66b62c';
DELETE FROM card_vendors WHERE vendor_id = 'f9354859-fce7-4673-83fa-50f64b66b62c';
DELETE FROM vendors WHERE id = 'f9354859-fce7-4673-83fa-50f64b66b62c';
-- Taste It Tours (111 W Monroe St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'bff62827-0d61-425b-b19b-1ba40a5f3fb2';
DELETE FROM card_vendors WHERE vendor_id = 'bff62827-0d61-425b-b19b-1ba40a5f3fb2';
DELETE FROM vendors WHERE id = 'bff62827-0d61-425b-b19b-1ba40a5f3fb2';
-- Taste It Tours (111 W Monroe St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '3954c8b9-7a96-498f-aa9a-6a5a47c89397';
DELETE FROM card_vendors WHERE vendor_id = '3954c8b9-7a96-498f-aa9a-6a5a47c89397';
DELETE FROM vendors WHERE id = '3954c8b9-7a96-498f-aa9a-6a5a47c89397';
-- Tasty Pot (Mekong Plaza)
DELETE FROM discounts WHERE vendor_id = '2997e9a2-0014-4f52-b870-ac1785e178cd';
DELETE FROM card_vendors WHERE vendor_id = '2997e9a2-0014-4f52-b870-ac1785e178cd';
DELETE FROM vendors WHERE id = '2997e9a2-0014-4f52-b870-ac1785e178cd';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Espiritu Mesa - Cocktail Bar & Seafood Restaurant', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Taiwanese hot pot', 'restaurant', 'Sycamore / Main St', 33.41497098, -111.8350752, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- TAT'S NAILS ON CENTRAL (2302 N Central Ave #7B)
DELETE FROM discounts WHERE vendor_id = '507d7221-09da-434f-bad3-5f8a3a12d3e4';
DELETE FROM card_vendors WHERE vendor_id = '507d7221-09da-434f-bad3-5f8a3a12d3e4';
DELETE FROM vendors WHERE id = '507d7221-09da-434f-bad3-5f8a3a12d3e4';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Cali Nails', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Nails', 'beauty', 'Encanto / Central Ave', 33.47939568, -112.07342774, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Taylor Place Residential Restaurant (120 E Taylor St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '55240c80-54df-4953-90ed-988d872c31f9';
DELETE FROM card_vendors WHERE vendor_id = '55240c80-54df-4953-90ed-988d872c31f9';
DELETE FROM vendors WHERE id = '55240c80-54df-4953-90ed-988d872c31f9';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Uppercut', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Dining', 'restaurant', 'Downtown Phx Hub / Jefferson St', 33.4520755, -112.06931678, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Taylor Place Residential Restaurant (120 E Taylor St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '2923cb51-8c7d-442f-8e09-6bdf3ec1c3dd';
DELETE FROM card_vendors WHERE vendor_id = '2923cb51-8c7d-442f-8e09-6bdf3ec1c3dd';
DELETE FROM vendors WHERE id = '2923cb51-8c7d-442f-8e09-6bdf3ec1c3dd';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Uppercut', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Dining', 'restaurant', 'Downtown Phx Hub / Washington St', 33.4520755, -112.06931678, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Taylor Place Residential Restaurant (120 E Taylor St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '58f9a95d-fa3c-4def-86df-e7e122e2d62a';
DELETE FROM card_vendors WHERE vendor_id = '58f9a95d-fa3c-4def-86df-e7e122e2d62a';
DELETE FROM vendors WHERE id = '58f9a95d-fa3c-4def-86df-e7e122e2d62a';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Uppercut', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Dining', 'restaurant', 'Downtown Phx Hub / 1st Ave', 33.4520755, -112.06931678, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Taylor Place Residential Restaurant (120 E Taylor St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '2974d59e-8884-4134-bbae-5800def4fb02';
DELETE FROM card_vendors WHERE vendor_id = '2974d59e-8884-4134-bbae-5800def4fb02';
DELETE FROM vendors WHERE id = '2974d59e-8884-4134-bbae-5800def4fb02';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Uppercut', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Dining', 'restaurant', 'Downtown Phx Hub / Central Ave', 33.4520755, -112.06931678, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Tee Pee Tap Room (602 E Lincoln St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'd033c719-204b-4bbc-91ae-52e2b9cce781';
DELETE FROM card_vendors WHERE vendor_id = 'd033c719-204b-4bbc-91ae-52e2b9cce781';
DELETE FROM vendors WHERE id = 'd033c719-204b-4bbc-91ae-52e2b9cce781';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mexican Food Truck', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Mexican', 'restaurant', 'Lincoln / Central Ave', 33.43694102, -112.07038979, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Tempe Toes (414 S Mill Avenue)
DELETE FROM discounts WHERE vendor_id = '916c1d83-44dd-474d-a17f-b9d47539ec81';
DELETE FROM card_vendors WHERE vendor_id = '916c1d83-44dd-474d-a17f-b9d47539ec81';
DELETE FROM vendors WHERE id = '916c1d83-44dd-474d-a17f-b9d47539ec81';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Rave Circus', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Clothing', 'boutique', 'Veterans Way / College Ave', 33.42587815, -111.94039354, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Tempe Toes (414 S Mill Avenue)
DELETE FROM discounts WHERE vendor_id = '233740c6-d74b-4fb4-a074-08419dd9aa3c';
DELETE FROM card_vendors WHERE vendor_id = '233740c6-d74b-4fb4-a074-08419dd9aa3c';
DELETE FROM vendors WHERE id = '233740c6-d74b-4fb4-a074-08419dd9aa3c';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Rave Circus', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Clothing', 'boutique', 'Mill Ave / 3rd St', 33.42587815, -111.94039354, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Thai Spices (Mekong Plaza)
DELETE FROM discounts WHERE vendor_id = 'be5429d8-721b-4e24-aa79-cf6e72ba18f5';
DELETE FROM card_vendors WHERE vendor_id = 'be5429d8-721b-4e24-aa79-cf6e72ba18f5';
DELETE FROM vendors WHERE id = 'be5429d8-721b-4e24-aa79-cf6e72ba18f5';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('McDonald''s', 'Litchfield Park, Arizona 85340, United States', 'Litchfield Park, Arizona 85340, United States', 'Mesa', 'Thai restaurant', 'restaurant', 'Sycamore / Main St', 33.494380950927734, -112.34019470214844, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- The Bistro - Residence Inn & Courtyard (132 S Central Ave, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '5b6c6f7b-aa96-464e-a5e1-2d0ac3704255';
DELETE FROM card_vendors WHERE vendor_id = '5b6c6f7b-aa96-464e-a5e1-2d0ac3704255';
DELETE FROM vendors WHERE id = '5b6c6f7b-aa96-464e-a5e1-2d0ac3704255';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('The Arrogant Butcher', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'American', 'restaurant', 'Downtown Phx Hub / 1st Ave', 33.44735146, -112.0728346, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- The Bistro - Residence Inn & Courtyard (132 S Central Ave, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'ad2ad1be-3b85-4d04-9690-e95c8611ecd0';
DELETE FROM card_vendors WHERE vendor_id = 'ad2ad1be-3b85-4d04-9690-e95c8611ecd0';
DELETE FROM vendors WHERE id = 'ad2ad1be-3b85-4d04-9690-e95c8611ecd0';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('The Arrogant Butcher', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'American', 'restaurant', 'Downtown Phx Hub / Jefferson St', 33.44735146, -112.0728346, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- The Bistro - Residence Inn & Courtyard (132 S Central Ave, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '3ffd17d1-4882-46a7-8343-7bd891108548';
DELETE FROM card_vendors WHERE vendor_id = '3ffd17d1-4882-46a7-8343-7bd891108548';
DELETE FROM vendors WHERE id = '3ffd17d1-4882-46a7-8343-7bd891108548';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('The Arrogant Butcher', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'American', 'restaurant', 'Downtown Phx Hub / Washington St', 33.44735146, -112.0728346, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- The Bistro - Residence Inn & Courtyard (132 S Central Ave, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'c7cfac76-06f4-48f5-9025-0b55ba11d0fd';
DELETE FROM card_vendors WHERE vendor_id = 'c7cfac76-06f4-48f5-9025-0b55ba11d0fd';
DELETE FROM vendors WHERE id = 'c7cfac76-06f4-48f5-9025-0b55ba11d0fd';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('The Arrogant Butcher', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'American', 'restaurant', 'Downtown Phx Hub / Central Ave', 33.44735146, -112.0728346, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- The Desmond Spirits & Oven (1 N 1st St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '924063a5-3270-472d-9eb2-61253328b9e7';
DELETE FROM card_vendors WHERE vendor_id = '924063a5-3270-472d-9eb2-61253328b9e7';
DELETE FROM vendors WHERE id = '924063a5-3270-472d-9eb2-61253328b9e7';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Pizza Hut', 'Phoenix, Arizona 85003, United States', 'Phoenix, Arizona 85003, United States', 'Phoenix', 'Pizza & cocktails', 'restaurant', 'Washington / Central Ave', 33.451241557736495, -112.0747248492762, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- The Diva Den (1624 E Washington St, Phoenix, AZ 85034)
DELETE FROM discounts WHERE vendor_id = 'd46cd4a0-9628-4428-9af9-b53bc3d7ce9b';
DELETE FROM card_vendors WHERE vendor_id = 'd46cd4a0-9628-4428-9af9-b53bc3d7ce9b';
DELETE FROM vendors WHERE id = 'd46cd4a0-9628-4428-9af9-b53bc3d7ce9b';
-- The Edgemont (2800 N Central Ave, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'dd22e952-6a8d-4798-b489-751749cde2de';
DELETE FROM card_vendors WHERE vendor_id = 'dd22e952-6a8d-4798-b489-751749cde2de';
DELETE FROM vendors WHERE id = 'dd22e952-6a8d-4798-b489-751749cde2de';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Princess Pita Mediterranean Restaurant -Midtown Phoenix', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Restaurant', 'restaurant', 'Thomas / Central Ave', 33.47700502, -112.07347271, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- The Escape Game (11 W Washington St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = '581fa923-e87f-4ff7-b89f-ab9f1f87e488';
DELETE FROM card_vendors WHERE vendor_id = '581fa923-e87f-4ff7-b89f-ab9f1f87e488';
DELETE FROM vendors WHERE id = '581fa923-e87f-4ff7-b89f-ab9f1f87e488';
-- The MUSE.eum (316 W McDowell Rd)
DELETE FROM discounts WHERE vendor_id = '00a14b76-3736-4230-8c75-7f8d22d3dcff';
DELETE FROM card_vendors WHERE vendor_id = '00a14b76-3736-4230-8c75-7f8d22d3dcff';
DELETE FROM vendors WHERE id = '00a14b76-3736-4230-8c75-7f8d22d3dcff';
-- The Nested House (220 W Main St)
DELETE FROM discounts WHERE vendor_id = '3ec1a1a4-800d-42e3-a883-5028d4f7aef2';
DELETE FROM card_vendors WHERE vendor_id = '3ec1a1a4-800d-42e3-a883-5028d4f7aef2';
DELETE FROM vendors WHERE id = '3ec1a1a4-800d-42e3-a883-5028d4f7aef2';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('MARZ Boutique', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Home Décor / Antiques/Vintage', 'boutique', 'Country Club / Main St', 33.41936916, -111.84020118, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- The Nested House (220 W Main St)
DELETE FROM discounts WHERE vendor_id = 'fcb2ff79-a746-4836-8a9a-49529789dc03';
DELETE FROM card_vendors WHERE vendor_id = 'fcb2ff79-a746-4836-8a9a-49529789dc03';
DELETE FROM vendors WHERE id = 'fcb2ff79-a746-4836-8a9a-49529789dc03';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('MARZ Boutique', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Home Décor / Antiques/Vintage', 'boutique', 'Center / Main St', 33.41936916, -111.84020118, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- The Sandwich Spot (521 S College Ave)
DELETE FROM discounts WHERE vendor_id = '54673168-923a-435b-91aa-1d0b464a1ee0';
DELETE FROM card_vendors WHERE vendor_id = '54673168-923a-435b-91aa-1d0b464a1ee0';
DELETE FROM vendors WHERE id = '54673168-923a-435b-91aa-1d0b464a1ee0';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('5th Street Market Pizza & Deli', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Deli & Quick Eats', 'restaurant', 'Mill Ave / 3rd St', 33.42568137, -111.93677587, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- The Sandwich Spot (521 S College Ave)
DELETE FROM discounts WHERE vendor_id = 'b36760ae-c9b8-482d-a2af-86124568e830';
DELETE FROM card_vendors WHERE vendor_id = 'b36760ae-c9b8-482d-a2af-86124568e830';
DELETE FROM vendors WHERE id = 'b36760ae-c9b8-482d-a2af-86124568e830';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('5th Street Market Pizza & Deli', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Deli & Quick Eats', 'restaurant', 'Veterans Way / College Ave', 33.42568137, -111.93677587, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- The Taco Spot - Christown (1703 W Bethany Home Rd, Phoenix, AZ 85015)
DELETE FROM discounts WHERE vendor_id = '534ddb17-3d9f-461b-bf06-ac98a4f36053';
DELETE FROM card_vendors WHERE vendor_id = '534ddb17-3d9f-461b-bf06-ac98a4f36053';
DELETE FROM vendors WHERE id = '534ddb17-3d9f-461b-bf06-ac98a4f36053';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Chipotle Mexican Grill', 'Phoenix, Arizona 85015, United States', 'Phoenix, Arizona 85015, United States', 'Phoenix', 'Mexican', 'restaurant', 'Montebello / 19th Ave', 33.52425898, -112.09878264, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- The Van Buren (no address)
DELETE FROM discounts WHERE vendor_id = '2936963a-5af8-4272-b6c1-cef0339cae87';
DELETE FROM card_vendors WHERE vendor_id = '2936963a-5af8-4272-b6c1-cef0339cae87';
DELETE FROM vendors WHERE id = '2936963a-5af8-4272-b6c1-cef0339cae87';
-- Tipsy Scoop (355 N Central Ave, Suite 102)
DELETE FROM discounts WHERE vendor_id = 'd0b7f62d-893d-4c72-9eee-c326169fc98c';
DELETE FROM card_vendors WHERE vendor_id = 'd0b7f62d-893d-4c72-9eee-c326169fc98c';
DELETE FROM vendors WHERE id = 'd0b7f62d-893d-4c72-9eee-c326169fc98c';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Valley Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bars & Breweries', 'bar', 'Downtown Phx Hub / Washington St', 33.45002872, -112.07400607, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Tipsy Scoop (355 N Central Ave, Suite 102)
DELETE FROM discounts WHERE vendor_id = '70443854-c60d-446f-8229-0547f274128e';
DELETE FROM card_vendors WHERE vendor_id = '70443854-c60d-446f-8229-0547f274128e';
DELETE FROM vendors WHERE id = '70443854-c60d-446f-8229-0547f274128e';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Valley Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bars & Breweries', 'bar', 'Downtown Phx Hub / Jefferson St', 33.45002872, -112.07400607, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Tipsy Scoop (355 N Central Ave, Suite 102)
DELETE FROM discounts WHERE vendor_id = '7ecb44ab-496a-4bbf-a770-551e49ac046a';
DELETE FROM card_vendors WHERE vendor_id = '7ecb44ab-496a-4bbf-a770-551e49ac046a';
DELETE FROM vendors WHERE id = '7ecb44ab-496a-4bbf-a770-551e49ac046a';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Valley Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bars & Breweries', 'bar', 'Downtown Phx Hub / Central Ave', 33.45002872, -112.07400607, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Tipsy Scoop (355 N Central Ave, Suite 102)
DELETE FROM discounts WHERE vendor_id = '9647adeb-9a80-47cc-bd94-c438fb2356ff';
DELETE FROM card_vendors WHERE vendor_id = '9647adeb-9a80-47cc-bd94-c438fb2356ff';
DELETE FROM vendors WHERE id = '9647adeb-9a80-47cc-bd94-c438fb2356ff';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Valley Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bars & Breweries', 'bar', 'Downtown Phx Hub / 1st Ave', 33.45002872, -112.07400607, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Tortilla's Mexican Grill (100 N 3rd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '297ea2fb-7d9d-4fad-afe1-0fd87cfd1460';
DELETE FROM card_vendors WHERE vendor_id = '297ea2fb-7d9d-4fad-afe1-0fd87cfd1460';
DELETE FROM vendors WHERE id = '297ea2fb-7d9d-4fad-afe1-0fd87cfd1460';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mancuso''s Restaurant', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Mexican', 'restaurant', 'Downtown Phx Hub / 1st Ave', 33.44800627, -112.07051868, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Tortilla's Mexican Grill (100 N 3rd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'b2e2ff82-ad8d-44cd-9916-04c216c30d2e';
DELETE FROM card_vendors WHERE vendor_id = 'b2e2ff82-ad8d-44cd-9916-04c216c30d2e';
DELETE FROM vendors WHERE id = 'b2e2ff82-ad8d-44cd-9916-04c216c30d2e';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mancuso''s Restaurant', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Mexican', 'restaurant', 'Downtown Phx Hub / Jefferson St', 33.44800627, -112.07051868, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Tortilla's Mexican Grill (100 N 3rd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '08ef468b-b648-457b-b066-41ecbb3c356a';
DELETE FROM card_vendors WHERE vendor_id = '08ef468b-b648-457b-b066-41ecbb3c356a';
DELETE FROM vendors WHERE id = '08ef468b-b648-457b-b066-41ecbb3c356a';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mancuso''s Restaurant', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Mexican', 'restaurant', 'Downtown Phx Hub / Washington St', 33.44800627, -112.07051868, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Tortilla's Mexican Grill (100 N 3rd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = 'd2adc6b1-ad7f-456d-9740-a81496aeef84';
DELETE FROM card_vendors WHERE vendor_id = 'd2adc6b1-ad7f-456d-9740-a81496aeef84';
DELETE FROM vendors WHERE id = 'd2adc6b1-ad7f-456d-9740-a81496aeef84';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Mancuso''s Restaurant', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Mexican', 'restaurant', 'Downtown Phx Hub / Central Ave', 33.44800627, -112.07051868, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Tutugether Crafting Together (740 S Mill Ave)
DELETE FROM discounts WHERE vendor_id = '445d5ae1-357c-4b5f-aeff-e5499e257e70';
DELETE FROM card_vendors WHERE vendor_id = '445d5ae1-357c-4b5f-aeff-e5499e257e70';
DELETE FROM vendors WHERE id = '445d5ae1-357c-4b5f-aeff-e5499e257e70';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Ash Avenue Comics & Books', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Books & Gifts', 'boutique', 'Veterans Way / College Ave', 33.42135804, -111.94256561, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Tutugether Crafting Together (740 S Mill Ave)
DELETE FROM discounts WHERE vendor_id = '237b0c0b-f040-44a0-9b0b-4768ba125fca';
DELETE FROM card_vendors WHERE vendor_id = '237b0c0b-f040-44a0-9b0b-4768ba125fca';
DELETE FROM vendors WHERE id = '237b0c0b-f040-44a0-9b0b-4768ba125fca';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Ash Avenue Comics & Books', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Books & Gifts', 'boutique', 'Mill Ave / 3rd St', 33.42135804, -111.94256561, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- U.S. Bank (1 N Macdonald, #107, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '73fcf808-7ba9-4372-b230-b19050b52ade';
DELETE FROM card_vendors WHERE vendor_id = '73fcf808-7ba9-4372-b230-b19050b52ade';
DELETE FROM vendors WHERE id = '73fcf808-7ba9-4372-b230-b19050b52ade';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('US Bank', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Banks', 'other', 'Center / Main St', 33.4152807, -111.83377691, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- U.S. Bank (1 N Macdonald, #107, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = 'b6f49b84-ec31-4ddc-a4af-6cdda6b4f334';
DELETE FROM card_vendors WHERE vendor_id = 'b6f49b84-ec31-4ddc-a4af-6cdda6b4f334';
DELETE FROM vendors WHERE id = 'b6f49b84-ec31-4ddc-a4af-6cdda6b4f334';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('US Bank', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Banks', 'other', 'Country Club / Main St', 33.4152807, -111.83377691, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- U.S. Postal Service (135 N Center St, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '8718e3b9-b94d-493e-b874-58108e16d1ea';
DELETE FROM card_vendors WHERE vendor_id = '8718e3b9-b94d-493e-b874-58108e16d1ea';
DELETE FROM vendors WHERE id = '8718e3b9-b94d-493e-b874-58108e16d1ea';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('CO+HOOTS Coworking', 'Mesa, Arizona 85201, United States', 'Mesa, Arizona 85201, United States', 'Mesa', 'Offices', 'other', 'Center / Main St', 33.41458337, -111.82576671, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Ultimate Imaginations, Inc. (100 N Center St, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '0ca7ba5c-a661-46d9-9082-43bb3eac73e8';
DELETE FROM card_vendors WHERE vendor_id = '0ca7ba5c-a661-46d9-9082-43bb3eac73e8';
DELETE FROM vendors WHERE id = '0ca7ba5c-a661-46d9-9082-43bb3eac73e8';
-- Ultimate Imaginations, Inc. (100 N Center St, Mesa, AZ 85201)
DELETE FROM discounts WHERE vendor_id = '0f169d46-ccba-4ab7-8703-b9580cbd938f';
DELETE FROM card_vendors WHERE vendor_id = '0f169d46-ccba-4ab7-8703-b9580cbd938f';
DELETE FROM vendors WHERE id = '0f169d46-ccba-4ab7-8703-b9580cbd938f';
-- Unfiltered Natural Wine and More (111 W Monroe St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = 'c32be85e-fe9f-41e9-85d9-efa06f92a26c';
DELETE FROM card_vendors WHERE vendor_id = 'c32be85e-fe9f-41e9-85d9-efa06f92a26c';
DELETE FROM vendors WHERE id = 'c32be85e-fe9f-41e9-85d9-efa06f92a26c';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Valley Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bars & Breweries', 'bar', 'Downtown Phx Hub / Central Ave', 33.45002872, -112.07400607, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Unfiltered Natural Wine and More (111 W Monroe St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = '085873da-cb63-4d07-b13b-ef081708f65d';
DELETE FROM card_vendors WHERE vendor_id = '085873da-cb63-4d07-b13b-ef081708f65d';
DELETE FROM vendors WHERE id = '085873da-cb63-4d07-b13b-ef081708f65d';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Valley Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bars & Breweries', 'bar', 'Downtown Phx Hub / 1st Ave', 33.45002872, -112.07400607, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Unfiltered Natural Wine and More (111 W Monroe St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = 'a2acbe6d-8c48-478f-a0a9-75c2fb674eb9';
DELETE FROM card_vendors WHERE vendor_id = 'a2acbe6d-8c48-478f-a0a9-75c2fb674eb9';
DELETE FROM vendors WHERE id = 'a2acbe6d-8c48-478f-a0a9-75c2fb674eb9';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Valley Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bars & Breweries', 'bar', 'Downtown Phx Hub / Washington St', 33.45002872, -112.07400607, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Unfiltered Natural Wine and More (111 W Monroe St, Phoenix, AZ 85003)
DELETE FROM discounts WHERE vendor_id = '086ce9b5-6c01-4f25-b4ef-3c9b3dc53573';
DELETE FROM card_vendors WHERE vendor_id = '086ce9b5-6c01-4f25-b4ef-3c9b3dc53573';
DELETE FROM vendors WHERE id = '086ce9b5-6c01-4f25-b4ef-3c9b3dc53573';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Valley Bar', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Bars & Breweries', 'bar', 'Downtown Phx Hub / Jefferson St', 33.45002872, -112.07400607, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- UPBAR Tempe @ Vib Hotel Rooftop (511 S Farmer Ave)
DELETE FROM discounts WHERE vendor_id = 'de31ee91-ad03-4edd-8a17-3fd49778fa2c';
DELETE FROM card_vendors WHERE vendor_id = 'de31ee91-ad03-4edd-8a17-3fd49778fa2c';
DELETE FROM vendors WHERE id = 'de31ee91-ad03-4edd-8a17-3fd49778fa2c';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Low Key Piano Bar', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Bar & Grill / Nightlife', 'bar', 'Mill Ave / 3rd St', 33.42528744, -111.93985307, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- UPBAR Tempe @ Vib Hotel Rooftop (511 S Farmer Ave)
DELETE FROM discounts WHERE vendor_id = 'b5bb732c-d943-47c8-aef9-5f9b4b125b48';
DELETE FROM card_vendors WHERE vendor_id = 'b5bb732c-d943-47c8-aef9-5f9b4b125b48';
DELETE FROM vendors WHERE id = 'b5bb732c-d943-47c8-aef9-5f9b4b125b48';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Low Key Piano Bar', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Bar & Grill / Nightlife', 'bar', 'Veterans Way / College Ave', 33.42528744, -111.93985307, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Uptown Plaza (100 E Camelback Rd, Phoenix, AZ 85012)
DELETE FROM discounts WHERE vendor_id = '7840b99c-886a-4aab-954a-dac7a4d01b15';
DELETE FROM card_vendors WHERE vendor_id = '7840b99c-886a-4aab-954a-dac7a4d01b15';
DELETE FROM vendors WHERE id = '7840b99c-886a-4aab-954a-dac7a4d01b15';
-- UR Tangled Truth (no address)
DELETE FROM discounts WHERE vendor_id = 'b96101d8-a9ea-46e8-af51-d8a7022b7aeb';
DELETE FROM card_vendors WHERE vendor_id = 'b96101d8-a9ea-46e8-af51-d8a7022b7aeb';
DELETE FROM vendors WHERE id = 'b96101d8-a9ea-46e8-af51-d8a7022b7aeb';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Ace Tattoo and Piercing', 'Glendale, Arizona 85306, United States', 'Glendale, Arizona 85306, United States', 'Phoenix', 'Beauty/Barber/Tattoo', 'beauty', 'Metro Parkway', 33.62390087, -112.1859814, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Urban Beans (350 W Osborn Rd, Phoenix, AZ 85013)
DELETE FROM discounts WHERE vendor_id = '741b1a17-4304-4db7-9438-05b3fe4a5c1e';
DELETE FROM card_vendors WHERE vendor_id = '741b1a17-4304-4db7-9438-05b3fe4a5c1e';
DELETE FROM vendors WHERE id = '741b1a17-4304-4db7-9438-05b3fe4a5c1e';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Press Coffee', 'Phoenix, Arizona 85013, United States', 'Phoenix, Arizona 85013, United States', 'Phoenix', 'Coffee', 'cafe', 'Osborn / Central Ave', 33.48684972, -112.08398116, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Urban Edge Cycle + Fitness (no address)
DELETE FROM discounts WHERE vendor_id = '8a0abd93-b2c7-4097-a131-7dadead2d945';
DELETE FROM card_vendors WHERE vendor_id = '8a0abd93-b2c7-4097-a131-7dadead2d945';
DELETE FROM vendors WHERE id = '8a0abd93-b2c7-4097-a131-7dadead2d945';
-- V's Barbershop Tempe at the Watermark (410 N Scottsdale Rd #116)
DELETE FROM discounts WHERE vendor_id = 'a1260722-340d-4cb0-b0c1-ea9d7c91d66a';
DELETE FROM card_vendors WHERE vendor_id = 'a1260722-340d-4cb0-b0c1-ea9d7c91d66a';
DELETE FROM vendors WHERE id = 'a1260722-340d-4cb0-b0c1-ea9d7c91d66a';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Drybar', 'Tempe, Arizona 85288, United States', 'Tempe, Arizona 85288, United States', 'Phoenix', 'Barber', 'beauty', 'University Dr / Rural Rd', 33.4335802, -111.92727353, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Valle del Sol (no address)
DELETE FROM discounts WHERE vendor_id = 'b981bf23-5824-41a3-a34e-0c016e7bb412';
DELETE FROM card_vendors WHERE vendor_id = 'b981bf23-5824-41a3-a34e-0c016e7bb412';
DELETE FROM vendors WHERE id = 'b981bf23-5824-41a3-a34e-0c016e7bb412';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Rosy Beauty Salon', 'Phoenix, Arizona 85037, United States', 'Phoenix, Arizona 85037, United States', 'Phoenix', 'Beauty/Barber/Tattoo', 'beauty', 'Metro Parkway', 33.49419862, -112.28779787, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- VD Barbershop (27 S Stapley Dr)
DELETE FROM discounts WHERE vendor_id = '2900c56d-81cd-4f44-8e93-e87e1d4b83f2';
DELETE FROM card_vendors WHERE vendor_id = '2900c56d-81cd-4f44-8e93-e87e1d4b83f2';
DELETE FROM vendors WHERE id = '2900c56d-81cd-4f44-8e93-e87e1d4b83f2';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Great Clips', 'Scottsdale, Arizona 85254, United States', 'Scottsdale, Arizona 85254, United States', 'Phoenix', 'Barber', 'beauty', 'Stapley Dr / Main St', 33.583610296520185, -111.9742146588955, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Vector Vinyl Works (9 1/2 S Morris, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = '3fd7a34e-eb6a-43e4-8ae9-f5010c226186';
DELETE FROM card_vendors WHERE vendor_id = '3fd7a34e-eb6a-43e4-8ae9-f5010c226186';
DELETE FROM vendors WHERE id = '3fd7a34e-eb6a-43e4-8ae9-f5010c226186';
-- Vegan Social (918 N 2nd St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '8c0f5f45-c369-4f2a-b1a0-858785c6ac4f';
DELETE FROM card_vendors WHERE vendor_id = '8c0f5f45-c369-4f2a-b1a0-858785c6ac4f';
DELETE FROM vendors WHERE id = '8c0f5f45-c369-4f2a-b1a0-858785c6ac4f';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Matt''s Big Breakfast', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Locally-Owned & Operated', 'restaurant', 'Downtown Phx Hub / Washington St', 33.4574488, -112.07233436, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Venezia's Pizzeria (660 S College Ave)
DELETE FROM discounts WHERE vendor_id = 'cb037345-9b1b-4aeb-b644-d809b9136775';
DELETE FROM card_vendors WHERE vendor_id = 'cb037345-9b1b-4aeb-b644-d809b9136775';
DELETE FROM vendors WHERE id = 'cb037345-9b1b-4aeb-b644-d809b9136775';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('North Italia', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Italian', 'restaurant', 'Veterans Way / College Ave', 33.42435791, -111.92720779, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Venezia's Pizzeria (660 S College Ave)
DELETE FROM discounts WHERE vendor_id = 'ef60c91e-a763-44b6-919e-b405b4b5947a';
DELETE FROM card_vendors WHERE vendor_id = 'ef60c91e-a763-44b6-919e-b405b4b5947a';
DELETE FROM vendors WHERE id = 'ef60c91e-a763-44b6-919e-b405b4b5947a';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('North Italia', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Tempe', 'Italian', 'restaurant', 'Mill Ave / 3rd St', 33.42435791, -111.92720779, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Vera Icon Nail Salon & Spa (555 N Central Ave, Suite 140)
DELETE FROM discounts WHERE vendor_id = 'bf105c68-5e0a-4126-83af-267e505673d4';
DELETE FROM card_vendors WHERE vendor_id = 'bf105c68-5e0a-4126-83af-267e505673d4';
DELETE FROM vendors WHERE id = 'bf105c68-5e0a-4126-83af-267e505673d4';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('27 Tattoo Studio', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Beauty/Barber/Tattoo', 'beauty', 'Downtown Phx Hub / Washington St', 33.45539118, -112.06927003, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Walgreens (1703 W Bethany Home Rd)
DELETE FROM discounts WHERE vendor_id = 'c05a892b-2095-4d04-83f8-0f295d74c0bb';
DELETE FROM card_vendors WHERE vendor_id = 'c05a892b-2095-4d04-83f8-0f295d74c0bb';
DELETE FROM vendors WHERE id = 'c05a892b-2095-4d04-83f8-0f295d74c0bb';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('CVS', 'Phoenix, Arizona 85015, United States', 'Phoenix, Arizona 85015, United States', 'Phoenix', 'pharmacy/convenience', 'beauty', 'Montebello / 19th Ave', 33.52114253, -112.0974879, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Walmart-area retail (Stapley/Main vicinity)
DELETE FROM discounts WHERE vendor_id = '89361ef6-0e52-4994-9b5d-e05370118c59';
DELETE FROM card_vendors WHERE vendor_id = '89361ef6-0e52-4994-9b5d-e05370118c59';
DELETE FROM vendors WHERE id = '89361ef6-0e52-4994-9b5d-e05370118c59';
-- Warehouse 215 (215 E Grant St)
DELETE FROM discounts WHERE vendor_id = '95c4d5ce-2825-45d2-a3d3-bfec8a20377a';
DELETE FROM card_vendors WHERE vendor_id = '95c4d5ce-2825-45d2-a3d3-bfec8a20377a';
DELETE FROM vendors WHERE id = '95c4d5ce-2825-45d2-a3d3-bfec8a20377a';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Legends Entertainment District', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Entertainment', 'other', 'Lincoln / Central Ave', 33.44674192, -112.07212358, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Wesmor Inc. (120 S Pomeroy St, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = 'aaa649f5-e2f0-4747-98e3-c0dde296732e';
DELETE FROM card_vendors WHERE vendor_id = 'aaa649f5-e2f0-4747-98e3-c0dde296732e';
DELETE FROM vendors WHERE id = 'aaa649f5-e2f0-4747-98e3-c0dde296732e';
-- Wesmor Inc. (120 S Pomeroy St, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = 'a23d3438-2d7e-4f14-bcee-595dfac5d446';
DELETE FROM card_vendors WHERE vendor_id = 'a23d3438-2d7e-4f14-bcee-595dfac5d446';
DELETE FROM vendors WHERE id = 'a23d3438-2d7e-4f14-bcee-595dfac5d446';
-- Wexford Science + Technology (850 N 5th St, Phoenix, AZ 85004)
DELETE FROM discounts WHERE vendor_id = '5b4a6197-c946-42fc-bdfc-de36bcd39341';
DELETE FROM card_vendors WHERE vendor_id = '5b4a6197-c946-42fc-bdfc-de36bcd39341';
DELETE FROM vendors WHERE id = '5b4a6197-c946-42fc-bdfc-de36bcd39341';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Health Sciences Education Building', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Education', 'other', 'Downtown Phx Hub / Washington St', 33.45259113, -112.06570517, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Women's TLC Recovery Home (32 S Macdonald, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = 'f993db23-a853-48d6-88f9-221bd6f05a4c';
DELETE FROM card_vendors WHERE vendor_id = 'f993db23-a853-48d6-88f9-221bd6f05a4c';
DELETE FROM vendors WHERE id = 'f993db23-a853-48d6-88f9-221bd6f05a4c';
-- Women's TLC Recovery Home (32 S Macdonald, Mesa, AZ 85210)
DELETE FROM discounts WHERE vendor_id = '362b6eb4-7c5e-460b-864b-b66dd3d9f32e';
DELETE FROM card_vendors WHERE vendor_id = '362b6eb4-7c5e-460b-864b-b66dd3d9f32e';
DELETE FROM vendors WHERE id = '362b6eb4-7c5e-460b-864b-b66dd3d9f32e';
-- Xico Inc. (no address)
DELETE FROM discounts WHERE vendor_id = '393e493c-c1bb-49ca-aeb6-dc91223ef3a4';
DELETE FROM card_vendors WHERE vendor_id = '393e493c-c1bb-49ca-aeb6-dc91223ef3a4';
DELETE FROM vendors WHERE id = '393e493c-c1bb-49ca-aeb6-dc91223ef3a4';
-- Yoshi's (4202 N 7th Ave, Phoenix, AZ 85013)
DELETE FROM discounts WHERE vendor_id = '18ae64aa-e218-418e-8a17-e747c38998dd';
DELETE FROM card_vendors WHERE vendor_id = '18ae64aa-e218-418e-8a17-e747c38998dd';
DELETE FROM vendors WHERE id = '18ae64aa-e218-418e-8a17-e747c38998dd';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Restaurant Progress', 'Phoenix, Arizona 85013, United States', 'Phoenix, Arizona 85013, United States', 'Phoenix', 'Japanese', 'restaurant', 'Indian School / Central Ave', 33.4995303, -112.08325074, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Youngblood Haircutters Downtown (50 E Adams St)
DELETE FROM discounts WHERE vendor_id = 'edd211d2-a8e7-47d8-8746-0e7b47d39fc3';
DELETE FROM card_vendors WHERE vendor_id = 'edd211d2-a8e7-47d8-8746-0e7b47d39fc3';
DELETE FROM vendors WHERE id = 'edd211d2-a8e7-47d8-8746-0e7b47d39fc3';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('27 Tattoo Studio', 'Phoenix, Arizona 85004, United States', 'Phoenix, Arizona 85004, United States', 'Phoenix', 'Beauty/Barber/Tattoo', 'beauty', 'Downtown Phx Hub / 1st Ave', 33.45539118, -112.06927003, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

-- Yucca Branch Library (Christown area)
DELETE FROM discounts WHERE vendor_id = 'ed67bc68-2e4b-44a6-8d58-79812953648c';
DELETE FROM card_vendors WHERE vendor_id = 'ed67bc68-2e4b-44a6-8d58-79812953648c';
DELETE FROM vendors WHERE id = 'ed67bc68-2e4b-44a6-8d58-79812953648c';
-- Zu Izakaya - ASU (1212 E Apache Blvd #107-109, Tempe, AZ 85281)
DELETE FROM discounts WHERE vendor_id = '4b7dd79e-0301-4db6-af8c-e2cd2dcc05ca';
DELETE FROM card_vendors WHERE vendor_id = '4b7dd79e-0301-4db6-af8c-e2cd2dcc05ca';
DELETE FROM vendors WHERE id = '4b7dd79e-0301-4db6-af8c-e2cd2dcc05ca';
INSERT INTO vendors (name, location, address, city, category, vendor_type, station, latitude, longitude, discount_terms, status)
VALUES ('Kuka Sushi and Izakaya', 'Tempe, Arizona 85281, United States', 'Tempe, Arizona 85281, United States', 'Phoenix', 'Sushi / Japanese / drinks', 'restaurant', 'Price-101 Fwy / Apache Blvd', 33.41462332, -111.91934713, 'Cannot be applied with any other offer\nNot redeemable for cash\nCan be used 1 time per week', 'approved')
RETURNING id; -- then link: INSERT INTO card_vendors + discounts (see import scripts)

COMMIT;
