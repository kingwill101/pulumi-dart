// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// This is the regional replication status.
class const RegionalReplicationStatusResponse({
  /// The details of the replication status.
  required final pulumi.Input<String> details,

  /// It indicates progress of the replication job.
  required final pulumi.Input<int> progress,

  /// The region to which the gallery image version is being replicated to.
  required final pulumi.Input<String> region,

  /// This is the regional replication state.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'details': details,
      'progress': progress,
      'region': region,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      details: pulumi.decodeInput(map['details'], pulumi.decodeString),
      progress: pulumi.decodeInput(map['progress'], pulumi.decodeInt),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
