#!/usr/bin/env ruby

require 'fileutils'

begin
  require 'xcodeproj'
rescue LoadError
  warn 'Missing gem: xcodeproj'
  warn 'Install it with: gem install --user-install xcodeproj -v 1.27.0'
  exit 1
end

ROOT = File.expand_path('..', __dir__)
APPLE_DIR = File.join(ROOT, 'apple')
PROJECT_PATH = File.join(APPLE_DIR, 'iAirTicket.xcodeproj')

FileUtils.rm_rf(PROJECT_PATH)

project = Xcodeproj::Project.new(PROJECT_PATH)
project.root_object.attributes['LastSwiftUpdateCheck'] = '1600'
project.root_object.attributes['LastUpgradeCheck'] = '1600'
project.root_object.compatibility_version = 'Xcode 16.0'

main_group = project.main_group
products_group = project.products_group

iphone_group = main_group.new_group('iPhone', 'iPhone')
watch_group = main_group.new_group('Watch', 'Watch')
mac_group = main_group.new_group('Mac', 'Mac')
shared_group = main_group.new_group('Shared', 'Shared')

shared_models_group = shared_group.new_group('Models', 'Models')
shared_design_group = shared_group.new_group('DesignSystem', 'DesignSystem')
shared_networking_group = shared_group.new_group('Networking', 'Networking')
shared_support_group = shared_group.new_group('Support', 'Support')
shared_view_models_group = shared_group.new_group('ViewModels', 'ViewModels')
shared_views_group = shared_group.new_group('Views', 'Views')
shared_resources_group = shared_group.new_group('Resources', 'Resources')

iphone_files = [
  iphone_group.new_file('iAirTicketiPhoneApp.swift'),
  iphone_group.new_file('RootTabView.swift')
]

watch_files = [
  watch_group.new_file('iAirTicketWatchApp.swift'),
  watch_group.new_file('WatchSummaryView.swift')
]

mac_files = [
  mac_group.new_file('iAirTicketMacApp.swift'),
  mac_group.new_file('MenuBarPanelView.swift')
]

shared_file_refs = {
  models: shared_models_group.new_file('AirTicketModels.swift'),
  theme: shared_design_group.new_file('AppTheme.swift'),
  api_client: shared_networking_group.new_file('APIClient.swift'),
  fixtures: shared_support_group.new_file('PreviewFixtures.swift'),
  home_vm: shared_view_models_group.new_file('HomeDashboardViewModel.swift'),
  home_view: shared_views_group.new_file('HomeDashboardView.swift'),
  price_trend: shared_views_group.new_file('PriceTrendCard.swift'),
  search_results: shared_views_group.new_file('SearchResultsSection.swift'),
  subscription_list: shared_views_group.new_file('SubscriptionListView.swift'),
  sync_status: shared_views_group.new_file('SyncStatusCard.swift'),
}

resource_files = [
  shared_resources_group.new_file('Assets.xcassets')
]

iphone_info = iphone_group.new_file('Info.plist')
watch_info = watch_group.new_file('Info.plist')
mac_info = mac_group.new_file('Info.plist')

iphone_target = project.new_target(:application, 'iAirTicketiPhone', :ios, '17.0', products_group, :swift)
watch_target = project.new_target(:watch2_app, 'iAirTicketWatch', :watchos, '10.0', products_group, :swift)
mac_target = project.new_target(:application, 'iAirTicketMac', :osx, '14.0', products_group, :swift)

def configure_common_target_settings(target, bundle_identifier, info_plist_path, extra = {})
  target.build_configurations.each do |config|
    settings = config.build_settings
    settings['PRODUCT_BUNDLE_IDENTIFIER'] = bundle_identifier
    settings['PRODUCT_NAME'] = '$(TARGET_NAME)'
    settings['INFOPLIST_FILE'] = info_plist_path
    settings['CODE_SIGN_STYLE'] = 'Automatic'
    settings['DEVELOPMENT_TEAM'] = ''
    settings['SWIFT_VERSION'] = '5.0'
    settings['CURRENT_PROJECT_VERSION'] = '1'
    settings['MARKETING_VERSION'] = '1.0'
    settings['GENERATE_INFOPLIST_FILE'] = 'NO'
    settings['DEVELOPMENT_ASSET_PATHS'] = 'Shared/Resources'
    settings['ASSETCATALOG_COMPILER_GLOBAL_ACCENT_COLOR_NAME'] = 'AccentColor'
    settings['ENABLE_USER_SCRIPT_SANDBOXING'] = 'YES'
    settings['CLANG_WARN_QUOTED_INCLUDE_IN_FRAMEWORK_HEADER'] = 'YES'
    settings['SWIFT_EMIT_LOC_STRINGS'] = 'YES'
    extra.each do |key, value|
      settings[key] = value
    end
  end
end

configure_common_target_settings(
  iphone_target,
  'com.iairticket.iphone',
  'iPhone/Info.plist',
  {
    'SDKROOT' => 'iphoneos',
    'TARGETED_DEVICE_FAMILY' => '1,2',
    'SUPPORTED_PLATFORMS' => 'iphoneos iphonesimulator',
    'LD_RUNPATH_SEARCH_PATHS' => '$(inherited) @executable_path/Frameworks',
    'PRODUCT_MODULE_NAME' => 'iAirTicketiPhone',
  }
)

configure_common_target_settings(
  watch_target,
  'com.iairticket.watch',
  'Watch/Info.plist',
  {
    'SDKROOT' => 'watchos',
    'TARGETED_DEVICE_FAMILY' => '4',
    'SUPPORTED_PLATFORMS' => 'watchos watchsimulator',
    'LD_RUNPATH_SEARCH_PATHS' => '$(inherited) @executable_path/Frameworks',
    'PRODUCT_MODULE_NAME' => 'iAirTicketWatch',
    'SKIP_INSTALL' => 'NO',
  }
)

configure_common_target_settings(
  mac_target,
  'com.iairticket.mac',
  'Mac/Info.plist',
  {
    'SDKROOT' => 'macosx',
    'SUPPORTED_PLATFORMS' => 'macosx',
    'LD_RUNPATH_SEARCH_PATHS' => '$(inherited) @executable_path/../Frameworks',
    'PRODUCT_MODULE_NAME' => 'iAirTicketMac',
  }
)

iphone_sources = iphone_files + shared_file_refs.values
watch_sources = watch_files + [
  shared_file_refs[:models],
  shared_file_refs[:fixtures],
]
mac_sources = mac_files + [
  shared_file_refs[:models],
  shared_file_refs[:theme],
  shared_file_refs[:fixtures],
]

[
  [iphone_target, iphone_sources],
  [watch_target, watch_sources],
  [mac_target, mac_sources],
].each do |target, files|
  files.each do |file_ref|
    target.source_build_phase.add_file_reference(file_ref, true)
  end

  resource_files.each do |file_ref|
    target.resources_build_phase.add_file_reference(file_ref, true)
  end
end

project.files.each do |file|
  next unless file.path&.end_with?('Info.plist')
  file.include_in_index = '0'
end

[
  [iphone_target, iphone_info],
  [watch_target, watch_info],
  [mac_target, mac_info],
].each do |target, info_ref|
  next unless info_ref
  target.frameworks_build_phase.remove_file_reference(info_ref) if target.frameworks_build_phase.files_references.include?(info_ref)
end

def write_scheme(project_path, target)
  scheme = Xcodeproj::XCScheme.new
  scheme.add_build_target(target)
  scheme.set_launch_target(target)
  scheme.save_as(project_path, target.name, true)
end

write_scheme(PROJECT_PATH, iphone_target)
write_scheme(PROJECT_PATH, watch_target)
write_scheme(PROJECT_PATH, mac_target)

project.sort
project.save

puts "Generated #{PROJECT_PATH}"
