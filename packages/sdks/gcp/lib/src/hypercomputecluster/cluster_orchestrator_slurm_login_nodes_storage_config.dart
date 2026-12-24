// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterOrchestratorSlurmLoginNodesStorageConfig({
  /// ID of the storage resource to mount, which must match a key in the
  /// cluster's storage_resources.
  required final pulumi.Input<String> id,

  /// A directory inside the VM instance's file system where the storage resource
  /// should be mounted (e.g., `/mnt/share`).
  required final pulumi.Input<String> localMount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'localMount': localMount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      localMount: pulumi.decodeInput(map['localMount'], pulumi.decodeString),
    );
  }
}
