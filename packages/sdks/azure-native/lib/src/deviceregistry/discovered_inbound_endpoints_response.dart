// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An endpoint to connect to the device.
class const DiscoveredInboundEndpointsResponse({
  /// Stringified JSON that contains configuration to be used by the connector (e.g., OPC UA, ONVIF).
  final pulumi.Input<String?>? additionalConfiguration,

  /// The endpoint address & port. This can be either an IP address (e.g., 192.168.1.1) or a fully qualified domain name (FQDN, e.g., server.example.com).
  required final pulumi.Input<String> address,

  /// Type of connection endpoint.
  required final pulumi.Input<String> endpointType,

  /// The timestamp (in UTC) when the endpoint was discovered.
  final pulumi.Input<String?>? lastUpdatedOn,

  /// List of supported authentication methods supported by device for Inbound connections.
  final pulumi.Input<List<String>?>? supportedAuthenticationMethods,

  /// Protocol version associated with the endpoint e.g. 1 or 2 for endpointType Microsoft.HTTP, and 3.5 or 5.0 for endpointType Microsoft.Mqtt etc.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalConfiguration': ?additionalConfiguration,
      'address': address,
      'endpointType': endpointType,
      'lastUpdatedOn': ?lastUpdatedOn,
      'supportedAuthenticationMethods': ?supportedAuthenticationMethods,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalConfiguration: pulumi.decodeOptionalInput(
        map['additionalConfiguration'],
        pulumi.decodeString,
      ),
      address: pulumi.decodeInput(map['address'], pulumi.decodeString),
      endpointType: pulumi.decodeInput(
        map['endpointType'],
        pulumi.decodeString,
      ),
      lastUpdatedOn: pulumi.decodeOptionalInput(
        map['lastUpdatedOn'],
        pulumi.decodeString,
      ),
      supportedAuthenticationMethods: pulumi.decodeOptionalInput(
        map['supportedAuthenticationMethods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
