// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_monitor_get_health_model_args_doc}
/// Arguments for getHealthModel.
/// {@endtemplate}
/// {@macro pulumi_monitor_get_health_model_args_doc}
class const GetHealthModelArgs({
  /// The name of the Azure Monitor Workspace. The name is case insensitive
  required final pulumi.Input<String> azureMonitorWorkspaceName,

  /// Name of health model resource
  required final pulumi.Input<String> healthModelName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureMonitorWorkspaceName': azureMonitorWorkspaceName,
      'healthModelName': healthModelName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureMonitorWorkspaceName: pulumi.decodeInput(
        map['azureMonitorWorkspaceName'],
        pulumi.decodeString,
      ),
      healthModelName: pulumi.decodeInput(
        map['healthModelName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
