// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'host_authentication_response.dart';
import 'trust_settings_response.dart';

/// An endpoint to connect to the device.
class const InboundEndpointsResponse({
  /// Stringified JSON that contains configuration to be used by the connector (e.g., OPC UA, ONVIF).
  final pulumi.Input<String?>? additionalConfiguration,

  /// The endpoint address & port. This can be either an IP address (e.g., 192.168.1.1) or a fully qualified domain name (FQDN, e.g., server.example.com).
  required final pulumi.Input<String> address,

  /// Defines the client authentication mechanism to the server.
  final pulumi.Input<HostAuthenticationResponse?>? authentication,

  /// Type of connection endpoint.
  required final pulumi.Input<String> endpointType,

  /// Defines server trust settings for the endpoint.
  final pulumi.Input<TrustSettingsResponse?>? trustSettings,

  /// Protocol version associated with the endpoint e.g. 1 or 2 for endpointType Microsoft.HTTP, and 3.5 or 5.0 for endpointType Microsoft.Mqtt etc.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalConfiguration': ?additionalConfiguration,
      'address': address,
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            HostAuthenticationResponse,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'endpointType': endpointType,
      'trustSettings':
          ?pulumi.Input.mapOptionalInputValue<
            TrustSettingsResponse,
            Map<String, dynamic>
          >(trustSettings, (value) => value.toMap()),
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
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        HostAuthenticationResponse.fromMap,
      ),
      endpointType: pulumi.decodeInput(
        map['endpointType'],
        pulumi.decodeString,
      ),
      trustSettings: pulumi.decodeOptionalObjectInput(
        map['trustSettings'],
        TrustSettingsResponse.fromMap,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
