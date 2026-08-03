import 'package:acorn_client/acorn_client.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

late Client client;

/// Production Serverpod is the default.
///
/// Override this with `--dart-define=SERVERPOD_URL=...` when a different
/// environment is needed.
const _serverpodUrl = String.fromEnvironment(
  'SERVERPOD_URL',
  defaultValue: 'https://chronomap.api.serverpod.space/',
);

Future<void> initializeServerpodClient() async {
  final serverpodUri = Uri.parse(_serverpodUrl);
  if (!serverpodUri.hasScheme || serverpodUri.host.isEmpty) {
    throw StateError('Invalid SERVERPOD_URL: $_serverpodUrl');
  }

  final normalizedUrl = _serverpodUrl.endsWith('/')
      ? _serverpodUrl
      : '$_serverpodUrl/';

  client = Client(normalizedUrl)
    ..connectivityMonitor = FlutterConnectivityMonitor();
}
