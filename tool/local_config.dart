import 'dart:convert';
import 'dart:io';
import 'dart:math';

void main() {
  final file = File('syncaid_server/config/passwords.yaml');
  if (!file.parent.existsSync()) {
    throw StateError('Run this command inside the extracted syncaid root.');
  }
  if (file.existsSync()) {
    stdout.writeln('Keeping the existing passwords.yaml.');
    return;
  }
  final random = Random.secure();
  String secret() =>
      base64Url.encode(List.generate(36, (_) => random.nextInt(256)));
  final result = StringBuffer();
  for (final mode in ['development', 'test']) {
    result.writeln('$mode:');
    result.writeln("  database: '${secret()}'");
    result.writeln("  serviceSecret: '${secret()}'");
  }
  file.createSync(exclusive: true);
  file.writeAsStringSync(result.toString(), flush: true);
  stdout.writeln('Created local credentials. Keep this file private.');
}
