// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_bucket_replication_rule.dart';

/// Input properties used for looking up and filtering TableBucketReplication resources.
class const TableBucketReplicationState({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN referencing the IAM role assumed by S3 when replicating tables in this bucket.
  final pulumi.Input<String?>? role,

  /// Replication rules. See Rule below for more details.
  final pulumi.Input<TableBucketReplicationRule?>? rule,

  /// ARN referencing the Table Bucket that owns this replication configuration.
  final pulumi.Input<String?>? tableBucketArn,

  /// Version token of the replication configuration.
  final pulumi.Input<String?>? versionToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'role': ?role,
      'rule':
          ?pulumi.Input.mapOptionalInputValue<
            TableBucketReplicationRule,
            Map<String, dynamic>
          >(rule, (value) => value.toMap()),
      'tableBucketArn': ?tableBucketArn,
      'versionToken': ?versionToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
      rule: pulumi.decodeOptionalObjectInput(
        map['rule'],
        TableBucketReplicationRule.fromMap,
      ),
      tableBucketArn: pulumi.decodeOptionalInput(
        map['tableBucketArn'],
        pulumi.decodeString,
      ),
      versionToken: pulumi.decodeOptionalInput(
        map['versionToken'],
        pulumi.decodeString,
      ),
    );
  }
}
