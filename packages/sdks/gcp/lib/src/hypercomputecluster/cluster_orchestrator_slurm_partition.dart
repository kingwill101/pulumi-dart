// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterOrchestratorSlurmPartition({
  /// ID of the partition, which is how users will identify it. Must conform to
  /// [RFC-1034](https://datatracker.ietf.org/doc/html/rfc1034) (lower-case,
  /// alphanumeric, and at most 63 characters).
  required final pulumi.Input<String> id,

  /// IDs of the nodesets that make up this partition. Values must match
  /// SlurmNodeSet.id.
  required final pulumi.Input<List<String>> nodeSetIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'nodeSetIds': nodeSetIds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      nodeSetIds: pulumi.decodeInput(
        map['nodeSetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
