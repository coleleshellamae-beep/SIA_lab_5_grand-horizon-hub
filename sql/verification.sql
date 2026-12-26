-- Activity 5 verification queries

-- Task 1: baseline
SELECT COUNT(*) AS hotels FROM pms_db.hotels;
SELECT COUNT(*) AS rooms FROM pms_db.rooms;
SELECT COUNT(*) AS reservations FROM pms_db.reservations;
SELECT COUNT(*) AS checked_in
FROM pms_db.reservations WHERE status = 'Checked-In';
SELECT COUNT(*) AS available_rooms
FROM pms_db.rooms WHERE status = 'Available';
SELECT r.folio_charges AS sarah_folio
FROM pms_db.reservations r WHERE r.guest_id = 2 AND r.status = 'Checked-In';

-- Task 3: failed Jim Halpert charge remains in POS
SELECT * FROM pos_db.transactions WHERE customer_name = 'Jim Halpert';

-- Task 6: ETL results
SELECT COUNT(*) AS golden_records FROM mdm_db.golden_records;
SELECT * FROM mdm_db.golden_records ORDER BY total_pos_spend DESC;
SELECT * FROM mdm_db.sync_events ORDER BY id DESC;

-- Task 7: data quality checks
SELECT * FROM pms_db.guests WHERE email IS NULL OR email = '';
SELECT * FROM pms_db.guests WHERE email LIKE '%invalid%';
SELECT guest_name, COUNT(*) AS occurrences
FROM pms_db.guests GROUP BY guest_name HAVING COUNT(*) > 1;
SELECT * FROM pos_db.transactions WHERE amount < 0;
SELECT * FROM pos_db.transactions WHERE TRIM(customer_name) = '';
SELECT * FROM pos_db.transactions WHERE LENGTH(TRIM(customer_name)) < 5;
SELECT * FROM pos_db.transactions WHERE customer_name LIKE '%Tenant%';

-- Task 8 and 10: reset Sarah's folio before testing
UPDATE pms_db.reservations SET folio_charges = 0
WHERE guest_id = 2 AND status = 'Checked-In';

-- Task 11: verify external partner charges
SELECT event_type, description, status
FROM mdm_db.sync_events
WHERE event_type IN ('SYNC_SUCCESS', 'SYNC_FAILED')
ORDER BY id DESC LIMIT 10;

SELECT g.guest_name, r.folio_charges
FROM pms_db.guests g
JOIN pms_db.reservations r ON g.id = r.guest_id
WHERE g.guest_name IN ('Bob Smith', 'Michael Scott')
  AND r.status = 'Checked-In';

-- Task 11.1 reset verification
SELECT COUNT(*) FROM pms_db.guests; -- 20
SELECT COUNT(*) FROM pms_db.reservations; -- 15
SELECT COUNT(*) FROM pos_db.transactions WHERE idempotency_key LIKE 'pre-%'; -- 25
SELECT COUNT(*) FROM mdm_db.golden_records; -- 0 after reset
