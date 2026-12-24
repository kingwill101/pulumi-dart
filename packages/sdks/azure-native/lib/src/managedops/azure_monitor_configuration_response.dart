// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for the Azure Monitor Insights service.
class const AzureMonitorConfigurationResponse({
  /// Azure monitor workspace resource ID used by the service.
  required final pulumi.Input<String> azureMonitorWorkspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureMonitorWorkspaceId': azureMonitorWorkspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureMonitorWorkspaceId: pulumi.decodeInput(
        map['azureMonitorWorkspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
