// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_monitor_get_autoscale_setting_args_doc}
/// Arguments for getAutoscaleSetting.
/// {@endtemplate}
/// {@macro pulumi_monitor_get_autoscale_setting_args_doc}
class const GetAutoscaleSettingArgs({
  /// The autoscale setting name.
  required final pulumi.Input<String> autoscaleSettingName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscaleSettingName': autoscaleSettingName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscaleSettingName: pulumi.decodeInput(
        map['autoscaleSettingName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
