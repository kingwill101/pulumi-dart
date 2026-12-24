// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A selector that chooses target cluster for jobs based on metadata.
class const ClusterSelectorResponseDataprocV1beta2({
  /// The cluster labels. Cluster must have all labels to match.
  required final pulumi.Input<Map<String, String>> clusterLabels,

  /// Optional. The zone where workflow process executes. This parameter does not affect the selection of the cluster.If unspecified, the zone of the first cluster matching the selector is used.
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'clusterLabels': clusterLabels, 'zone': zone};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterLabels: pulumi.decodeInput(
        map['clusterLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
