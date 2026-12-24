// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketLifecycleConfigurationV2RuleNoncurrentVersionTransition({
  /// Number of noncurrent versions Amazon S3 will retain. Must be a non-zero positive integer.
  final pulumi.Input<int?>? newerNoncurrentVersions,

  /// Number of days an object is noncurrent before Amazon S3 can perform the associated action.
  required final pulumi.Input<int> noncurrentDays,

  /// Class of storage used to store the object. Valid Values: `GLACIER`, `STANDARD_IA`, `ONEZONE_IA`, `INTELLIGENT_TIERING`, `DEEP_ARCHIVE`, `GLACIER_IR`.
  required final pulumi.Input<String> storageClass,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'newerNoncurrentVersions': ?newerNoncurrentVersions,
      'noncurrentDays': noncurrentDays,
      'storageClass': storageClass,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      newerNoncurrentVersions: pulumi.decodeOptionalInput(
        map['newerNoncurrentVersions'],
        pulumi.decodeInt,
      ),
      noncurrentDays: pulumi.decodeInput(
        map['noncurrentDays'],
        pulumi.decodeInt,
      ),
      storageClass: pulumi.decodeInput(
        map['storageClass'],
        pulumi.decodeString,
      ),
    );
  }
}
