/// A Flutter package for querying information about the application package.
library package_info_kit;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:package_info_kit/src/package_info_kit_platform_interface.dart';

/// Application metadata. Provides application bundle information on iOS and
/// application package information on Android.
class PackageInfo {
  /// Constructs an instance with the given values for testing.
  ///
  /// [PackageInfo] instances constructed this way won't actually reflect any
  /// real information from the platform, just whatever was passed in at
  /// construction time.
  const PackageInfo({
    required this.appName,
    required this.packageName,
    required this.version,
    required this.buildNumber,
    this.buildSignature = '',
    this.installerStore,
    this.installTime,
    this.updateTime,
    this.androidVersion,
    this.androidSdkVersion,
    this.androidCodename,
  });

  /// The app name.
  final String appName;

  /// The package name.
  final String packageName;

  /// The package version.
  ///
  /// Generated from the version in `pubspec.yaml`.
  final String version;

  /// The build number.
  ///
  /// Generated from the version in `pubspec.yaml`.
  final String buildNumber;

  /// The build signature.
  ///
  /// SHA-256 signing key signature (hex) on Android.
  /// Empty string on all the other platforms.
  final String buildSignature;

  /// The installer store. Indicates through which store this application was installed.
  final String? installerStore;

  /// The time when the application was installed.
  final DateTime? installTime;

  /// The time when the application was last updated.
  final DateTime? updateTime;

  /// The Android version (e.g., "12", "13").
  ///
  /// Only available on Android devices, null on other platforms.
  final String? androidVersion;

  /// The Android SDK version (e.g., 31, 33).
  ///
  /// Only available on Android devices, null on other platforms.
  final int? androidSdkVersion;

  /// The Android codename (e.g., "REL" for release versions).
  ///
  /// Only available on Android devices, null on other platforms.
  final String? androidCodename;

  /// Retrieves package information from the platform.
  ///
  /// The result is cached.
  static Future<PackageInfo> fromPlatform({String? baseUrl}) async {
    if (_cachedPackageInfo != null) {
      return _cachedPackageInfo!;
    }

    if (kIsWeb) {
      return _getWebPackageInfo(baseUrl: baseUrl);
    } else {
      return _getNativePackageInfo();
    }
  }

  static PackageInfo? _cachedPackageInfo;

  static Future<PackageInfo> _getNativePackageInfo() async {
    final packageInfoMap = await PackageInfoKitPlatform.instance.getAll();
        
    _cachedPackageInfo = PackageInfo(
      appName: packageInfoMap['appName'] as String,
      packageName: packageInfoMap['packageName'] as String,
      version: packageInfoMap['version'] as String,
      buildNumber: packageInfoMap['buildNumber'] as String,
      buildSignature: packageInfoMap['buildSignature'] as String? ?? '',
      installerStore: packageInfoMap['installerStore'] as String?,
      installTime: packageInfoMap['installTime'] != null
          ? DateTime.fromMillisecondsSinceEpoch(packageInfoMap['installTime'] as int)
          : null,
      updateTime: packageInfoMap['updateTime'] != null
          ? DateTime.fromMillisecondsSinceEpoch(packageInfoMap['updateTime'] as int)
          : null,
      androidVersion: packageInfoMap['androidVersion'] as String?,
      androidSdkVersion: packageInfoMap['androidSdkVersion'] as int?,
      androidCodename: packageInfoMap['androidCodename'] as String?,
    );
    
    return _cachedPackageInfo!;
  }

  static Future<PackageInfo> _getWebPackageInfo({String? baseUrl}) async {
    // For web, we would typically fetch version.json
    // This is a simplified implementation
    throw UnimplementedError('Web implementation not yet available');
  }

  /// Initializes the application metadata with mock values for testing.
  static void setMockInitialValues({
    required String appName,
    required String packageName,
    required String version,
    required String buildNumber,
    required String buildSignature,
    String? installerStore,
    DateTime? installTime,
    DateTime? updateTime,
    String? androidVersion,
    int? androidSdkVersion,
    String? androidCodename,
  }) {
    _cachedPackageInfo = PackageInfo(
      appName: appName,
      packageName: packageName,
      version: version,
      buildNumber: buildNumber,
      buildSignature: buildSignature,
      installerStore: installerStore,
      installTime: installTime,
      updateTime: updateTime,
      androidVersion: androidVersion,
      androidSdkVersion: androidSdkVersion,
      androidCodename: androidCodename,
    );
  }

  /// Gets a map representation of the [PackageInfo] instance.
  Map<String, dynamic> get data {
    return {
      'appName': appName,
      'packageName': packageName,
      'version': version,
      'buildNumber': buildNumber,
      'buildSignature': buildSignature,
      'installerStore': installerStore,
      'installTime': installTime?.millisecondsSinceEpoch,
      'updateTime': updateTime?.millisecondsSinceEpoch,
      'androidVersion': androidVersion,
      'androidSdkVersion': androidSdkVersion,
      'androidCodename': androidCodename,
    };
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PackageInfo &&
        other.appName == appName &&
        other.packageName == packageName &&
        other.version == version &&
        other.buildNumber == buildNumber &&
        other.buildSignature == buildSignature &&
        other.installerStore == installerStore &&
        other.installTime == installTime &&
        other.updateTime == updateTime &&
        other.androidVersion == androidVersion &&
        other.androidSdkVersion == androidSdkVersion &&
        other.androidCodename == androidCodename;
  }

  @override
  int get hashCode {
    return Object.hash(
      appName,
      packageName,
      version,
      buildNumber,
      buildSignature,
      installerStore,
      installTime,
      updateTime,
      androidVersion,
      androidSdkVersion,
      androidCodename,
    );
  }

  @override
  String toString() {
    return 'PackageInfo(appName: $appName, packageName: $packageName, '
        'version: $version, buildNumber: $buildNumber, '
        'buildSignature: $buildSignature, installerStore: $installerStore, '
        'installTime: $installTime, updateTime: $updateTime, '
        'androidVersion: $androidVersion, androidSdkVersion: $androidSdkVersion, '
        'androidCodename: $androidCodename)';
  }
}