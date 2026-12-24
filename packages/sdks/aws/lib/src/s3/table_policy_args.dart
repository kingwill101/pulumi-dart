// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_s3_tables_table_policy_table_policy_args_doc}
/// The set of arguments for TablePolicy.
/// {@endtemplate}
/// {@macro pulumi_s3_tables_table_policy_table_policy_args_doc}
class const TablePolicyArgs({
  /// Name of the table. Must be between 1 and 255 characters in length. Can consist of lowercase letters, numbers, and underscores, and must begin and end with a lowercase letter or number.
  final pulumi.Input<String?>? name,

  /// Name of the namespace for this table. Must be between 1 and 255 characters in length. Can consist of lowercase letters, numbers, and underscores, and must begin and end with a lowercase letter or number.
  required final pulumi.Input<String> namespace,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Amazon Web Services resource-based policy document in JSON format.
  required final pulumi.Input<String> resourcePolicy,

  /// ARN referencing the Table Bucket that contains this Namespace.
  required final pulumi.Input<String> tableBucketArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'namespace': namespace,
      'region': ?region,
      'resourcePolicy': resourcePolicy,
      'tableBucketArn': tableBucketArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeInput(map['namespace'], pulumi.decodeString),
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
