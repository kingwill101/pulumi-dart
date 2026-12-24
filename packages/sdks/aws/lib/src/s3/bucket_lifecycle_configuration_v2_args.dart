// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_lifecycle_configuration_v2_rule.dart';
import 'bucket_lifecycle_configuration_v2_timeouts.dart';

/// {@template pulumi_s3_bucket_lifecycle_configuration_v2_bucket_lifecycle_configuration_v2_args_doc}
/// The set of arguments for BucketLifecycleConfigurationV2.
/// {@endtemplate}
/// {@macro pulumi_s3_bucket_lifecycle_configuration_v2_bucket_lifecycle_configuration_v2_args_doc}
class const BucketLifecycleConfigurationV2Args({
  /// Name of the source S3 bucket you want Amazon S3 to monitor.
  required final pulumi.Input<String> bucket,

  /// Account ID of the expected bucket owner. If the bucket is owned by a different account, the request will fail with an HTTP 403 (Access Denied) error.
  final pulumi.Input<String?>? expectedBucketOwner,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// List of configuration blocks describing the rules managing the replication. See below.
  final pulumi.Input<List<BucketLifecycleConfigurationV2Rule>?>? rules,
  final pulumi.Input<BucketLifecycleConfigurationV2Timeouts?>? timeouts,

  /// Default minimum object size behavior applied to the lifecycle configuration. Valid values: `all_storage_classes_128K` (default), `variesByStorageClass`. To customize the minimum object size for any transition you can add a `filter` that specifies a custom `objectSizeGreaterThan` or `objectSizeLessThan` value. Custom filters always take precedence over the default transition behavior.
  final pulumi.Input<String?>? transitionDefaultMinimumObjectSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'expectedBucketOwner': ?expectedBucketOwner,
      'region': ?region,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<BucketLifecycleConfigurationV2Rule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  BucketLifecycleConfigurationV2Rule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            BucketLifecycleConfigurationV2Timeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'transitionDefaultMinimumObjectSize': ?transitionDefaultMinimumObjectSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      expectedBucketOwner: pulumi.decodeOptionalInput(
        map['expectedBucketOwner'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          BucketLifecycleConfigurationV2Rule.fromMap,
        ),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        BucketLifecycleConfigurationV2Timeouts.fromMap,
      ),
      transitionDefaultMinimumObjectSize: pulumi.decodeOptionalInput(
        map['transitionDefaultMinimumObjectSize'],
        pulumi.decodeString,
      ),
    );
  }
}
