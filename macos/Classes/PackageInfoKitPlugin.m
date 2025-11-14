#import "PackageInfoKitPlugin.h"

@implementation PackageInfoKitPlugin

+ (void)registerWithRegistrar:(NSObject<FlutterPluginRegistrar>*)registrar {
  FlutterMethodChannel* channel = [FlutterMethodChannel
      methodChannelWithName:@"dev.itsaqib.package_info_kit"
            binaryMessenger:[registrar messenger]];
  PackageInfoKitPlugin* instance = [[PackageInfoKitPlugin alloc] init];
  [registrar addMethodCallDelegate:instance channel:channel];
}

- (void)handleMethodCall:(FlutterMethodCall*)call result:(FlutterResult)result {
  if ([@"getAll" isEqualToString:call.method]) {
    NSDictionary* info = [self getPackageInfo];
    result(info);
  } else {
    result(FlutterMethodNotImplemented);
  }
}

- (NSDictionary*)getPackageInfo {
  // Get the main bundle
  NSBundle* mainBundle = [NSBundle mainBundle];
  
  // Create dictionary to hold package info
  NSMutableDictionary* info = [NSMutableDictionary dictionary];
  
  // App name
  NSString* appName = mainBundle.infoDictionary[@"CFBundleDisplayName"];
  if (appName == nil) {
    appName = mainBundle.infoDictionary[@"CFBundleName"];
  }
  info[@"appName"] = appName ?: @"";
  
  // Package name (bundle identifier)
  info[@"packageName"] = mainBundle.bundleIdentifier ?: @"";
  
  // Version
  info[@"version"] = mainBundle.infoDictionary[@"CFBundleShortVersionString"] ?: @"";
  
  // Build number
  info[@"buildNumber"] = mainBundle.infoDictionary[@"CFBundleVersion"] ?: @"";
  
  // Build signature (not applicable on macOS, so empty string)
  info[@"buildSignature"] = @"";
  
  // Installer store (not easily accessible on macOS, so empty string)
  info[@"installerStore"] = @"";
  
  // Install time and update time (not easily accessible on macOS, so nil)
  info[@"installTime"] = [NSNull null];
  info[@"updateTime"] = [NSNull null];
  
  // Android version and SDK information (not applicable on macOS, so nil)
  info[@"androidVersion"] = [NSNull null];
  info[@"androidSdkVersion"] = [NSNull null];
  info[@"androidCodename"] = [NSNull null];
  
  return [info copy];
}

@end