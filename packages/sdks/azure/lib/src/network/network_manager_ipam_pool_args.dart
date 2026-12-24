// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_network_manager_ipam_pool_network_manager_ipam_pool_args_doc}
/// The set of arguments for NetworkManagerIpamPool.
/// {@endtemplate}
/// {@macro pulumi_network_network_manager_ipam_pool_network_manager_ipam_pool_args_doc}
class const NetworkManagerIpamPoolArgs({
  /// Specifies a list of IPv4 or IPv6 IP address prefixes. Changing this forces a new Network Manager IPAM Pool to be created.
  required final pulumi.Input<List<String>> addressPrefixes,

  /// The description of the Network Manager IPAM Pool.
  final pulumi.Input<String?>? description,

  /// The display name for the Network Manager IPAM Pool.
  final pulumi.Input<String?>? displayName,

  /// The Azure Region where the Network Manager IPAM Pool should exist. Changing this forces a new Network Manager IPAM Pool to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Network Manager IPAM Pool. Changing this forces a new Network Manager IPAM Pool to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the parent Network Manager. Changing this forces a new Network Manager IPAM Pool to be created.
  required final pulumi.Input<String> networkManagerId,

  /// The name of the parent IPAM Pool. Changing this forces a new Network Manager IPAM Pool to be created.
  final pulumi.Input<String?>? parentPoolName,

  /// A mapping of tags which should be assigned to the Network Manager IPAM Pool.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefixes': addressPrefixes,
      'description': ?description,
      'displayName': ?displayName,
      'location': ?location,
      'name': ?name,
      'networkManagerId': networkManagerId,
      'parentPoolName': ?parentPoolName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefixes: pulumi.decodeInput(
        map['addressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkManagerId: pulumi.decodeInput(
        map['networkManagerId'],
        pulumi.decodeString,
      ),
      parentPoolName: pulumi.decodeOptionalInput(
        map['parentPoolName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
