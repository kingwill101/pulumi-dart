// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_manager_security_group_item.dart';

/// {@template pulumi_network_admin_rule_collection_args_doc}
/// The set of arguments for AdminRuleCollection.
/// {@endtemplate}
/// {@macro pulumi_network_admin_rule_collection_args_doc}
class const AdminRuleCollectionArgs({
  /// Groups for configuration
  required final pulumi.Input<List<NetworkManagerSecurityGroupItem>>
  appliesToGroups,

  /// The name of the network manager Security Configuration.
  required final pulumi.Input<String> configurationName,

  /// A description of the admin rule collection.
  final pulumi.Input<String?>? description,

  /// The name of the network manager.
  required final pulumi.Input<String> networkManagerName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the network manager security Configuration rule collection.
  final pulumi.Input<String?>? ruleCollectionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appliesToGroups':
          pulumi.Input.mapInputValue<
            List<NetworkManagerSecurityGroupItem>,
            List<Map<String, dynamic>>
          >(
            appliesToGroups,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkManagerSecurityGroupItem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'configurationName': configurationName,
      'description': ?description,
      'networkManagerName': networkManagerName,
      'resourceGroupName': resourceGroupName,
      'ruleCollectionName': ?ruleCollectionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appliesToGroups: pulumi.decodeInput(
        map['appliesToGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkManagerSecurityGroupItem.fromMap,
        ),
      ),
      configurationName: pulumi.decodeInput(
        map['configurationName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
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
      ruleCollectionName: pulumi.decodeOptionalInput(
        map['ruleCollectionName'],
        pulumi.decodeString,
      ),
    );
  }
}
