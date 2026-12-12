# OAKWOOD — streaming discovery MVP

A responsive PHP/MySQL web app inspired by the supplied NullFlix and NetMirror interface references. It includes a cinematic home page, catalogue, search, title details, sign-up/sign-in, and a persistent My List for signed-in users. Subscription and payment features are intentionally excluded.

## Important content note

The seeded catalogue entries are illustrative placeholders, not real licensed titles. This project does not contain movie files and does not connect to unofficial streaming mirrors. Playback is deliberately disabled unless an administrator inserts a verified, authorised playback URL and sets `playback_rights_verified=1` for that title. Only use video URLs you have permission to distribute.

## Stack

- PHP 8.2+
- MySQL 8.4 / PDO
- HTML, CSS, vanilla JavaScript
- No framework or build step

## Deploy to EthioDeploy

1. Create a GitHub repository named `oakwood` and upload the contents of this folder to its root.
2. Sign in to EthioDeploy with GitHub and create a project from that repository.
3. Add the MySQL addon in the project's Addons tab. EthioDeploy injects `DATABASE_URL` automatically.
4. Open the project's Database / SQL editor and run `database/schema.sql`, then `database/seed.sql`.
5. Open the deployed `https://<project>.ethiodeploy.app` URL.

EthioDeploy detects PHP from `composer.json` or `index.php`; this project uses `public/index.php` as the document root. PDO MySQL is included in the host PHP image. Do not create an `.htaccess` file: EthioDeploy uses nginx.

## Local setup

- Create a MySQL database.
- Import `database/schema.sql`, then `database/seed.sql`.
- Configure `DATABASE_URL` or `DB_HOST`, `DB_PORT`, `DB_NAME`, `DB_USER`, `DB_PASSWORD` in your local environment.
- Serve the `public/` directory as the web root, e.g. `php -S 127.0.0.1:8000 -t public`.

## Included functionality

- Responsive dark OAKWOOD identity with red accent.
- Featured hero, trending titles, African cinema section, series section and catalogue grid.
- Search/filter interactions.
- Title detail modal.
- Account registration and login with `password_hash` / `password_verify`.
- Session cookie flags and CSRF protection on state-changing requests.
- My List stored in MySQL.
- Server-side playback-rights gate.

## Not included yet

- Admin content-management interface.
- TMDB API integration.
- Licensed content acquisition, transcoding, CDN or video hosting.
- Subscription, payments, adverts, mobile apps, DRM, recommendations and watch-progress sync.

## Add a licensed title

Insert a row into `movies` with a unique `slug`, set `is_published=1`, and only after confirming your licence set `playback_url` and `playback_rights_verified=1`. The player button remains disabled otherwise. Do not store private provider credentials in frontend JavaScript.
