// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TopicRuleErrorActionDynamodbv2PutItem({
  /// The name of the DynamoDB table.
  required final pulumi.Input<String> tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tableName': tableName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
    );
  }
}
