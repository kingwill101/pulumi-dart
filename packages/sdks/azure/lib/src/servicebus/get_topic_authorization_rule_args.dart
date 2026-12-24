// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicebus_get_topic_authorization_rule_get_topic_authorization_rule_args_doc}
/// Arguments for getTopicAuthorizationRule.
/// {@endtemplate}
/// {@macro pulumi_servicebus_get_topic_authorization_rule_get_topic_authorization_rule_args_doc}
class const GetTopicAuthorizationRuleArgs({
  /// The name of the ServiceBus Topic Authorization Rule resource.
  required final pulumi.Input<String> name,

  /// The name of the ServiceBus Namespace.
  final pulumi.Input<String?>? namespaceName,
  final pulumi.Input<String?>? queueName,

  /// The name of the resource group in which the ServiceBus Namespace exists.
  final pulumi.Input<String?>? resourceGroupName,
  final pulumi.Input<String?>? topicId,

  /// The name of the ServiceBus Topic.
  final pulumi.Input<String?>? topicName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'namespaceName': ?namespaceName,
      'queueName': ?queueName,
      'resourceGroupName': ?resourceGroupName,
      'topicId': ?topicId,
      'topicName': ?topicName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      namespaceName: pulumi.decodeOptionalInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      queueName: pulumi.decodeOptionalInput(
        map['queueName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      topicId: pulumi.decodeOptionalInput(map['topicId'], pulumi.decodeString),
      topicName: pulumi.decodeOptionalInput(
        map['topicName'],
        pulumi.decodeString,
      ),
    );
  }
}
