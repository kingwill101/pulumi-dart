// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventhub_get_authorization_rule_get_authorization_rule_args_doc}
/// Arguments for getAuthorizationRule.
/// {@endtemplate}
/// {@macro pulumi_eventhub_get_authorization_rule_get_authorization_rule_args_doc}
class const GetAuthorizationRuleArgs({
  /// Specifies the name of the EventHub.
  required final pulumi.Input<String> eventhubName,
  final pulumi.Input<bool?>? listen,
  final pulumi.Input<bool?>? manage,

  /// Specifies the name of the EventHub Authorization Rule resource. be created.
  required final pulumi.Input<String> name,

  /// Specifies the name of the grandparent EventHub Namespace.
  required final pulumi.Input<String> namespaceName,

  /// The name of the resource group in which the EventHub Authorization Rule's grandparent Namespace exists.
  required final pulumi.Input<String> resourceGroupName,
  final pulumi.Input<bool?>? send,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventhubName': eventhubName,
      'listen': ?listen,
      'manage': ?manage,
      'name': name,
      'namespaceName': namespaceName,
      'resourceGroupName': resourceGroupName,
      'send': ?send,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventhubName: pulumi.decodeInput(
        map['eventhubName'],
        pulumi.decodeString,
      ),
      listen: pulumi.decodeOptionalInput(map['listen'], pulumi.decodeBool),
      manage: pulumi.decodeOptionalInput(map['manage'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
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
