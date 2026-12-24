// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicebus_get_queue_authorization_rule_args_doc}
/// Arguments for getQueueAuthorizationRule.
/// {@endtemplate}
/// {@macro pulumi_servicebus_get_queue_authorization_rule_args_doc}
class const GetQueueAuthorizationRuleArgs({
  /// The authorization rule name.
  required final pulumi.Input<String> authorizationRuleName,

  /// The namespace name
  required final pulumi.Input<String> namespaceName,

  /// The queue name.
  required final pulumi.Input<String> queueName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationRuleName': authorizationRuleName,
      'namespaceName': namespaceName,
      'queueName': queueName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationRuleName: pulumi.decodeInput(
        map['authorizationRuleName'],
        pulumi.decodeString,
      ),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      queueName: pulumi.decodeInput(map['queueName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
