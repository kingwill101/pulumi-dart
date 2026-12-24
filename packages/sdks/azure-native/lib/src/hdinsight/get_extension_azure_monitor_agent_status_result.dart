// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_monitor_selected_configurations_response.dart';

/// Result data returned by getExtensionAzureMonitorAgentStatus.
class const GetExtensionAzureMonitorAgentStatusResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The status of the monitor on the HDInsight cluster.
  final bool? clusterMonitoringEnabled,

  /// The selected configurations.
  final AzureMonitorSelectedConfigurationsResponse? selectedConfigurations,

  /// The workspace ID of the monitor on the HDInsight cluster.
  final String? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'clusterMonitoringEnabled': ?clusterMonitoringEnabled,
      'selectedConfigurations': ?selectedConfigurations?.toMap(),
      'workspaceId': ?workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      clusterMonitoringEnabled: pulumi.decodeOptional(
        map['clusterMonitoringEnabled'],
        pulumi.decodeBool,
      ),
      selectedConfigurations: pulumi.decodeNullableObject(
        map['selectedConfigurations'],
        AzureMonitorSelectedConfigurationsResponse.fromMap,
      ),
      workspaceId: pulumi.decodeOptional(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
