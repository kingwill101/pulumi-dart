// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dashboard_get_integration_fabric_args_doc}
/// Arguments for getIntegrationFabric.
/// {@endtemplate}
/// {@macro pulumi_dashboard_get_integration_fabric_args_doc}
class const GetIntegrationFabricArgs({
  /// The integration fabric name of Azure Managed Grafana.
  required final pulumi.Input<String> integrationFabricName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The workspace name of Azure Managed Grafana.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'integrationFabricName': integrationFabricName,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      integrationFabricName: pulumi.decodeInput(
        map['integrationFabricName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
