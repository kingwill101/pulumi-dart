// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering TableBucketPolicy resources.
class const TableBucketPolicyState({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Amazon Web Services resource-based policy document in JSON format.
  final pulumi.Input<String?>? resourcePolicy,

  /// ARN referencing the Table Bucket that owns this policy.
  final pulumi.Input<String?>? tableBucketArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'resourcePolicy': ?resourcePolicy,
      'tableBucketArn': ?tableBucketArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourcePolicy: pulumi.decodeOptionalInput(
        map['resourcePolicy'],
        pulumi.decodeString,
      ),
      tableBucketArn: pulumi.decodeOptionalInput(
        map['tableBucketArn'],
        pulumi.decodeString,
      ),
    );
  }
}
