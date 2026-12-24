// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LiteTopicRetentionConfig({
  /// The provisioned storage, in bytes, per partition. If the number of bytes stored
  /// in any of the topic's partitions grows beyond this value, older messages will be
  /// dropped to make room for newer ones, regardless of the value of period.
  required final pulumi.Input<String> perPartitionBytes,

  /// How long a published message is retained. If unset, messages will be retained as
  /// long as the bytes retained for each partition is below perPartitionBytes. A
  /// duration in seconds with up to nine fractional digits, terminated by 's'.
  /// Example: "3.5s".
  final pulumi.Input<String?>? period,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'perPartitionBytes': perPartitionBytes,
      'period': ?period,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      perPartitionBytes: pulumi.decodeInput(
        map['perPartitionBytes'],
        pulumi.decodeString,
      ),
      period: pulumi.decodeOptionalInput(map['period'], pulumi.decodeString),
    );
  }
}
