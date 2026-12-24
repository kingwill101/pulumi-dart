// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurestackhci_get_deployment_setting_args_doc}
/// Arguments for getDeploymentSetting.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_get_deployment_setting_args_doc}
class const GetDeploymentSettingArgs({
  /// The name of the cluster.
  required final pulumi.Input<String> clusterName,

  /// Name of Deployment Setting
  required final pulumi.Input<String> deploymentSettingsName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'deploymentSettingsName': deploymentSettingsName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      deploymentSettingsName: pulumi.decodeInput(
        map['deploymentSettingsName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
