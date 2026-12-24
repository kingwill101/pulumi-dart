// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_postgresql_virtual_network_rule_virtual_network_rule_args_doc}
/// The set of arguments for VirtualNetworkRule.
/// {@endtemplate}
/// {@macro pulumi_postgresql_virtual_network_rule_virtual_network_rule_args_doc}
class const VirtualNetworkRuleArgs({
  /// Should the Virtual Network Rule be created before the Subnet has the Virtual Network Service Endpoint enabled?
  final pulumi.Input<bool?>? ignoreMissingVnetServiceEndpoint,

  /// The name of the PostgreSQL virtual network rule. Cannot be empty and must only contain alphanumeric characters and hyphens. Cannot start with a number, and cannot start or end with a hyphen. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** `name` must be between 1-128 characters long and must satisfy all of the requirements below:
  ///
  /// 1. Contains only alphanumeric and hyphen characters
  /// 2. Cannot start with a number or hyphen
  /// 3. Cannot end with a hyphen
  final pulumi.Input<String?>? name,

  /// The name of the resource group where the PostgreSQL server resides. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the SQL Server to which this PostgreSQL virtual network rule will be applied to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> serverName,

  /// The ID of the subnet that the PostgreSQL server will be connected to.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ignoreMissingVnetServiceEndpoint': ?ignoreMissingVnetServiceEndpoint,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ignoreMissingVnetServiceEndpoint: pulumi.decodeOptionalInput(
        map['ignoreMissingVnetServiceEndpoint'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
