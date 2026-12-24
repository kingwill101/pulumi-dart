// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_relay_hybrid_connection_authorization_rule_args_doc}
/// The set of arguments for HybridConnectionAuthorizationRule.
/// {@endtemplate}
/// {@macro pulumi_relay_hybrid_connection_authorization_rule_args_doc}
class const HybridConnectionAuthorizationRuleArgs({
  /// The authorization rule name.
  final pulumi.Input<String?>? authorizationRuleName,

  /// The hybrid connection name.
  required final pulumi.Input<String> hybridConnectionName,

  /// The namespace name
  required final pulumi.Input<String> namespaceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The rights associated with the rule.
  required final pulumi.Input<List<dynamic>> rights,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationRuleName': ?authorizationRuleName,
      'hybridConnectionName': hybridConnectionName,
      'namespaceName': namespaceName,
      'resourceGroupName': resourceGroupName,
      'rights': rights,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationRuleName: pulumi.decodeOptionalInput(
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
      rights: pulumi.decodeInput(
        map['rights'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}
