// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_replication_config_rule.dart';

/// {@template pulumi_s3_bucket_replication_config_bucket_replication_config_args_doc}
/// The set of arguments for BucketReplicationConfig.
/// {@endtemplate}
/// {@macro pulumi_s3_bucket_replication_config_bucket_replication_config_args_doc}
class const BucketReplicationConfigArgs({
  /// Name of the source S3 bucket you want Amazon S3 to monitor.
  required final pulumi.Input<String> bucket,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the IAM role for Amazon S3 to assume when replicating the objects.
  required final pulumi.Input<String> role,

  /// List of configuration blocks describing the rules managing the replication. See below.
  required final pulumi.Input<List<BucketReplicationConfigRule>> rules,

  /// Token to allow replication to be enabled on an Object Lock-enabled bucket. You must contact AWS support for the bucket's "Object Lock token". For more details, see [Using S3 Object Lock with replication](https://docs.aws.amazon.com/AmazonS3/latest/userguide/object-lock-managing.html#object-lock-managing-replication).
  final pulumi.Input<String?>? token,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'region': ?region,
      'role': role,
      'rules':
          pulumi.Input.mapInputValue<
            List<BucketReplicationConfigRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  BucketReplicationConfigRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'token': ?token,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, BucketReplicationConfigRule.fromMap),
      ),
      token: pulumi.decodeOptionalInput(map['token'], pulumi.decodeString),
    );
  }
}
