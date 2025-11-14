#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint package_info_kit.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'package_info_kit'
  s.version          = '0.0.1'
  s.summary          = 'A Flutter package for querying information about the application package.'
  s.description      = <<-DESC
A Flutter package for querying information about the application package, such as CFBundleVersion on iOS or versionCode on Android.
                       DESC
  s.homepage         = 'https://github.com/itsaqibdev/package_info_kit'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'ItsAQibDev' => 'itsaqibus228@gmail.com' }
  s.source           = { :path => '.' }
  s.source_files = 'Classes/**/*'
  s.dependency 'Flutter'
  s.platform = :ios, '12.0'

  # Flutter.framework does not contain a i386 slice.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.swift_version = '5.0'
end