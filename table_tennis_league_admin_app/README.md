# Table Tennis League — Admin controlled edition

This version has two roles:
- **Administrator (you):** signs in with a Supabase email/password account; can add players, record matches, import/export backups and update ratings.
- **Viewers (friends):** do not need accounts; can view the leaderboard, player statistics and match history. Database permissions prevent them from writing, even if they try to bypass the hidden controls.

## 1. Create the Supabase project and admin account
1. Create a project at https://supabase.com.
2. In the Supabase dashboard, open **Authentication → Users → Add user**. Create your administrator email/password and confirm the user if prompted.
3. Copy the administrator user's **UUID** from the Users page. Keep the password private; do not share it with friends.

## 2. Set up secure database permissions
1. Open **SQL Editor** in Supabase.
2. Open `supabase-setup.sql` from this app folder.
3. Replace both occurrences of `ADMIN-USER-UUID-BELOW` with the administrator UUID you copied. Keep the single quotes around the UUID.
4. Run the complete SQL script.

The resulting permissions allow anyone with the public project URL/key to read league data, but only the specified authenticated admin UUID can insert, update or delete it. Do not use a Supabase service-role key in this app.

## 3. Connect the administrator's device
1. Host this folder on an HTTPS static host (Netlify, Cloudflare Pages or GitHub Pages).
2. Open the app URL and go to **League setup**.
3. Enter the Supabase Project URL, anon/public key, a league code (for example `PEHOWA-TT-01`) and the same admin UUID.
4. Press **Connect / sync cloud league**.
5. Enter the administrator email and password at the top and press **Admin login**.
6. You can now add players and record matches.

## 4. Connect friends' phones (view-only)
Share the hosted app URL and the four setup values (Project URL, anon/public key, league code and admin UUID). Friends enter them under **League setup** and press **Connect / sync cloud league**. They do **not** need an account and must not be given your admin email/password. They will see the leaderboard and history, without editing controls.

## Ratings and app behavior
- Elo expected score uses the standard 400-point scale.
- K factor can be 24, 32 or 40.
- Rating changes are zero-sum between the two players.
- A capped, modest multiplier (up to 1.25) reflects the difference in sets won.
- Match result is determined by the selected best-of format; each set must be won by 2 points and reach at least 11.
- Match history records individual set scores, date and rating change.
- Cloud changes are subscribed in real time when connected; viewers' pages update when the administrator saves a change.

## Security notes
- The anon/public key is intended to be shared with viewers. Never use the service-role/secret key in the app.
- The admin UUID is not a password. Actual write protection is enforced by Supabase Row Level Security (RLS), not merely by hiding buttons.
- The viewer policy is public-read so friends do not need accounts. Anyone who obtains the project URL and anon/public key can potentially read league rows (the anon key is not a password). Do not store private or sensitive information in this league. Share the app connection details only with intended viewers.
- Keep the admin password private and use a strong unique password.
