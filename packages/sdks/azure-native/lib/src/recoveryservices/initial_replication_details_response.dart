// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Initial replication details.
class const InitialReplicationDetailsResponse({
  /// The initial replication progress percentage.
  final pulumi.Input<String?>? initialReplicationProgressPercentage,

  /// Initial replication type.
  final pulumi.Input<String?>? initialReplicationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'initialReplicationProgressPercentage':
          ?initialReplicationProgressPercentage,
      'initialReplicationType': ?initialReplicationType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      initialReplicationProgressPercentage: pulumi.decodeOptionalInput(
        map['initialReplicationProgressPercentage'],
        pulumi.decodeString,
      ),
      initialReplicationType: pulumi.decodeOptionalInput(
        map['initialReplicationType'],
        pulumi.decodeString,
      ),
    );
  }
}
