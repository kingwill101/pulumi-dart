// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_cors_configuration_cors_rule.dart';

/// {@template pulumi_s3_bucket_cors_configuration_bucket_cors_configuration_args_doc}
/// The set of arguments for BucketCorsConfiguration.
/// {@endtemplate}
/// {@macro pulumi_s3_bucket_cors_configuration_bucket_cors_configuration_args_doc}
class const BucketCorsConfigurationArgs({
  /// Name of the bucket.
  required final pulumi.Input<String> bucket,

  /// Set of origins and methods (cross-origin access that you want to allow). See below. You can configure up to 100 rules.
  required final pulumi.Input<List<BucketCorsConfigurationCorsRule>> corsRules,

  /// Account ID of the expected bucket owner.
  final pulumi.Input<String?>? expectedBucketOwner,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'corsRules':
          pulumi.Input.mapInputValue<
            List<BucketCorsConfigurationCorsRule>,
            List<Map<String, dynamic>>
          >(
            corsRules,
            (value) =>
                pulumi.Input.encodeList<
                  BucketCorsConfigurationCorsRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'expectedBucketOwner': ?expectedBucketOwner,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      corsRules: pulumi.decodeInput(
        map['corsRules'],
        (value) => pulumi.decodeObjectList(
          value,
          BucketCorsConfigurationCorsRule.fromMap,
        ),
      ),
      expectedBucketOwner: pulumi.decodeOptionalInput(
        map['expectedBucketOwner'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
