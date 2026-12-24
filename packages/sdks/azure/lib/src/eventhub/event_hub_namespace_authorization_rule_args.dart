// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventhub_event_hub_namespace_authorization_rule_event_hub_namespace_authorization_rule_args_doc}
/// The set of arguments for EventHubNamespaceAuthorizationRule.
/// {@endtemplate}
/// {@macro pulumi_eventhub_event_hub_namespace_authorization_rule_event_hub_namespace_authorization_rule_args_doc}
class const EventHubNamespaceAuthorizationRuleArgs({
  /// Grants listen access to this this Authorization Rule. Defaults to `false`.
  final pulumi.Input<bool?>? listen,

  /// Grants manage access to this this Authorization Rule. When this property is `true` - both `listen` and `send` must be too. Defaults to `false`.
  final pulumi.Input<bool?>? manage,

  /// Specifies the name of the Authorization Rule. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the name of the EventHub Namespace. Changing this forces a new resource to be created.
  required final pulumi.Input<String> namespaceName,

  /// The name of the resource group in which the EventHub Namespace exists. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** At least one of the 3 permissions below needs to be set.
  required final pulumi.Input<String> resourceGroupName,

  /// Grants send access to this this Authorization Rule. Defaults to `false`.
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
