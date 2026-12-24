// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicebus_get_namespace_disaster_recovery_config_get_namespace_disaster_recovery_config_args_doc}
/// Arguments for getNamespaceDisasterRecoveryConfig.
/// {@endtemplate}
/// {@macro pulumi_servicebus_get_namespace_disaster_recovery_config_get_namespace_disaster_recovery_config_args_doc}
class const GetNamespaceDisasterRecoveryConfigArgs({
  /// The Shared access policies used to access the connection string for the alias.
  final pulumi.Input<String?>? aliasAuthorizationRuleId,

  /// The name of this Service Bus Disaster Recovery Config.
  required final pulumi.Input<String> name,

  /// The ID of the Service Bus Namespace.
  final pulumi.Input<String?>? namespaceId,
  final pulumi.Input<String?>? namespaceName,
  final pulumi.Input<String?>? resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aliasAuthorizationRuleId': ?aliasAuthorizationRuleId,
      'name': name,
      'namespaceId': ?namespaceId,
      'namespaceName': ?namespaceName,
      'resourceGroupName': ?resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliasAuthorizationRuleId: pulumi.decodeOptionalInput(
        map['aliasAuthorizationRuleId'],
        pulumi.decodeString,
      ),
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
