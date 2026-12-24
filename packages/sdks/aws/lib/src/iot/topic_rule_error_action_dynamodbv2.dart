// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'topic_rule_error_action_dynamodbv2_put_item.dart';

class const TopicRuleErrorActionDynamodbv2({
  /// Configuration block with DynamoDB Table to which the message will be written. Nested arguments below.
  final pulumi.Input<TopicRuleErrorActionDynamodbv2PutItem?>? putItem,

  /// The ARN of the IAM role that grants access to the DynamoDB table.
  required final pulumi.Input<String> roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'putItem':
          ?pulumi.Input.mapOptionalInputValue<
            TopicRuleErrorActionDynamodbv2PutItem,
            Map<String, dynamic>
          >(putItem, (value) => value.toMap()),
      'roleArn': roleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      putItem: pulumi.decodeOptionalObjectInput(
        map['putItem'],
        TopicRuleErrorActionDynamodbv2PutItem.fromMap,
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
