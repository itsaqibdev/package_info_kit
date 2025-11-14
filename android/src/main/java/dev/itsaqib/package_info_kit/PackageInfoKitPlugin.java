package dev.itsaqib.package_info_kit;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.os.Build;

import androidx.annotation.NonNull;

import java.util.HashMap;
import java.util.Map;

import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;
import io.flutter.plugin.common.MethodChannel.MethodCallHandler;
import io.flutter.plugin.common.MethodChannel.Result;

/** PackageInfoKitPlugin */
public class PackageInfoKitPlugin implements FlutterPlugin, MethodCallHandler {
  /// The MethodChannel that will the communication between Flutter and native Android
  private MethodChannel channel;
  private Context context;

  @Override
  public void onAttachedToEngine(@NonNull FlutterPluginBinding flutterPluginBinding) {
    context = flutterPluginBinding.getApplicationContext();
    channel = new MethodChannel(flutterPluginBinding.getBinaryMessenger(), "dev.itsaqib.package_info_kit");
    channel.setMethodCallHandler(this);
  }

  @Override
  public void onMethodCall(@NonNull MethodCall call, @NonNull Result result) {
    if (call.method.equals("getAll")) {
      try {
        Map<String, Object> info = getPackageInfo();
        result.success(info);
      } catch (Exception e) {
        result.error("ERROR", e.getMessage(), null);
      }
    } else {
      result.notImplemented();
    }
  }

  @Override
  public void onDetachedFromEngine(@NonNull FlutterPluginBinding binding) {
    channel.setMethodCallHandler(null);
  }

  private Map<String, Object> getPackageInfo() throws PackageManager.NameNotFoundException {
    PackageManager pm = context.getPackageManager();
    PackageInfo packageInfo = pm.getPackageInfo(context.getPackageName(), 0);

    Map<String, Object> info = new HashMap<>();
    info.put("appName", pm.getApplicationLabel(packageInfo.applicationInfo).toString());
    info.put("packageName", packageInfo.packageName);
    info.put("version", packageInfo.versionName);
    info.put("buildNumber", String.valueOf(packageInfo.versionCode));
    
    // Build signature (SHA-256 hash of the signing certificate)
    String buildSignature = "";
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
      if (packageInfo.signingInfo != null) {
        buildSignature = packageInfo.signingInfo.toString(); // Simplified for now
      }
    } else {
      // For older versions
      if (packageInfo.signatures != null && packageInfo.signatures.length > 0) {
        buildSignature = packageInfo.signatures[0].toCharsString(); // Simplified for now
      }
    }
    info.put("buildSignature", buildSignature);
    
    // Installer store
    String installerStore = "";
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
      installerStore = pm.getInstallSourceInfo(packageInfo.packageName).getInstallingPackageName();
    } else {
      installerStore = pm.getInstallerPackageName(packageInfo.packageName);
    }
    info.put("installerStore", installerStore);
    
    // Install time and update time
    info.put("installTime", packageInfo.firstInstallTime);
    info.put("updateTime", packageInfo.lastUpdateTime);
    
    // Android version and SDK information
    info.put("androidVersion", Build.VERSION.RELEASE);
    info.put("androidSdkVersion", Build.VERSION.SDK_INT);
    info.put("androidCodename", Build.VERSION.CODENAME);
    
    return info;
  }
}