// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_relay_hybrid_connection_authorization_rule_hybrid_connection_authorization_rule_args_doc}
/// The set of arguments for HybridConnectionAuthorizationRule.
/// {@endtemplate}
/// {@macro pulumi_relay_hybrid_connection_authorization_rule_hybrid_connection_authorization_rule_args_doc}
class const HybridConnectionAuthorizationRuleArgs({
  /// Name of the Azure Relay Hybrid Connection for which this Azure Relay Hybrid Connection Authorization Rule will be created. Changing this forces a new Azure Relay Hybrid Connection Authorization Rule to be created.
  required final pulumi.Input<String> hybridConnectionName,

  /// Grants listen access to this Authorization Rule. Defaults to `false`.
  final pulumi.Input<bool?>? listen,

  /// Grants manage access to this Authorization Rule. When this property is `true` - both `listen` and `send` must be set to `true` too. Defaults to `false`.
  final pulumi.Input<bool?>? manage,

  /// The name which should be used for this Azure Relay Hybrid Connection Authorization Rule. Changing this forces a new Azure Relay Hybrid Connection Authorization Rule to be created.
  final pulumi.Input<String?>? name,

  /// Name of the Azure Relay Namespace for which this Azure Relay Hybrid Connection Authorization Rule will be created. Changing this forces a new Azure Relay Hybrid Connection Authorization Rule to be created.
  required final pulumi.Input<String> namespaceName,

  /// The name of the Resource Group where the Azure Relay Hybrid Connection Authorization Rule should exist. Changing this forces a new Azure Relay Hybrid Connection Authorization Rule to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Grants send access to this Authorization Rule. Defaults to `false`.
  final pulumi.Input<bool?>? send,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hybridConnectionName': hybridConnectionName,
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
      hybridConnectionName: pulumi.decodeInput(
        map['hybridConnectionName'],
        pulumi.decodeString,
      ),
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
