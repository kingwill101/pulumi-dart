// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_selector_response.dart';
import 'managed_cluster_response.dart';

/// Specifies workflow execution target.Either managed_cluster or cluster_selector is required.
class const WorkflowTemplatePlacementResponse({
  /// Optional. A selector that chooses target cluster for jobs based on metadata.The selector is evaluated at the time each job is submitted.
  required final pulumi.Input<ClusterSelectorResponse> clusterSelector,

  /// A cluster that is managed by the workflow.
  required final pulumi.Input<ManagedClusterResponse> managedCluster,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterSelector':
          pulumi.Input.mapInputValue<
            ClusterSelectorResponse,
            Map<String, dynamic>
          >(clusterSelector, (value) => value.toMap()),
      'managedCluster':
          pulumi.Input.mapInputValue<
            ManagedClusterResponse,
            Map<String, dynamic>
          >(managedCluster, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterSelector: pulumi.decodeObjectInput(
        map['clusterSelector'],
        ClusterSelectorResponse.fromMap,
      ),
      managedCluster: pulumi.decodeObjectInput(
        map['managedCluster'],
        ManagedClusterResponse.fromMap,
      ),
    );
  }
}
