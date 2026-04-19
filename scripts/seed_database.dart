import 'dart:convert';
import 'dart:io';

Future<void> main(List<String> args) async {
  final seedPath = File('scripts/rtdb_seed_data.json');
  if (!await seedPath.exists()) {
    stderr.writeln('Missing scripts/rtdb_seed_data.json');
    exitCode = 2;
    return;
  }

  final raw = await seedPath.readAsString();
  final decoded = jsonDecode(raw);
  if (decoded is! Map<String, dynamic> || decoded['ai_models'] is! Map) {
    stderr.writeln('Seed JSON must be an object with root key "ai_models".');
    exitCode = 2;
    return;
  }

  final models = Map<String, dynamic>.from(decoded['ai_models'] as Map);
  stdout.writeln('Loaded ${models.length} ai_models from seed JSON.');

  // Optional: push to RTDB using REST API.
  // Usage:
  //   FIREBASE_RTDB_URL="https://<db>.firebaseio.com" FIREBASE_AUTH_TOKEN="<token>" dart run scripts/seed_database.dart --push
  final shouldPush = args.contains('--push');
  if (!shouldPush) {
    stdout.writeln(
      'Not pushing. Import scripts/rtdb_seed_data.json via Firebase Console → Realtime Database → Import JSON.',
    );
    return;
  }

  final baseUrl = Platform.environment['FIREBASE_RTDB_URL'];
  final authToken = Platform.environment['FIREBASE_AUTH_TOKEN'];
  if (baseUrl == null || baseUrl.isEmpty) {
    stderr.writeln('Missing FIREBASE_RTDB_URL env var.');
    exitCode = 2;
    return;
  }
  if (authToken == null || authToken.isEmpty) {
    stderr.writeln('Missing FIREBASE_AUTH_TOKEN env var.');
    exitCode = 2;
    return;
  }

  final uri = Uri.parse('$baseUrl/.json?auth=$authToken');
  final client = HttpClient();
  try {
    final req = await client.putUrl(uri);
    req.headers.contentType = ContentType.json;
    req.write(jsonEncode(decoded));
    final res = await req.close();
    final body = await res.transform(utf8.decoder).join();
    if (res.statusCode < 200 || res.statusCode >= 300) {
      stderr.writeln('Push failed (${res.statusCode}): $body');
      exitCode = 1;
      return;
    }
    stdout.writeln('Push succeeded (${res.statusCode}).');
  } finally {
    client.close(force: true);
  }
}

