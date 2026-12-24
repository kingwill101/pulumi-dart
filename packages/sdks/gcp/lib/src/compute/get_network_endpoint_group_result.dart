// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getNetworkEndpointGroup.
class const GetNetworkEndpointGroupResult({
  /// The NEG default port.
  final int? defaultPort,
  final String? deletionPolicy,

  /// The NEG description.
  final String? description,
  final int? generatedId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// The network to which all network endpoints in the NEG belong.
  final String? network,

  /// Type of network endpoints in this network endpoint group.
  final String? networkEndpointType,
  final String? project,
  final String? selfLink,

  /// Number of network endpoints in the network endpoint group.
  final int? size,

  /// subnetwork to which all network endpoints in the NEG belong.
  final String? subnetwork,
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultPort': ?defaultPort,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'generatedId': ?generatedId,
      'id': ?id,
      'name': ?name,
      'network': ?network,
      'networkEndpointType': ?networkEndpointType,
      'project': ?project,
      'selfLink': ?selfLink,
      'size': ?size,
      'subnetwork': ?subnetwork,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultPort: pulumi.decodeOptional(map['defaultPort'], pulumi.decodeInt),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      generatedId: pulumi.decodeOptional(map['generatedId'], pulumi.decodeInt),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      networkEndpointType: pulumi.decodeOptional(
        map['networkEndpointType'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      size: pulumi.decodeOptional(map['size'], pulumi.decodeInt),
      subnetwork: pulumi.decodeOptional(map['subnetwork'], pulumi.decodeString),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
