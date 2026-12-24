// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getExtensionMonitoringStatus.
class const GetExtensionMonitoringStatusResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The status of the monitor on the HDInsight cluster.
  final bool? clusterMonitoringEnabled,

  /// The workspace ID of the monitor on the HDInsight cluster.
  final String? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'clusterMonitoringEnabled': ?clusterMonitoringEnabled,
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
      workspaceId: pulumi.decodeOptional(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
