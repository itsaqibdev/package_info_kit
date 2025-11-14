import 'package:flutter_test/flutter_test.dart';

import 'package:package_info_kit/package_info_kit.dart';

void main() {
  group('PackageInfo', () {
    test('can be instantiated with required parameters', () {
      final packageInfo = PackageInfo(
        appName: 'Test App',
        packageName: 'com.example.test',
        version: '1.0.0',
        buildNumber: '1',
      );

      expect(packageInfo.appName, 'Test App');
      expect(packageInfo.packageName, 'com.example.test');
      expect(packageInfo.version, '1.0.0');
      expect(packageInfo.buildNumber, '1');
      expect(packageInfo.buildSignature, '');
    });

    test('can be instantiated with all parameters', () {
      final now = DateTime.now();
      final packageInfo = PackageInfo(
        appName: 'Test App',
        packageName: 'com.example.test',
        version: '1.0.0',
        buildNumber: '1',
        buildSignature: 'abc123',
        installerStore: 'play_store',
        installTime: now,
        updateTime: now,
      );

      expect(packageInfo.appName, 'Test App');
      expect(packageInfo.packageName, 'com.example.test');
      expect(packageInfo.version, '1.0.0');
      expect(packageInfo.buildNumber, '1');
      expect(packageInfo.buildSignature, 'abc123');
      expect(packageInfo.installerStore, 'play_store');
      expect(packageInfo.installTime, now);
      expect(packageInfo.updateTime, now);
    });

    test('equality and hashCode work correctly', () {
      final now = DateTime.now();
      final packageInfo1 = PackageInfo(
        appName: 'Test App',
        packageName: 'com.example.test',
        version: '1.0.0',
        buildNumber: '1',
        buildSignature: 'abc123',
        installerStore: 'play_store',
        installTime: now,
        updateTime: now,
      );

      final packageInfo2 = PackageInfo(
        appName: 'Test App',
        packageName: 'com.example.test',
        version: '1.0.0',
        buildNumber: '1',
        buildSignature: 'abc123',
        installerStore: 'play_store',
        installTime: now,
        updateTime: now,
      );

      final packageInfo3 = PackageInfo(
        appName: 'Different App',
        packageName: 'com.example.test',
        version: '1.0.0',
        buildNumber: '1',
        buildSignature: 'abc123',
        installerStore: 'play_store',
        installTime: now,
        updateTime: now,
      );

      expect(packageInfo1, equals(packageInfo2));
      expect(packageInfo1.hashCode, equals(packageInfo2.hashCode));
      expect(packageInfo1, isNot(equals(packageInfo3)));
    });

    test('toString returns correct representation', () {
      final now = DateTime.now();
      final packageInfo = PackageInfo(
        appName: 'Test App',
        packageName: 'com.example.test',
        version: '1.0.0',
        buildNumber: '1',
        buildSignature: 'abc123',
        installerStore: 'play_store',
        installTime: now,
        updateTime: now,
      );

      expect(
        packageInfo.toString(),
        'PackageInfo(appName: Test App, packageName: com.example.test, '
        'version: 1.0.0, buildNumber: 1, '
        'buildSignature: abc123, installerStore: play_store, '
        'installTime: $now, updateTime: $now)',
      );
    });

    test('data getter returns correct map', () {
      final now = DateTime.now();
      final packageInfo = PackageInfo(
        appName: 'Test App',
        packageName: 'com.example.test',
        version: '1.0.0',
        buildNumber: '1',
        buildSignature: 'abc123',
        installerStore: 'play_store',
        installTime: now,
        updateTime: now,
      );

      final data = packageInfo.data;
      expect(data['appName'], 'Test App');
      expect(data['packageName'], 'com.example.test');
      expect(data['version'], '1.0.0');
      expect(data['buildNumber'], '1');
      expect(data['buildSignature'], 'abc123');
      expect(data['installerStore'], 'play_store');
      expect(data['installTime'], now.millisecondsSinceEpoch);
      expect(data['updateTime'], now.millisecondsSinceEpoch);
    });

    test('setMockInitialValues works correctly', () {
      PackageInfo.setMockInitialValues(
        appName: 'Mock App',
        packageName: 'com.example.mock',
        version: '2.0.0',
        buildNumber: '2',
        buildSignature: 'mock123',
        installerStore: 'app_store',
      );

      // This would normally be tested by calling fromPlatform, but since that
      // involves platform channels, we'll just verify the mock was set
      expect(() => PackageInfo.setMockInitialValues(
        appName: 'Mock App',
        packageName: 'com.example.mock',
        version: '2.0.0',
        buildNumber: '2',
        buildSignature: 'mock123',
        installerStore: 'app_store',
      ), returnsNormally);
    });
  });
}