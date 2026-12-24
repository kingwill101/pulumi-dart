// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getNetwork.
class const GetNetworkResult({
  /// Description of this network.
  final String? description,

  /// The IP address of the gateway.
  final String? gatewayIpv4,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The ula internal ipv6 range assigned to this network.
  final String? internalIpv6Range,
  final String? name,

  /// The numeric unique identifier for the resource.
  final int? networkId,

  /// A full or partial URL of the network profile to apply to this network.
  final String? networkProfile,

  /// (Deprecated) The numeric unique identifier for the resource. `numericId` is deprecated and will be removed in a future major release. Use `networkId` instead.
  final String? numericId,
  final String? project,

  /// The URI of the resource.
  final String? selfLink,

  /// the list of subnetworks which belong to the network
  final List<String>? subnetworksSelfLinks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'gatewayIpv4': ?gatewayIpv4,
      'id': ?id,
      'internalIpv6Range': ?internalIpv6Range,
      'name': ?name,
      'networkId': ?networkId,
      'networkProfile': ?networkProfile,
      'numericId': ?numericId,
      'project': ?project,
      'selfLink': ?selfLink,
      'subnetworksSelfLinks': ?subnetworksSelfLinks,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      gatewayIpv4: pulumi.decodeOptional(
        map['gatewayIpv4'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      internalIpv6Range: pulumi.decodeOptional(
        map['internalIpv6Range'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkId: pulumi.decodeOptional(map['networkId'], pulumi.decodeInt),
      networkProfile: pulumi.decodeOptional(
        map['networkProfile'],
        pulumi.decodeString,
      ),
      numericId: pulumi.decodeOptional(map['numericId'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      subnetworksSelfLinks: pulumi.decodeOptional(
        map['subnetworksSelfLinks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
