// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_s3_tables_table_bucket_policy_table_bucket_policy_args_doc}
/// The set of arguments for TableBucketPolicy.
/// {@endtemplate}
/// {@macro pulumi_s3_tables_table_bucket_policy_table_bucket_policy_args_doc}
class const TableBucketPolicyArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Amazon Web Services resource-based policy document in JSON format.
  required final pulumi.Input<String> resourcePolicy,

  /// ARN referencing the Table Bucket that owns this policy.
  required final pulumi.Input<String> tableBucketArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'resourcePolicy': resourcePolicy,
      'tableBucketArn': tableBucketArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourcePolicy: pulumi.decodeInput(
        map['resourcePolicy'],
        pulumi.decodeString,
      ),
      tableBucketArn: pulumi.decodeInput(
        map['tableBucketArn'],
        pulumi.decodeString,
      ),
    );
  }
}
