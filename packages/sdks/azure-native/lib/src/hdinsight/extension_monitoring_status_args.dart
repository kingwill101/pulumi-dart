// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_hdinsight_extension_monitoring_status_args_doc}
/// The set of arguments for ExtensionMonitoringStatus.
/// {@endtemplate}
/// {@macro pulumi_hdinsight_extension_monitoring_status_args_doc}
class const ExtensionMonitoringStatusArgs({
  /// The name of the cluster.
  required final pulumi.Input<String> clusterName,

  /// The cluster monitor workspace key.
  final pulumi.Input<String?>? primaryKey,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The cluster monitor workspace ID.
  final pulumi.Input<String?>? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'primaryKey': ?primaryKey,
      'resourceGroupName': resourceGroupName,
      'workspaceId': ?workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      primaryKey: pulumi.decodeOptionalInput(
        map['primaryKey'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceId: pulumi.decodeOptionalInput(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
