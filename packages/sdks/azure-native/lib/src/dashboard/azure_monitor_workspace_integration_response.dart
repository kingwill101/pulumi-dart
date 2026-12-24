// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Integrations for Azure Monitor Workspace.
class const AzureMonitorWorkspaceIntegrationResponse({
  /// The resource Id of the connected Azure Monitor Workspace.
  final pulumi.Input<String?>? azureMonitorWorkspaceResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureMonitorWorkspaceResourceId': ?azureMonitorWorkspaceResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureMonitorWorkspaceResourceId: pulumi.decodeOptionalInput(
        map['azureMonitorWorkspaceResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
