// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_providerhub_provider_monitor_setting_args_doc}
/// The set of arguments for ProviderMonitorSetting.
/// {@endtemplate}
/// {@macro pulumi_providerhub_provider_monitor_setting_args_doc}
class const ProviderMonitorSettingArgs({
  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the provider monitor setting.
  final pulumi.Input<String?>? providerMonitorSettingName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'providerMonitorSettingName': ?providerMonitorSettingName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      providerMonitorSettingName: pulumi.decodeOptionalInput(
        map['providerMonitorSettingName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
