// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicebus_get_namespace_authorization_rule_get_namespace_authorization_rule_args_doc}
/// Arguments for getNamespaceAuthorizationRule.
/// {@endtemplate}
/// {@macro pulumi_servicebus_get_namespace_authorization_rule_get_namespace_authorization_rule_args_doc}
class const GetNamespaceAuthorizationRuleArgs({
  /// Specifies the name of the ServiceBus Namespace Authorization Rule.
  required final pulumi.Input<String> name,

  /// Specifies the ID of the ServiceBus Namespace where the Service Bus Namespace Authorization Rule exists.
  final pulumi.Input<String?>? namespaceId,
  final pulumi.Input<String?>? namespaceName,
  final pulumi.Input<String?>? resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'namespaceId': ?namespaceId,
      'namespaceName': ?namespaceName,
      'resourceGroupName': ?resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      namespaceId: pulumi.decodeOptionalInput(
        map['namespaceId'],
        pulumi.decodeString,
      ),
      namespaceName: pulumi.decodeOptionalInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
