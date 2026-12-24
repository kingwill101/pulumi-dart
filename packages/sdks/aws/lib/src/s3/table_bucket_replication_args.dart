// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_bucket_replication_rule.dart';

/// {@template pulumi_s3_tables_table_bucket_replication_table_bucket_replication_args_doc}
/// The set of arguments for TableBucketReplication.
/// {@endtemplate}
/// {@macro pulumi_s3_tables_table_bucket_replication_table_bucket_replication_args_doc}
class const TableBucketReplicationArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN referencing the IAM role assumed by S3 when replicating tables in this bucket.
  required final pulumi.Input<String> role,

  /// Replication rules. See Rule below for more details.
  final pulumi.Input<TableBucketReplicationRule?>? rule,

  /// ARN referencing the Table Bucket that owns this replication configuration.
  required final pulumi.Input<String> tableBucketArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'role': role,
      'rule':
          ?pulumi.Input.mapOptionalInputValue<
            TableBucketReplicationRule,
            Map<String, dynamic>
          >(rule, (value) => value.toMap()),
      'tableBucketArn': tableBucketArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
      rule: pulumi.decodeOptionalObjectInput(
        map['rule'],
        TableBucketReplicationRule.fromMap,
      ),
      tableBucketArn: pulumi.decodeInput(
        map['tableBucketArn'],
        pulumi.decodeString,
      ),
    );
  }
}
