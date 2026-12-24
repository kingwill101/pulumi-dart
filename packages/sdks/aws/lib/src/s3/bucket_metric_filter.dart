// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketMetricFilter({
  /// S3 Access Point ARN for filtering (singular).
  final pulumi.Input<String?>? accessPoint,

  /// Object prefix for filtering (singular).
  final pulumi.Input<String?>? prefix,

  /// Object tags for filtering (up to 10). Unsupported for S3 directory buckets.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPoint': ?accessPoint,
      'prefix': ?prefix,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPoint: pulumi.decodeOptionalInput(
        map['accessPoint'],
        pulumi.decodeString,
      ),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
