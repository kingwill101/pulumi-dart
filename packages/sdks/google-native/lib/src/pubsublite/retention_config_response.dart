// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The settings for a topic's message retention.
class const RetentionConfigResponse({
  /// The provisioned storage, in bytes, per partition. If the number of bytes stored in any of the topic's partitions grows beyond this value, older messages will be dropped to make room for newer ones, regardless of the value of `period`.
  required final pulumi.Input<String> perPartitionBytes,

  /// How long a published message is retained. If unset, messages will be retained as long as the bytes retained for each partition is below `per_partition_bytes`.
  required final pulumi.Input<String> period,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'perPartitionBytes': perPartitionBytes,
      'period': period,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      perPartitionBytes: pulumi.decodeInput(
        map['perPartitionBytes'],
        pulumi.decodeString,
      ),
      period: pulumi.decodeInput(map['period'], pulumi.decodeString),
    );
  }
}
