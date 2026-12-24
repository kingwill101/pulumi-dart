// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Spark History Server configuration for the workload.
class const SparkHistoryServerConfigResponse({
  /// Optional. Resource name of an existing Dataproc Cluster to act as a Spark History Server for the workload.Example: projects/[project_id]/regions/[region]/clusters/[cluster_name]
  required final pulumi.Input<String> dataprocCluster,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dataprocCluster': dataprocCluster};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataprocCluster: pulumi.decodeInput(
        map['dataprocCluster'],
        pulumi.decodeString,
      ),
    );
  }
}
