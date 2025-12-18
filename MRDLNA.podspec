
Pod::Spec.new do |s|

  s.name         = "MRDLNA"
  s.version      = "0.1"
  s.summary      = "MRDLNA"
  s.homepage     = "https://github.com/albert"
  s.license      = { :type => "MIT", :file => "LICENSE" }
  s.author       = { "chenliming" => "albert@duodianmeihao.com" }
  s.platform     = :ios, "13.0"
  s.ios.deployment_target = "13.0"
  s.source       = { :git => "https://github.com/albert@duodianmeihao.com/LFLiveKit.git", :tag => "#{s.version}" }

 s.source_files = 'MRDLNA/MRDLNA/Classes/ARC/**/*'
  
  # s.resource_bundles = {
  #   'MRDLNA' => ['MRDLNA/MRDLNA/Assets/*.png']
  # }
  # s.public_header_files = 'Pod/Classes/**/*.h'
  
  s.libraries = 'icucore', 'c++', 'z', 'xml2'
  
  s.dependency 'CocoaAsyncSocket'
  
  s.xcconfig = {'ENABLE_BITCODE' => 'NO',
      'HEADER_SEARCH_PATHS' => '${SDKROOT}/usr/include/libxml2',
      'CLANG_ALLOW_NON_MODULAR_INCLUDES_IN_FRAMEWORK_MODULES' => 'YES'
  }
  
  s.subspec 'MRC' do |sp|
      sp.source_files = 'MRDLNA/MRDLNA/Classes/MRC/**/*'
      sp.requires_arc = false
  end
  
end
