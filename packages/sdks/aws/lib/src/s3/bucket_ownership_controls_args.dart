// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_ownership_controls_rule.dart';

/// {@template pulumi_s3_bucket_ownership_controls_bucket_ownership_controls_args_doc}
/// The set of arguments for BucketOwnershipControls.
/// {@endtemplate}
/// {@macro pulumi_s3_bucket_ownership_controls_bucket_ownership_controls_args_doc}
class const BucketOwnershipControlsArgs({
  /// Name of the bucket that you want to associate this access point with.
  required final pulumi.Input<String> bucket,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block(s) with Ownership Controls rules. Detailed below.
  required final pulumi.Input<BucketOwnershipControlsRule> rule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'region': ?region,
      'rule':
          pulumi.Input.mapInputValue<
            BucketOwnershipControlsRule,
            Map<String, dynamic>
          >(rule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      rule: pulumi.decodeObjectInput(
        map['rule'],
        BucketOwnershipControlsRule.fromMap,
      ),
    );
  }
}
