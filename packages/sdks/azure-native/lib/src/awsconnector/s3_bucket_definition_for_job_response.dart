// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of S3BucketDefinitionForJob
class const S3BucketDefinitionForJobResponse({
  /// &lt;p&gt;The unique identifier for the Amazon Web Services account that owns the buckets.&lt;/p&gt;
  final pulumi.Input<String?>? accountId,

  /// &lt;p&gt;An array that lists the names of the buckets.&lt;/p&gt;
  final pulumi.Input<List<String>?>? buckets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': ?accountId, 'buckets': ?buckets};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      buckets: pulumi.decodeOptionalInput(
        map['buckets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
