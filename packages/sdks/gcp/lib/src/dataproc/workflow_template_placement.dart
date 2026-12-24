// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workflow_template_placement_cluster_selector.dart';
import 'workflow_template_placement_managed_cluster.dart';

class const WorkflowTemplatePlacement({
  /// A selector that chooses target cluster for jobs based on metadata. The selector is evaluated at the time each job is submitted. Structure is documented below.
  final pulumi.Input<WorkflowTemplatePlacementClusterSelector?>?
  clusterSelector,

  /// A cluster that is managed by the workflow. Structure is documented below.
  final pulumi.Input<WorkflowTemplatePlacementManagedCluster?>? managedCluster,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterSelector':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowTemplatePlacementClusterSelector,
            Map<String, dynamic>
          >(clusterSelector, (value) => value.toMap()),
      'managedCluster':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowTemplatePlacementManagedCluster,
            Map<String, dynamic>
          >(managedCluster, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterSelector: pulumi.decodeOptionalObjectInput(
        map['clusterSelector'],
        WorkflowTemplatePlacementClusterSelector.fromMap,
      ),
      managedCluster: pulumi.decodeOptionalObjectInput(
        map['managedCluster'],
        WorkflowTemplatePlacementManagedCluster.fromMap,
      ),
    );
  }
}
