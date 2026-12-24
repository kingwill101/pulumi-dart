// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'r2_bucket_lock_rule.dart';

/// Input properties used for looking up and filtering R2BucketLock resources.
class const R2BucketLockState({
  /// Cloudflare account ID that owns the R2 resource.
  final pulumi.Input<String?>? accountId,

  /// Name of the bucket.
  final pulumi.Input<String?>? bucketName,

  /// Jurisdiction of the bucket
  final pulumi.Input<String?>? jurisdiction,
  final pulumi.Input<List<R2BucketLockRule>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'bucketName': ?bucketName,
      'jurisdiction': ?jurisdiction,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<R2BucketLockRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<R2BucketLockRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      bucketName: pulumi.decodeOptionalInput(
        map['bucketName'],
        pulumi.decodeString,
      ),
      jurisdiction: pulumi.decodeOptionalInput(
        map['jurisdiction'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, R2BucketLockRule.fromMap),
      ),
    );
  }
}
