# Windows setup
Use a short new path such as C:\Hackathon\syncaid. Do not extract over a previous workspace. The commands below are for Windows CMD. Use Flutter 3.50.3 with its bundled Dart or a compatible later stable version and the Serverpod 4.2.0 CLI. Git and Chrome should be available. Initial dependency and embedded PostgreSQL downloads require internet.

~~~bat
cd /d C:\Hackathon\syncaid
flutter --version
flutter doctor
dart --version
where serverpod
serverpod --no-analytics version
~~~

If the CLI is missing, install it once. Skip this if the existing version matches.

~~~bat
dart pub global activate serverpod_cli 4.2.0
set "PATH=%PATH%;%LOCALAPPDATA%\Pub\Cache\bin"
~~~

From the root run **Start-SyncAid.cmd** or use these equivalent steps.

~~~bat
flutter pub get
dart tool\local_config.dart
cd syncaid_server
serverpod --no-analytics generate
cd ..
serverpod --no-analytics start
~~~

The setup helper generates development and test secrets locally and preserves an existing file. Keep passwords.yaml private and retain it with the local database. The included migration is already generated. Allow the runner to apply pending migrations. Use M if offered. Do not create a second initial migration. The intended development database uses dataPath and port 8090. Use just the embedded database. If a port is occupied, inspect the runner's actual ports and existing processes before starting another server.

Look at the runner's Flutter address and open that address in Chrome. This ZIP also contains a compiled web app. With the default local ports, open [http://localhost:8082/](http://localhost:8082/) in Chrome once Serverpod is listening. This address works on the host laptop while the server runs. The API normally uses port 8080. The API root is not the interface. If the runner has not opened Flutter, use a second CMD window while the server stays running.

~~~bat
cd /d C:\Hackathon\syncaid\syncaid_flutter
flutter run -d chrome --dart-define=SERVER_URL=http://localhost:8080/
~~~

For local testing on one laptop use different browser profiles on the same web address. Ordinary tabs share credentials. For phones use the actual HTTPS deployment. Plain HTTP on a LAN can block secure browser storage. A phone's localhost refers to that phone.

## Verify
Use a separate CMD window. The generated-client check expects a running local API on 8080 and creates fictional rooms. It must never be pointed at a production database.

~~~bat
cd /d C:\Hackathon\syncaid
dart analyze
cd syncaid_server
dart test test\engine_test.dart
cd ..\syncaid_client
dart run tool\check.dart
cd ..\syncaid_flutter
flutter analyze
flutter test
flutter build web
~~~

For a later schema change run serverpod --no-analytics generate and then serverpod --no-analytics create-migration inside syncaid_server. Review the SQL before applying. Keep prior migrations.

## Troubleshooting
- A private room requires the full role invitation. The eight-character code alone is sufficient for a public room.
- If you see zero matches, approve priority and check that both records use the same category. An in-transit quantity is reserved until the requester confirms.
- Use the Room tab to start a new room from existing settings. The coordinator starts a waiting session on the Lobby tab.
- After a server restart, keep the browser profile and address unchanged. Retry the stream or resume the room. Clearing site storage loses the guest identity.
