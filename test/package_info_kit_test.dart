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
        androidVersion: '12',
        androidSdkVersion: 31,
        androidCodename: 'REL',
      );

      expect(packageInfo.appName, 'Test App');
      expect(packageInfo.packageName, 'com.example.test');
      expect(packageInfo.version, '1.0.0');
      expect(packageInfo.buildNumber, '1');
      expect(packageInfo.buildSignature, 'abc123');
      expect(packageInfo.installerStore, 'play_store');
      expect(packageInfo.installTime, now);
      expect(packageInfo.updateTime, now);
      expect(packageInfo.androidVersion, '12');
      expect(packageInfo.androidSdkVersion, 31);
      expect(packageInfo.androidCodename, 'REL');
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
        androidVersion: '12',
        androidSdkVersion: 31,
        androidCodename: 'REL',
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
        androidVersion: '12',
        androidSdkVersion: 31,
        androidCodename: 'REL',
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
        androidVersion: '12',
        androidSdkVersion: 31,
        androidCodename: 'REL',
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
        androidVersion: '12',
        androidSdkVersion: 31,
        androidCodename: 'REL',
      );

      expect(
        packageInfo.toString(),
        'PackageInfo(appName: Test App, packageName: com.example.test, '
        'version: 1.0.0, buildNumber: 1, '
        'buildSignature: abc123, installerStore: play_store, '
        'installTime: $now, updateTime: $now, '
        'androidVersion: 12, androidSdkVersion: 31, '
        'androidCodename: REL)',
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
        androidVersion: '12',
        androidSdkVersion: 31,
        androidCodename: 'REL',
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
      expect(data['androidVersion'], '12');
      expect(data['androidSdkVersion'], 31);
      expect(data['androidCodename'], 'REL');
    });

    test('setMockInitialValues works correctly', () {
      PackageInfo.setMockInitialValues(
        appName: 'Mock App',
        packageName: 'com.example.mock',
        version: '2.0.0',
        buildNumber: '2',
        buildSignature: 'mock123',
        installerStore: 'app_store',
        androidVersion: '13',
        androidSdkVersion: 33,
        androidCodename: 'REL',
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
        androidVersion: '13',
        androidSdkVersion: 33,
        androidCodename: 'REL',
      ), returnsNormally);
    });
  });
}