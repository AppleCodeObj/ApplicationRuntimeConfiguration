Pod::Spec.new do |s|
  s.name = 'ApplicationRuntimeConfiguration'
  s.version = '1.0.0'
  s.summary = 'Runtime configuration and login contracts.'
  s.homepage = 'https://github.com/AppleCodeObj/ApplicationRuntimeConfiguration'
  s.authors = { 'SDK Maintainers' => 'sdk@example.com' }
  s.license = { :type => 'Proprietary' }
  s.source = { :git => 'https://github.com/AppleCodeObj/ApplicationRuntimeConfiguration.git', :tag => s.version.to_s }
  s.ios.deployment_target = '16.0'
  s.swift_version = '5.9'
  s.static_framework = true
  s.source_files = 'Sources/ApplicationRuntimeConfiguration/**/*.swift'
  s.frameworks = 'UIKit'
end
