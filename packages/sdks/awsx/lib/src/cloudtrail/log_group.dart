// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the log group configuration for the CloudWatch Log Group to send logs to.
class const LogGroup({
  /// The ARN of the KMS Key to use when encrypting log data.
  final pulumi.Input<String?>? kmsKeyId,

  /// Creates a unique name beginning with the specified prefix
  final pulumi.Input<String?>? namePrefix,

  /// Specifies the number of days you want to retain log events in the specified log group. Possible values are: 1, 3, 5, 7, 14, 30, 60, 90, 120, 150, 180, 365, 400, 545, 731, 1827, 3653, and 0. If you select 0, the events in the log group are always retained and never expire.
  final pulumi.Input<int?>? retentionInDays,

  /// A map of tags to assign to the resource. If configured with provider defaultTags present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeyId': ?kmsKeyId,
      'namePrefix': ?namePrefix,
      'retentionInDays': ?retentionInDays,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
      ),
      retentionInDays: pulumi.decodeOptionalInput(
        map['retentionInDays'],
        pulumi.decodeInt,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
