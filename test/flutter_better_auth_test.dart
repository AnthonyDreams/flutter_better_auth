import 'dart:io';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_better_auth/flutter_better_auth.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

/// Unit tests have no platform plugins, so the client's storage gets a
/// temporary directory instead of the app documents directory.
class _TemporaryPathProvider extends PathProviderPlatform
    with MockPlatformInterfaceMixin {
  _TemporaryPathProvider(this.root);

  final Directory root;

  @override
  Future<String?> getApplicationDocumentsPath() async => root.path;

  @override
  Future<String?> getApplicationSupportPath() async => root.path;

  @override
  Future<String?> getTemporaryPath() async => root.path;
}

void main() {
  late Directory root;

  setUp(() async {
    root = await Directory.systemTemp.createTemp('flutter_better_auth_test');
    PathProviderPlatform.instance = _TemporaryPathProvider(root);
  });

  tearDown(() => root.delete(recursive: true));

  group("Test Flutter better Auth", () {
    test('Test singleton', () async {
      WidgetsFlutterBinding.ensureInitialized();
      await FlutterBetterAuth.initialize(url: "http://10.2.2.0");
      final betterAuthClient = FlutterBetterAuth.client;
      final betterAuthClient2 = FlutterBetterAuth.client;
      expect(betterAuthClient, betterAuthClient2);
    });
  });
}
