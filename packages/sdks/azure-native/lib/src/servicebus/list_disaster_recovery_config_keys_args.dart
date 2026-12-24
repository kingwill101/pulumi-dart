// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicebus_list_disaster_recovery_config_keys_args_doc}
/// Arguments for listDisasterRecoveryConfigKeys.
/// {@endtemplate}
/// {@macro pulumi_servicebus_list_disaster_recovery_config_keys_args_doc}
class const ListDisasterRecoveryConfigKeysArgs({
  /// The Disaster Recovery configuration name
  required final pulumi.Input<String> alias,

  /// The authorization rule name.
  required final pulumi.Input<String> authorizationRuleName,

  /// The namespace name
  required final pulumi.Input<String> namespaceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alias': alias,
      'authorizationRuleName': authorizationRuleName,
      'namespaceName': namespaceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeInput(map['alias'], pulumi.decodeString),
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
