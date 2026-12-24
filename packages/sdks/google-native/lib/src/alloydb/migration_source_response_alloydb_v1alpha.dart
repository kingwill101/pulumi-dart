// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Subset of the source instance configuration that is available when reading the cluster resource.
class const MigrationSourceResponseAlloydbV1alpha({
  /// The host and port of the on-premises instance in host:port format
  required final pulumi.Input<String> hostPort,

  /// Place holder for the external source identifier(e.g DMS job name) that created the cluster.
  required final pulumi.Input<String> referenceId,

  /// Type of migration source.
  required final pulumi.Input<String> sourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostPort': hostPort,
      'referenceId': referenceId,
      'sourceType': sourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostPort: pulumi.decodeInput(map['hostPort'], pulumi.decodeString),
      referenceId: pulumi.decodeInput(map['referenceId'], pulumi.decodeString),
      sourceType: pulumi.decodeInput(map['sourceType'], pulumi.decodeString),
    );
  }
}
