Pod::Spec.new do |s|
  s.name = 'AdSetQDOAdapter'
  s.version = '2.0.0.0.1'
  s.summary = 'AdSetQDO iOS SDK 渠道适配器'
  s.homepage = 'https://github.com/OSETSDK/AdSetQDOAdapter'
  s.license = { :type => 'MIT', :file => 'LICENSE' }
  s.author = { 'shenshi' => 'yaohaofei@shenshiads.com' }
  s.source = { :git => 'https://github.com/OSETSDK/AdSetQDOAdapter.git', :tag => s.version.to_s }

  s.platform = :ios, '12.0'
  s.prepare_command = <<-'CMD'
    set -eu
    printf '%s  %s\n' 'c7285c8088f2d510eb730142bc0d1f23e2ea33b966149e1a97a883777852641b' 'AdSetQDOAdapter-2.0.0.0-xcframework.zip' | shasum -a 256 -c -
    unzip -oq 'AdSetQDOAdapter-2.0.0.0-xcframework.zip'
  CMD
  s.vendored_frameworks = 'AdSetQDOAdapter.xcframework'
  s.frameworks = 'Foundation', 'UIKit'
  s.dependency 'OSETCoreAd', '>= 7.0.4.8'
  s.dependency 'AdSetQDOAdSDK/AdSetQDO', '= 3.9.4.1'
  s.user_target_xcconfig = { 'OTHER_LDFLAGS' => '-ObjC' }
end
