# Grand Horizon Hotel Management System — Activity 5

A Node.js + Express + MySQL integration lab with separate PMS, POS, and MDM databases.

## Requirements
- Node.js 18 or newer
- npm 9 or newer
- MySQL 8.0+ (or compatible MariaDB)
- Browser and VS Code

## Install
1. Open this folder in VS Code.
2. Copy `.env.example` to `.env`.
3. Edit `.env` and enter your actual MySQL credentials. Do not share `.env`.
4. Open a terminal in this folder and run:

```bash
npm install
```

5. Create the three databases and seed records. In Windows Command Prompt:

```cmd
mysql -u root -p < sql\setup.sql
```

If the `mysql` command is not recognized, open phpMyAdmin, select the SQL tab, paste the contents of `sql/setup.sql`, and click Go. **Warning:** the setup script drops and recreates `pms_db`, `pos_db`, and `mdm_db`; back up any existing databases first.

6. Start the server:

```bash
npm start
```

7. Open <http://localhost:3000>.

## Main modules
Dashboard, Bookings, Rooms, POS Terminal, MDM Hub, Advanced Labs, and Sync Log.

## Important API routes
- `GET /api/dashboard/stats`
- `GET /api/hotels`
- `GET /api/rooms`
- `GET /api/reservations`
- `POST /api/reservations`
- `PUT /api/reservations/:id/status`
- `GET /api/pms/data`
- `POST /api/pos/charge`
- `POST /api/pos/concurrent-charge`
- `POST /api/etl`
- `GET /api/mdm/data`
- `GET /api/checkout/:guest_id`
- `GET /api/sync/log`
- `POST /api/reset`

## Bonus Task 12 — Option C
This project adds `requires_approval` to POS transactions. A negative amount is stored as pending approval, a `POS_REQUIRES_APPROVAL` event is logged, and the charge is not posted to a guest folio. Test it with:

```json
{
  "customer_name": "Ana Reyes",
  "amount": -100,
  "idempotency_key": "bonus-negative-001"
}
```

Expected: HTTP 202, `requires_approval: true`, and no folio update.

## Notes
- Screenshots must be captured from your own running application and Postman session. The included worksheet lists the required evidence.
- The seed data contains deliberate data-quality problems. Do not clean the seed data before completing Tasks 1–7.
- The Reset button restores the seed state and clears dynamic test data.
