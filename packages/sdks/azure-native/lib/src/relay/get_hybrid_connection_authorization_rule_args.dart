// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_relay_get_hybrid_connection_authorization_rule_args_doc}
/// Arguments for getHybridConnectionAuthorizationRule.
/// {@endtemplate}
/// {@macro pulumi_relay_get_hybrid_connection_authorization_rule_args_doc}
class const GetHybridConnectionAuthorizationRuleArgs({
  /// The authorization rule name.
  required final pulumi.Input<String> authorizationRuleName,

  /// The hybrid connection name.
  required final pulumi.Input<String> hybridConnectionName,

  /// The namespace name
  required final pulumi.Input<String> namespaceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationRuleName': authorizationRuleName,
      'hybridConnectionName': hybridConnectionName,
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
      hybridConnectionName: pulumi.decodeInput(
        map['hybridConnectionName'],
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
