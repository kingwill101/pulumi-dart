// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterMigrationSource({
  /// The host and port of the on-premises instance in host:port format
  final pulumi.Input<String?>? hostPort,

  /// Place holder for the external source identifier(e.g DMS job name) that created the cluster.
  final pulumi.Input<String?>? referenceId,

  /// Type of migration source.
  final pulumi.Input<String?>? sourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostPort': ?hostPort,
      'referenceId': ?referenceId,
      'sourceType': ?sourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostPort: pulumi.decodeOptionalInput(
        map['hostPort'],
        pulumi.decodeString,
      ),
      referenceId: pulumi.decodeOptionalInput(
        map['referenceId'],
        pulumi.decodeString,
      ),
      sourceType: pulumi.decodeOptionalInput(
        map['sourceType'],
        pulumi.decodeString,
      ),
    );
  }
}
