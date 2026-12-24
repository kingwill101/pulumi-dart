// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_databoxedge_get_monitoring_config_args_doc}
/// Arguments for getMonitoringConfig.
/// {@endtemplate}
/// {@macro pulumi_databoxedge_get_monitoring_config_args_doc}
class const GetMonitoringConfigArgs({
  /// The device name.
  required final pulumi.Input<String> deviceName,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The role name.
  required final pulumi.Input<String> roleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceName': deviceName,
      'resourceGroupName': resourceGroupName,
      'roleName': roleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      roleName: pulumi.decodeInput(map['roleName'], pulumi.decodeString),
    );
  }
}
