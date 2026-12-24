// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_replication_rule.dart';

/// Input properties used for looking up and filtering TableReplication resources.
class const TableReplicationState({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN referencing the IAM role assumed by S3 when replicating tables.
  final pulumi.Input<String?>? role,

  /// Replication rules. See Rule below for more details.
  final pulumi.Input<TableReplicationRule?>? rule,

  /// ARN referencing the Table that owns this replication configuration.
  final pulumi.Input<String?>? tableArn,

  /// Identifier for the current version of the replication configuration.
  final pulumi.Input<String?>? versionToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'role': ?role,
      'rule':
          ?pulumi.Input.mapOptionalInputValue<
            TableReplicationRule,
            Map<String, dynamic>
          >(rule, (value) => value.toMap()),
      'tableArn': ?tableArn,
      'versionToken': ?versionToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
      rule: pulumi.decodeOptionalObjectInput(
        map['rule'],
        TableReplicationRule.fromMap,
      ),
      tableArn: pulumi.decodeOptionalInput(
        map['tableArn'],
        pulumi.decodeString,
      ),
      versionToken: pulumi.decodeOptionalInput(
        map['versionToken'],
        pulumi.decodeString,
      ),
    );
  }
}
