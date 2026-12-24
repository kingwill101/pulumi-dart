// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurestackhci_get_arc_setting_args_doc}
/// Arguments for getArcSetting.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_get_arc_setting_args_doc}
class const GetArcSettingArgs({
  /// The name of the proxy resource holding details of HCI ArcSetting information.
  required final pulumi.Input<String> arcSettingName,

  /// The name of the cluster.
  required final pulumi.Input<String> clusterName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arcSettingName': arcSettingName,
      'clusterName': clusterName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arcSettingName: pulumi.decodeInput(
        map['arcSettingName'],
        pulumi.decodeString,
      ),
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
