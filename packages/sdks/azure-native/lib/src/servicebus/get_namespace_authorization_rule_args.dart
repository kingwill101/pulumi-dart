// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicebus_get_namespace_authorization_rule_args_doc}
/// Arguments for getNamespaceAuthorizationRule.
/// {@endtemplate}
/// {@macro pulumi_servicebus_get_namespace_authorization_rule_args_doc}
class const GetNamespaceAuthorizationRuleArgs({
  /// The authorization rule name.
  required final pulumi.Input<String> authorizationRuleName,

  /// The namespace name
  required final pulumi.Input<String> namespaceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationRuleName': authorizationRuleName,
      'namespaceName': namespaceName,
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
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
