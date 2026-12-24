// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'routing_configuration.dart';

/// Properties of the NetworkVirtualApplianceConnection subresource.
class const NetworkVirtualApplianceConnectionProperties({
  /// Network Virtual Appliance ASN.
  final pulumi.Input<double?>? asn,

  /// List of bgpPeerAddresses for the NVA instances
  final pulumi.Input<List<String>?>? bgpPeerAddress,

  /// Enable internet security.
  final pulumi.Input<bool?>? enableInternetSecurity,

  /// The name of the resource.
  final pulumi.Input<String?>? name,

  /// The Routing Configuration indicating the associated and propagated route tables on this connection.
  final pulumi.Input<RoutingConfiguration?>? routingConfiguration,

  /// Unique identifier for the connection.
  final pulumi.Input<double?>? tunnelIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asn': ?asn,
      'bgpPeerAddress': ?bgpPeerAddress,
      'enableInternetSecurity': ?enableInternetSecurity,
      'name': ?name,
      'routingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            RoutingConfiguration,
            Map<String, dynamic>
          >(routingConfiguration, (value) => value.toMap()),
      'tunnelIdentifier': ?tunnelIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asn: pulumi.decodeOptionalInput(map['asn'], pulumi.decodeNumber),
      bgpPeerAddress: pulumi.decodeOptionalInput(
        map['bgpPeerAddress'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enableInternetSecurity: pulumi.decodeOptionalInput(
        map['enableInternetSecurity'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      routingConfiguration: pulumi.decodeOptionalObjectInput(
        map['routingConfiguration'],
        RoutingConfiguration.fromMap,
      ),
      tunnelIdentifier: pulumi.decodeOptionalInput(
        map['tunnelIdentifier'],
        pulumi.decodeNumber,
      ),
    );
  }
}
