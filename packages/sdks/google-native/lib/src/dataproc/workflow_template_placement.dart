// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_selector.dart';
import 'managed_cluster.dart';

/// Specifies workflow execution target.Either managed_cluster or cluster_selector is required.
class const WorkflowTemplatePlacement({
  /// Optional. A selector that chooses target cluster for jobs based on metadata.The selector is evaluated at the time each job is submitted.
  final pulumi.Input<ClusterSelector?>? clusterSelector,

  /// A cluster that is managed by the workflow.
  final pulumi.Input<ManagedCluster?>? managedCluster,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterSelector':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterSelector,
            Map<String, dynamic>
          >(clusterSelector, (value) => value.toMap()),
      'managedCluster':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedCluster,
            Map<String, dynamic>
          >(managedCluster, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterSelector: pulumi.decodeOptionalObjectInput(
        map['clusterSelector'],
        ClusterSelector.fromMap,
      ),
      managedCluster: pulumi.decodeOptionalObjectInput(
        map['managedCluster'],
        ManagedCluster.fromMap,
      ),
    );
  }
}
