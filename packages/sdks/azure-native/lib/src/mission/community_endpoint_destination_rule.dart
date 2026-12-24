// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Base type for destination rules.
class const CommunityEndpointDestinationRule({
  /// Destination address. Can include multiple CIDR/IP Addresses or fqdn tags or fqdns (for community endpoint) separated by commas.
  final pulumi.Input<String?>? destination,

  /// Destination Type.
  final pulumi.Input<dynamic>? destinationType,

  /// Endpoint Rule Name.
  final pulumi.Input<String?>? endpointRuleName,

  /// Port. Can include multiple ports separated by commas or a range indicated by a hyphen.
  final pulumi.Input<String?>? ports,

  /// Protocols. Options specified by Endpoint Protocol Enum.
  final pulumi.Input<List<dynamic>?>? protocols,

  /// Transit Hub Resource Id.
  final pulumi.Input<String?>? transitHubResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination': ?destination,
      'destinationType': ?destinationType,
      'endpointRuleName': ?endpointRuleName,
      'ports': ?ports,
      'protocols': ?protocols,
      'transitHubResourceId': ?transitHubResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeOptionalInput(
        map['destination'],
        pulumi.decodeString,
      ),
      destinationType: pulumi.decodeOptionalInput(
        map['destinationType'],
        (value) => value,
      ),
      endpointRuleName: pulumi.decodeOptionalInput(
        map['endpointRuleName'],
        pulumi.decodeString,
      ),
      ports: pulumi.decodeOptionalInput(map['ports'], pulumi.decodeString),
      protocols: pulumi.decodeOptionalInput(
        map['protocols'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      transitHubResourceId: pulumi.decodeOptionalInput(
        map['transitHubResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
