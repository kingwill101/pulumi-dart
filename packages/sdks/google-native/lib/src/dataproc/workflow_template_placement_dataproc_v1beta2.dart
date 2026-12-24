// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_selector_dataproc_v1beta2.dart';
import 'managed_cluster_dataproc_v1beta2.dart';

/// Specifies workflow execution target.Either managed_cluster or cluster_selector is required.
class const WorkflowTemplatePlacementDataprocV1beta2({
  /// Optional. A selector that chooses target cluster for jobs based on metadata.The selector is evaluated at the time each job is submitted.
  final pulumi.Input<ClusterSelectorDataprocV1beta2?>? clusterSelector,

  /// Optional. A cluster that is managed by the workflow.
  final pulumi.Input<ManagedClusterDataprocV1beta2?>? managedCluster,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterSelector':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterSelectorDataprocV1beta2,
            Map<String, dynamic>
          >(clusterSelector, (value) => value.toMap()),
      'managedCluster':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterDataprocV1beta2,
            Map<String, dynamic>
          >(managedCluster, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterSelector: pulumi.decodeOptionalObjectInput(
        map['clusterSelector'],
        ClusterSelectorDataprocV1beta2.fromMap,
      ),
      managedCluster: pulumi.decodeOptionalObjectInput(
        map['managedCluster'],
        ManagedClusterDataprocV1beta2.fromMap,
      ),
    );
  }
}
