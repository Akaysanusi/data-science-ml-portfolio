-- SAMPLE DATA: every person and detail here is made up. Rows get ids 1, 2, 3... in the order listed,
-- so keep parents above their children. Add new people at the bottom.
-- Order: name, relationship, gender, born, time, father_id, mother_id,
--        marital, spouse, state, city, address, phone, email, photo
INSERT INTO family_members
    (full_name, relationship, gender, date_of_birth, time_of_birth, father_id, mother_id,
     marital_status, spouse_name, state_of_origin, current_city, home_address,
     phone_number, email, photo_path)
VALUES
 -- id 1
 ('Tunde Example','Father','Male','1970-03-15','00:00', NULL, NULL,
  'Married','Ngozi Example','Lagos','Lagos','12 Sample Street',
  '+2340000000001','father@example.com','photos/father.jpg'),
 -- id 2
 ('Ngozi Example','Mother','Female','1975-08-22','00:00', NULL, NULL,
  'Married','Tunde Example','Lagos','Lagos','12 Sample Street',
  '+2340000000002','mother@example.com','photos/mother.jpg'),
 -- id 3
 ('David Example','Me','Male','2002-06-14','13:00', 1, 2,
  'Single', NULL,'Lagos','Lagos','12 Sample Street',
  '+2340000000003','me@example.com','photos/me.jpg'),
 -- id 4
 ('Emeka Example','Brother','Male','2005-01-09','00:00', 1, 2,
  'Single', NULL,'Lagos','Lagos','12 Sample Street',
  '+2340000000004','brother@example.com','photos/brother.jpg'),
 -- id 5
 ('Amaka Sample','Sister','Female','1998-11-30','00:00', 1, 2,
  'Married','Chidi Sample','Lagos','Abuja','5 Sample Close',
  '+2340000000005','sister@example.com','photos/sister.jpg'),
 -- id 6: niece, daughter of the sister (id 5)
 ('Zara Sample','Niece','Female','2020-04-05','00:00', NULL, 5,
  'Single', NULL,'Lagos','Abuja','5 Sample Close',
  NULL, NULL,'photos/niece.jpg');
