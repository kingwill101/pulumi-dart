// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicebus_get_queue_authorization_rule_get_queue_authorization_rule_args_doc}
/// Arguments for getQueueAuthorizationRule.
/// {@endtemplate}
/// {@macro pulumi_servicebus_get_queue_authorization_rule_get_queue_authorization_rule_args_doc}
class const GetQueueAuthorizationRuleArgs({
  /// The name of this ServiceBus Queue Authorisation Rule.
  required final pulumi.Input<String> name,

  /// The name of the ServiceBus Namespace.
  final pulumi.Input<String?>? namespaceName,
  final pulumi.Input<String?>? queueId,

  /// The name of the ServiceBus Queue.
  final pulumi.Input<String?>? queueName,

  /// The name of the Resource Group where the ServiceBus Queue Authorisation Rule exists.
  final pulumi.Input<String?>? resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'namespaceName': ?namespaceName,
      'queueId': ?queueId,
      'queueName': ?queueName,
      'resourceGroupName': ?resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      namespaceName: pulumi.decodeOptionalInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      queueId: pulumi.decodeOptionalInput(map['queueId'], pulumi.decodeString),
      queueName: pulumi.decodeOptionalInput(
        map['queueName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
