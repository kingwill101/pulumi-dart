// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClassificationJobS3JobDefinitionBucketDefinition({
  /// Unique identifier for the AWS account that owns the buckets.
  required final pulumi.Input<String> accountId,

  /// Array that lists the names of the buckets.
  required final pulumi.Input<List<String>> buckets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': accountId, 'buckets': buckets};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      buckets: pulumi.decodeInput(
        map['buckets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
