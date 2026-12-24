// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketLifecycleConfigurationV2RuleNoncurrentVersionExpiration({
  /// Number of noncurrent versions Amazon S3 will retain. Must be a non-zero positive integer.
  final pulumi.Input<int?>? newerNoncurrentVersions,

  /// Number of days an object is noncurrent before Amazon S3 can perform the associated action. Must be a positive integer.
  required final pulumi.Input<int> noncurrentDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'newerNoncurrentVersions': ?newerNoncurrentVersions,
      'noncurrentDays': noncurrentDays,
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
    );
  }
}
