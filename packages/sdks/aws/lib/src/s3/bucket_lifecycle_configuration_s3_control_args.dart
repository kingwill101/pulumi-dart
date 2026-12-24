// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_lifecycle_configuration_rule_s3_control.dart';

/// {@template pulumi_s3_control_bucket_lifecycle_configuration_bucket_lifecycle_configuration_s3_control_args_doc}
/// The set of arguments for BucketLifecycleConfiguration.
/// {@endtemplate}
/// {@macro pulumi_s3_control_bucket_lifecycle_configuration_bucket_lifecycle_configuration_s3_control_args_doc}
class const BucketLifecycleConfigurationS3ControlArgs({
  /// ARN of the bucket.
  required final pulumi.Input<String> bucket,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block(s) containing lifecycle rules for the bucket. See `rule` below.
  required final pulumi.Input<List<BucketLifecycleConfigurationRuleS3Control>>
  rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'region': ?region,
      'rules':
          pulumi.Input.mapInputValue<
            List<BucketLifecycleConfigurationRuleS3Control>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  BucketLifecycleConfigurationRuleS3Control,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          BucketLifecycleConfigurationRuleS3Control.fromMap,
        ),
      ),
    );
  }
}
