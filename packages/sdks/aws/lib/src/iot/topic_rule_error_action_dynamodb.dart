// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TopicRuleErrorActionDynamodb({
  /// The hash key name.
  required final pulumi.Input<String> hashKeyField,

  /// The hash key type. Valid values are "STRING" or "NUMBER".
  final pulumi.Input<String?>? hashKeyType,

  /// The hash key value.
  required final pulumi.Input<String> hashKeyValue,

  /// The operation. Valid values are "INSERT", "UPDATE", or "DELETE".
  final pulumi.Input<String?>? operation,

  /// The action payload.
  final pulumi.Input<String?>? payloadField,

  /// The range key name.
  final pulumi.Input<String?>? rangeKeyField,

  /// The range key type. Valid values are "STRING" or "NUMBER".
  final pulumi.Input<String?>? rangeKeyType,

  /// The range key value.
  final pulumi.Input<String?>? rangeKeyValue,

  /// The ARN of the IAM role that grants access to the DynamoDB table.
  required final pulumi.Input<String> roleArn,

  /// The name of the DynamoDB table.
  required final pulumi.Input<String> tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hashKeyField': hashKeyField,
      'hashKeyType': ?hashKeyType,
      'hashKeyValue': hashKeyValue,
      'operation': ?operation,
      'payloadField': ?payloadField,
      'rangeKeyField': ?rangeKeyField,
      'rangeKeyType': ?rangeKeyType,
      'rangeKeyValue': ?rangeKeyValue,
      'roleArn': roleArn,
      'tableName': tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hashKeyField: pulumi.decodeInput(
        map['hashKeyField'],
        pulumi.decodeString,
      ),
      hashKeyType: pulumi.decodeOptionalInput(
        map['hashKeyType'],
        pulumi.decodeString,
      ),
      hashKeyValue: pulumi.decodeInput(
        map['hashKeyValue'],
        pulumi.decodeString,
      ),
      operation: pulumi.decodeOptionalInput(
        map['operation'],
        pulumi.decodeString,
      ),
      payloadField: pulumi.decodeOptionalInput(
        map['payloadField'],
        pulumi.decodeString,
      ),
      rangeKeyField: pulumi.decodeOptionalInput(
        map['rangeKeyField'],
        pulumi.decodeString,
      ),
      rangeKeyType: pulumi.decodeOptionalInput(
        map['rangeKeyType'],
        pulumi.decodeString,
      ),
      rangeKeyValue: pulumi.decodeOptionalInput(
        map['rangeKeyValue'],
        pulumi.decodeString,
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
    );
  }
}
