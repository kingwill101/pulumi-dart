// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_security_user_rule_collection_args_doc}
/// Arguments for getSecurityUserRuleCollection.
/// {@endtemplate}
/// {@macro pulumi_network_get_security_user_rule_collection_args_doc}
class const GetSecurityUserRuleCollectionArgs({
  /// The name of the network manager Security Configuration.
  required final pulumi.Input<String> configurationName,

  /// The name of the network manager.
  required final pulumi.Input<String> networkManagerName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the network manager security Configuration rule collection.
  required final pulumi.Input<String> ruleCollectionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationName': configurationName,
      'networkManagerName': networkManagerName,
      'resourceGroupName': resourceGroupName,
      'ruleCollectionName': ruleCollectionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationName: pulumi.decodeInput(
        map['configurationName'],
        pulumi.decodeString,
      ),
      networkManagerName: pulumi.decodeInput(
        map['networkManagerName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleCollectionName: pulumi.decodeInput(
        map['ruleCollectionName'],
        pulumi.decodeString,
      ),
    );
  }
}
