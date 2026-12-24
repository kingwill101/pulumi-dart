// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Dataproc job config.
class const JobPlacementDataprocV1beta2({
  /// Optional. Cluster labels to identify a cluster where the job will be submitted.
  final pulumi.Input<Map<String, String>?>? clusterLabels,

  /// The name of the cluster where the job will be submitted.
  required final pulumi.Input<String> clusterName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterLabels': ?clusterLabels,
      'clusterName': clusterName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterLabels: pulumi.decodeOptionalInput(
        map['clusterLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
    );
  }
}
