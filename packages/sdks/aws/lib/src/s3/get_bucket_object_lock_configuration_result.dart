// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_bucket_object_lock_configuration_rule.dart';

/// Result data returned by getBucketObjectLockConfiguration.
class const GetBucketObjectLockConfigurationResult({
  final String? bucket,
  final String? expectedBucketOwner,

  /// Whether this bucket has an Object Lock configuration enabled.
  final String? objectLockEnabled,
  final String? region,

  /// Object lock rule for the specified object. See Rule below.
  final List<GetBucketObjectLockConfigurationRule>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': ?bucket,
      'expectedBucketOwner': ?expectedBucketOwner,
      'objectLockEnabled': ?objectLockEnabled,
      'region': ?region,
      'rules': ?switch (rules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBucketObjectLockConfigurationRule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeOptional(map['bucket'], pulumi.decodeString),
      expectedBucketOwner: pulumi.decodeOptional(
        map['expectedBucketOwner'],
        pulumi.decodeString,
      ),
      objectLockEnabled: pulumi.decodeOptional(
        map['objectLockEnabled'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      rules: pulumi.decodeOptional(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBucketObjectLockConfigurationRule.fromMap,
        ),
      ),
    );
  }
}
