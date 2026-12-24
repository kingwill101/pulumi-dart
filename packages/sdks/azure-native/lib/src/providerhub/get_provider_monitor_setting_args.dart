// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_providerhub_get_provider_monitor_setting_args_doc}
/// Arguments for getProviderMonitorSetting.
/// {@endtemplate}
/// {@macro pulumi_providerhub_get_provider_monitor_setting_args_doc}
class const GetProviderMonitorSettingArgs({
  /// The name of the provider monitor setting.
  required final pulumi.Input<String> providerMonitorSettingName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'providerMonitorSettingName': providerMonitorSettingName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      providerMonitorSettingName: pulumi.decodeInput(
        map['providerMonitorSettingName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
