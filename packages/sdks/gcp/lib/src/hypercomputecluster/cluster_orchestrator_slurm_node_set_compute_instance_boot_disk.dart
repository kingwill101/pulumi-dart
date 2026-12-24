// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterOrchestratorSlurmNodeSetComputeInstanceBootDisk({
  /// Size of the disk in gigabytes. Must be at least 10GB.
  required final pulumi.Input<String> sizeGb,

  /// [Persistent disk
  /// type](https://cloud.google.com/compute/docs/disks#disk-types), in the
  /// format `projects/{project}/zones/{zone}/diskTypes/{disk_type}`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sizeGb': sizeGb, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sizeGb: pulumi.decodeInput(map['sizeGb'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
