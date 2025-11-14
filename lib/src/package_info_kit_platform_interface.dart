import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// The interface that implementations of package_info_kit must implement.
///
/// Platform implementations should extend this class rather than implement it
/// because `implements` does not consider getters and setters but `extends` does.
abstract class PackageInfoKitPlatform {
  /// The default instance of [PackageInfoKitPlatform] to use.
  ///
  /// Defaults to [MethodChannelPackageInfoKit].
  static PackageInfoKitPlatform get instance => _instance;

  static PackageInfoKitPlatform _instance = MethodChannelPackageInfoKit();

  /// Sets the instance of [PackageInfoKitPlatform] to use.
  ///
  /// This is useful for testing.
  static set instance(PackageInfoKitPlatform instance) {
    _instance = instance;
  }

  /// Retrieves all package information from the platform.
  Future<Map<String, dynamic>> getAll();
}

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