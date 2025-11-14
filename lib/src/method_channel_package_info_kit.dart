import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:package_info_kit/src/package_info_kit_platform_interface.dart';

/// An implementation of [PackageInfoKitPlatform] that uses method channels.
class MethodChannelPackageInfoKit extends PackageInfoKitPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final MethodChannel methodChannel =
      const MethodChannel('dev.itsaqib.package_info_kit');

  @override
  Future<Map<String, dynamic>> getAll() async {
    final result = await methodChannel.invokeMapMethod<String, dynamic>('getAll');
    return result!;
  }
}