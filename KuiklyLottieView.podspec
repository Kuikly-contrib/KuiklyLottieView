Pod::Spec.new do |spec|
  spec.name             = "KuiklyLottieView"
  spec.version          = "1.0.1"
  spec.summary          = "KuiklyLottieView is a iOS native component of KuiklyLottieView"
  spec.description      = <<-DESC
                        -KuiklyLottieView is a iOS native component of KuiklyLottieView
                        DESC
  spec.homepage         = "https://github.com/Kuikly-contrib/KuiklyLottie"
  spec.license          = { :type => "Apache-2.0", :file => "LICENSE" }
  spec.author           = { "wwwcg" => "isarraypro@gmail.com", "walkman707" => "" }
  spec.ios.deployment_target = '13.0'
  spec.source           = { :git => "https://github.com/Kuikly-contrib/KuiklyLottieView.git", :tag => "#{spec.version}" }
  spec.dependency 'OpenKuiklyIOSRender'
  spec.dependency 'lottie-ios'
  spec.requires_arc     = true
  spec.swift_versions = ['5.0']
  spec.source_files = 'kLottieViewIOS/Classes/**/*'
  spec.static_framework = true
  spec.libraries    = "c++"
end