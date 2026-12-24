// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerregistry_agent_pool_args_doc}
/// The set of arguments for AgentPool.
/// {@endtemplate}
/// {@macro pulumi_containerregistry_agent_pool_args_doc}
class const AgentPoolArgs({
  /// The name of the agent pool.
  final pulumi.Input<String?>? agentPoolName,

  /// The count of agent machine
  final pulumi.Input<int?>? count,

  /// The location of the resource. This cannot be changed after the resource is created.
  final pulumi.Input<String?>? location,

  /// The OS of agent machine
  final pulumi.Input<dynamic>? os,

  /// The name of the container registry.
  required final pulumi.Input<String> registryName,

  /// The name of the resource group to which the container registry belongs.
  required final pulumi.Input<String> resourceGroupName,

  /// The tags of the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The Tier of agent machine
  final pulumi.Input<String?>? tier,

  /// The Virtual Network Subnet Resource Id of the agent machine
  final pulumi.Input<String?>? virtualNetworkSubnetResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentPoolName': ?agentPoolName,
      'count': ?count,
      'location': ?location,
      'os': ?os,
      'registryName': registryName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'tier': ?tier,
      'virtualNetworkSubnetResourceId': ?virtualNetworkSubnetResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentPoolName: pulumi.decodeOptionalInput(
        map['agentPoolName'],
        pulumi.decodeString,
      ),
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeInt),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      os: pulumi.decodeOptionalInput(map['os'], (value) => value),
      registryName: pulumi.decodeInput(
        map['registryName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
      virtualNetworkSubnetResourceId: pulumi.decodeOptionalInput(
        map['virtualNetworkSubnetResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
