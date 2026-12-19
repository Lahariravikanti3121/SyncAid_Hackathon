# Serverpod Cloud handoff
No Cloud association or deployed API was available in this workspace. The project uses the CLI-created web route at / and the generated runtime API configuration endpoint at /assets/assets/config.json. The examplepod.com entries in the production template are placeholders. Use the managed runtime values for your actual project. The static localhost asset is a development fallback. Do not upload the local build by itself to a static host without setting SERVER_URL.

## Protect the existing project
Locate the previously linked CLI workspace and inspect its package names, .scloud association, server configuration and migration registry. Compare those files with this project before integrating changes. This archive has a standalone initial migration. Never apply that baseline on top of an existing Serverpod database. Preserve existing migrations and generate a forward migration for the merged models. Replace imports with the original package names as needed and regenerate the client. Do not copy local guest credentials into Cloud.

## Deploy after verifying the target
Run these commands in the verified, linked project root. Use the actual package directories if different.

~~~bat
flutter pub get
cd syncaid_server
serverpod --no-analytics generate
cd ..
dart analyze
serverpod --no-analytics cloud auth login
serverpod --no-analytics cloud deploy
~~~

For a genuinely new, unlinked project only, the first deployment uses serverpod --no-analytics cloud launch. Keep PostgreSQL enabled. Skip launch if your team already has the project. Do not run launch to fix a lost association. Sign in with the team account and confirm the project ID in the console.

Use the exact HTTPS web and API addresses displayed by the console. The API address is for the client. Open the web address in a browser. Verify /assets/assets/config.json returns the correct HTTPS API. If the Flutter bundle is missing, build it before starting the server or deploying. The server pubspec has a flutter_build script. For a manual build from Windows CMD use the following in the root, with the verified HTTPS API including a trailing slash.

~~~bat
set /p API_URL=Paste the HTTPS API URL including trailing slash:
cd syncaid_flutter
flutter build web --dart-define=SERVER_URL=%API_URL%
xcopy /E /I /Y build\web ..\syncaid_server\web\app
cd ..
~~~

Use the same SERVER_URL flag with flutter run for native devices. Use HTTPS on phones. Confirm real browser access, the room stream, a late join after network interruption and receipt reconciliation on another device. Check Cloud logs and the migration registry. Submit the working web URL and any required repository link through your team's normal submission process. No login, upload, deployment, publication or submission has been performed by this build.
