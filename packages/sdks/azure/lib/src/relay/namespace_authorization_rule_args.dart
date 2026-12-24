// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_relay_namespace_authorization_rule_namespace_authorization_rule_args_doc}
/// The set of arguments for NamespaceAuthorizationRule.
/// {@endtemplate}
/// {@macro pulumi_relay_namespace_authorization_rule_namespace_authorization_rule_args_doc}
class const NamespaceAuthorizationRuleArgs({
  /// Grants listen access to this Authorization Rule. Defaults to `false`.
  final pulumi.Input<bool?>? listen,

  /// Grants manage access to this Authorization Rule. When this property is `true` - both `listen` and `send` must be set to `true` too. Defaults to `false`.
  final pulumi.Input<bool?>? manage,

  /// The name which should be used for this Azure Relay Namespace Authorization Rule. Changing this forces a new Azure Relay Namespace Authorization Rule to be created.
  final pulumi.Input<String?>? name,

  /// Name of the Azure Relay Namespace for which this Azure Relay Namespace Authorization Rule will be created. Changing this forces a new Azure Relay Namespace Authorization Rule to be created.
  required final pulumi.Input<String> namespaceName,

  /// The name of the Resource Group where the Azure Relay Namespace Authorization Rule should exist. Changing this forces a new Azure Relay Namespace Authorization Rule to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Grants send access to this Authorization Rule. Defaults to `false`.
  final pulumi.Input<bool?>? send,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'listen': ?listen,
      'manage': ?manage,
      'name': ?name,
      'namespaceName': namespaceName,
      'resourceGroupName': resourceGroupName,
      'send': ?send,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      listen: pulumi.decodeOptionalInput(map['listen'], pulumi.decodeBool),
      manage: pulumi.decodeOptionalInput(map['manage'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      send: pulumi.decodeOptionalInput(map['send'], pulumi.decodeBool),
    );
  }
}
